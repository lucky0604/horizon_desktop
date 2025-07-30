class DatabaseConfig {
  // 开发环境配置
  static const String devHost = 'localhost';
  static const int devPort = 5432;
  static const String devDatabase = 'horizon_dev';
  static const String devUsername = 'postgres';
  static const String devPassword = 'postgres'; // 请根据你的实际密码修改
  
  // 生产环境配置
  static const String prodHost = 'localhost';
  static const int prodPort = 5432;
  static const String prodDatabase = 'horizon_prod';
  static const String prodUsername = 'postgres';
  static const String prodPassword = 'postgres'; // 请根据你的实际密码修改
  
  // 当前环境配置
  static String get host => devHost;
  static int get port => devPort;
  static String get database => devDatabase;
  static String get username => devUsername;
  static String get password => devPassword;
  
  // 连接字符串
  static String get connectionString => 
      'postgresql://$username:$password@$host:$port/$database';
}