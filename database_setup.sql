-- 1. 创建用户配置表
CREATE TABLE IF NOT EXISTS public.user_profiles (
    id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
    email TEXT NOT NULL,
    display_name TEXT,
    avatar_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    last_seen TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    preferences JSONB DEFAULT '{}',
    linked_games TEXT[] DEFAULT '{}',
    CONSTRAINT user_profiles_email_check CHECK (length(email) > 0)
);

-- 2. 创建角色表
CREATE TABLE IF NOT EXISTS public.characters (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    realm TEXT NOT NULL,
    name TEXT NOT NULL,
    level INTEGER DEFAULT 1,
    class TEXT,
    race TEXT,
    guild TEXT,
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    is_main BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    CONSTRAINT characters_name_check CHECK (length(name) > 0),
    CONSTRAINT characters_realm_check CHECK (length(realm) > 0),
    UNIQUE(user_id, realm, name)
);

-- 3. 创建模拟历史表
CREATE TABLE IF NOT EXISTS public.simulation_history (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    character_id UUID REFERENCES public.characters(id) ON DELETE CASCADE,
    config JSONB NOT NULL DEFAULT '{}',
    result JSONB NOT NULL DEFAULT '{}',
    dps_value DECIMAL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. 启用行级安全性 (RLS)
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.characters ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.simulation_history ENABLE ROW LEVEL SECURITY;

-- 5. 删除可能存在的旧策略（避免冲突）
DROP POLICY IF EXISTS "用户只能查看自己的配置" ON public.user_profiles;
DROP POLICY IF EXISTS "用户只能更新自己的配置" ON public.user_profiles;
DROP POLICY IF EXISTS "用户只能插入自己的配置" ON public.user_profiles;
DROP POLICY IF EXISTS "用户只能查看自己的角色" ON public.characters;
DROP POLICY IF EXISTS "用户只能管理自己的角色" ON public.characters;
DROP POLICY IF EXISTS "用户只能查看自己的模拟历史" ON public.simulation_history;
DROP POLICY IF EXISTS "用户只能管理自己的模拟历史" ON public.simulation_history;

-- 6. 创建安全策略 - user_profiles表
CREATE POLICY "users_can_view_own_profile" ON public.user_profiles
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "users_can_update_own_profile" ON public.user_profiles
    FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "users_can_insert_own_profile" ON public.user_profiles
    FOR INSERT WITH CHECK (auth.uid() = id);

-- 7. 创建安全策略 - characters表
CREATE POLICY "users_can_view_own_characters" ON public.characters
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "users_can_insert_own_characters" ON public.characters
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "users_can_update_own_characters" ON public.characters
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "users_can_delete_own_characters" ON public.characters
    FOR DELETE USING (auth.uid() = user_id);

-- 8. 创建安全策略 - simulation_history表
CREATE POLICY "users_can_view_own_simulations" ON public.simulation_history
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "users_can_insert_own_simulations" ON public.simulation_history
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "users_can_update_own_simulations" ON public.simulation_history
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "users_can_delete_own_simulations" ON public.simulation_history
    FOR DELETE USING (auth.uid() = user_id);

-- 9. 删除可能存在的旧函数和触发器
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
DROP FUNCTION IF EXISTS public.handle_new_user();

-- 10. 创建函数：用户注册后自动创建配置
CREATE OR REPLACE FUNCTION public.handle_new_user() 
RETURNS TRIGGER 
LANGUAGE plpgsql 
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    INSERT INTO public.user_profiles (id, email, display_name, created_at, last_seen)
    VALUES (
        NEW.id,
        COALESCE(NEW.email, ''),
        COALESCE(NEW.raw_user_meta_data->>'display_name', NEW.email),
        NOW(),
        NOW()
    )
    ON CONFLICT (id) DO UPDATE SET
        email = EXCLUDED.email,
        display_name = COALESCE(EXCLUDED.display_name, user_profiles.display_name),
        last_seen = NOW();
    
    RETURN NEW;
EXCEPTION
    WHEN OTHERS THEN
        -- 如果出错，记录错误但不阻止用户注册
        RAISE LOG 'Error in handle_new_user: %', SQLERRM;
        RETURN NEW;
END;
$$;

-- 11. 创建触发器
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW
    EXECUTE FUNCTION public.handle_new_user();

-- 12. 创建更新最后在线时间的函数
CREATE OR REPLACE FUNCTION public.update_user_last_seen(user_uuid UUID)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    UPDATE public.user_profiles 
    SET last_seen = NOW() 
    WHERE id = user_uuid;
END;
$$;

-- 13. 创建一些有用的索引
CREATE INDEX IF NOT EXISTS idx_user_profiles_email ON public.user_profiles(email);
CREATE INDEX IF NOT EXISTS idx_characters_user_id ON public.characters(user_id);
CREATE INDEX IF NOT EXISTS idx_characters_realm_name ON public.characters(realm, name);
CREATE INDEX IF NOT EXISTS idx_simulation_history_user_id ON public.simulation_history(user_id);
CREATE INDEX IF NOT EXISTS idx_simulation_history_character_id ON public.simulation_history(character_id);
CREATE INDEX IF NOT EXISTS idx_simulation_history_created_at ON public.simulation_history(created_at DESC);

-- 14. 插入一些测试数据 (可选)
-- 如果你想要一些示例游戏模块数据，可以取消下面的注释
/*
INSERT INTO public.game_modules (id, name, description, version, enabled) VALUES
('wow', 'World of Warcraft', 'The ultimate WoW companion tool', '1.0.0', true),
('ff14', 'Final Fantasy XIV', 'FFXIV character and raid management', '0.9.0', false),
('diablo4', 'Diablo IV', 'Build optimizer and gear calculator', '0.8.0', false)
ON CONFLICT (id) DO NOTHING;
*/

-- 完成提示
DO $$
BEGIN
    RAISE NOTICE '✅ 数据库设置完成！';
    RAISE NOTICE '📊 创建的表: user_profiles, characters, simulation_history';
    RAISE NOTICE '🔒 行级安全性已启用';
    RAISE NOTICE '⚡ 触发器已创建';
    RAISE NOTICE '🚀 现在可以开始使用认证系统了！';
END $$; 