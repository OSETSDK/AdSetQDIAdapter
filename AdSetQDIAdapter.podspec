Pod::Spec.new do |s|
  s.name             = 'AdSetQDIAdapter'
  s.version          = '2.0.1.2'
  s.summary          = 'AdSet广告对接适配器类'
  s.description      = 'kuying(AdSetQDI/酷盈) 渠道适配器，把趣盈广告接入 OSET 聚合层。'
  s.homepage         = 'https://github.com/OSETSDK/AdSetQDIAdapter'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'shenshi' => 'yaohaofei@shenshiads.com' }

  # source 指**分发仓**而非 monorepo：CocoaPods 用 :git + :tag 会 clone 整个仓，
  # 指到 monorepo 的话客户装一个适配器就要拉下全部适配器的所有历史二进制。
  # 分发仓各背各的，客户只拉 3M。release_adapter.sh 负责把产物同步过去。
  s.source           = { :git => 'https://github.com/OSETSDK/AdSetQDIAdapter.git', :tag => s.version.to_s }

  s.platform         = :ios, '12.0'
  s.swift_versions   = '5.0'

  # 相对路径在 monorepo（channel/<id>/）和分发仓（仓根）里一致，同一份 podspec 两边通用。
  s.vendored_frameworks = 'AdSetQDIAdapter.xcframework'
  s.frameworks          = 'Foundation', 'UIKit'

  # 适配器是静态库，自身不含这两个 SDK 的代码，靠宿主链接它们来解析符号。
  s.dependency 'OSETCoreAd', '>= 7.0.4.1'
  s.dependency 'AdSetQDIAdSDK', '= 6.5.91'

  # 映射由 core 集中管理；适配器类仅通过 NSClassFromString 引用。
  # 必须用 -ObjC 把静态库里的 Objective-C 类链接进宿主，否则运行时找不到类。
  s.user_target_xcconfig = { 'OTHER_LDFLAGS' => '-ObjC' }
end
