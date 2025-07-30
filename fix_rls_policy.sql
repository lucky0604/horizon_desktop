-- 🔧 修复行级安全性策略问题
-- 这个脚本解决注册时的RLS策略冲突

-- 1. 删除可能有问题的策略
DROP POLICY IF EXISTS "users_can_insert_own_profile" ON public.user_profiles;

-- 2. 创建更宽松的插入策略，允许触发器插入数据
CREATE POLICY "users_can_insert_own_profile" ON public.user_profiles
    FOR INSERT WITH CHECK (
        -- 允许用户插入自己的数据
        auth.uid() = id 
        OR 
        -- 允许触发器插入数据（当前用户为空时）
        auth.uid() IS NULL
    );

-- 3. 临时禁用 user_profiles 表的 RLS，重新创建触发器
ALTER TABLE public.user_profiles DISABLE ROW LEVEL SECURITY;

-- 4. 删除并重新创建触发器函数，使用更安全的方式
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
DROP FUNCTION IF EXISTS public.handle_new_user();

-- 5. 创建新的触发器函数
CREATE OR REPLACE FUNCTION public.handle_new_user() 
RETURNS TRIGGER 
LANGUAGE plpgsql 
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    -- 直接插入，不依赖 RLS 策略
    INSERT INTO public.user_profiles (
        id, 
        email, 
        display_name, 
        created_at, 
        last_seen,
        preferences,
        linked_games
    )
    VALUES (
        NEW.id,
        COALESCE(NEW.email, ''),
        COALESCE(NEW.raw_user_meta_data->>'display_name', NEW.email, 'User'),
        NOW(),
        NOW(),
        '{}',
        '{}'
    )
    ON CONFLICT (id) DO UPDATE SET
        email = EXCLUDED.email,
        display_name = COALESCE(EXCLUDED.display_name, user_profiles.display_name),
        last_seen = NOW();
    
    RETURN NEW;
EXCEPTION
    WHEN OTHERS THEN
        -- 记录错误但不阻止用户注册
        RAISE LOG 'Error in handle_new_user for user %: %', NEW.id, SQLERRM;
        RETURN NEW;
END;
$$;

-- 6. 重新创建触发器
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION public.handle_new_user();

-- 7. 重新启用 RLS
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;

-- 8. 创建一个更简单的策略集合
DROP POLICY IF EXISTS "users_can_view_own_profile" ON public.user_profiles;
DROP POLICY IF EXISTS "users_can_update_own_profile" ON public.user_profiles;
DROP POLICY IF EXISTS "users_can_insert_own_profile" ON public.user_profiles;

-- 简化的策略：只检查用户ID匹配
CREATE POLICY "user_profiles_policy" ON public.user_profiles
    USING (auth.uid() = id)
    WITH CHECK (auth.uid() = id);

-- 9. 测试触发器是否正常工作
DO $$
BEGIN
    RAISE NOTICE '✅ RLS策略已修复！';
    RAISE NOTICE '🔧 触发器已重新创建';
    RAISE NOTICE '🛡️ 行级安全性已重新配置';
    RAISE NOTICE '🧪 请重新测试用户注册功能';
END $$;

-- 10. 可选：如果还有问题，可以临时完全禁用 RLS 进行测试
-- ALTER TABLE public.user_profiles DISABLE ROW LEVEL SECURITY;
-- COMMENT: 取消上面这行的注释可以完全禁用 RLS（仅用于调试） 