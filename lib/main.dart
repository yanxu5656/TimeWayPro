import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app/app.dart';
import 'core/ui/glass_surface.dart';
import 'core/ui/ui_effects.dart';
import 'shared/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 按真实光栅化耗时自适应决定视觉效果档位（profile/release 下生效）
  UiEffects.installAutoDowngrade();

  // 预加载玻璃边缘光学 Shader，避免切页或滚动时出现异步加载闪烁
  await GlassSurface.preloadShader();

  // 初始化通知服务
  await NotificationService().initialize();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const TimeWayProApp());
}
