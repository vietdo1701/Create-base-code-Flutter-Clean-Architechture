# dfx_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Architechture Model for this project and description for every file:

lib/
├── core/
| ├── auth/
| | ├── token_manager.dart # Quản lý bearer token và token type
│ ├── constants/  
│ │ ├── api_endpoints.dart # Định nghĩa API endpoints (e.g. 'https://api.example.com')
│ │ ├── app_constants.dart # App constants (e.g. appName, defaultTimeout)
│ │ ├── cache_constants.dart # Key names cho cache (e.g. 'user_token')
│ │ └── asset_constants.dart # Đường dẫn ảnh/icons (e.g. 'assets/images/logo.png')
│ │
│ ├── network/  
│ │ ├── api_client.dart # Cấu hình Dio (baseUrl, interceptors)
│ │ ├── interceptors/  
│ │ │ ├── auth_interceptor.dart # Tự động thêm token vào header
│ │ │ └── logging_interceptor.dart # Log request/response
│ │ └── exceptions/  
│ │ ├── api_exception.dart # Lỗi từ server (statusCode 400-500)
│ │ └── network_exception.dart # Lỗi mạng (timeout, no internet)
│ │
│ ├── routing/  
│ │ ├── app_router.dart # Khai báo routes dùng GoRouter/AutoRoute
│ │ ├── route_names.dart # Tên routes (e.g. static const String login = '/login')
│ │ ├── route_transitions.dart # Custom animations (slide, fade)
│ │ └── route_guards.dart # Kiểm tra auth/role trước khi điều hướng
│ │
│ ├── shared/  
│ │ ├── widgets/  
│ │ │ ├── buttons/
│ │ │ │ ├── primary_button.dart # Nút chính (màu đậm, rounded corner)
│ │ │ │ └── icon_button.dart # Nút có icon
│ │ │ ├── dialogs/
│ │ │ │ ├── error_dialog.dart # Dialog hiển thị lỗi
│ │ │ │ └── confirm_dialog.dart # Xác nhận hành động
│ │ │ ├── inputs/
│ │ │ │ ├── text_field.dart # TextField có label/hint
│ │ │ │ └── search_field.dart # Ô tìm kiếm
│ │ │ ├── loaders/
│ │ │ │ ├── circular_loader.dart # Loading spinner
│ │ │ │ └── shimmer_loader.dart # Hiệu ứng shimmer
│ │ │ └── images/ # MỚI: Widgets xử lý ảnh
│ │ │ ├── cached_image.dart # Load ảnh có cache
│ │ │ └── svg_icon.dart # Hiển thị SVG với màu tùy chỉnh
│ │ │
│ │ ├── styles/  
│ │ │ ├── colors.dart # Màu chung (primaryColor, errorColor)
│ │ │ ├── text_styles.dart # Font chữ (heading, body, caption)
│ │ │ └── themes.dart # Light/dark theme
│ │ │
│ │ └── utils/  
│ │ ├── extensions/  
│ │ │ ├── string_ext.dart # .toCapitalized(), .isEmail()
│ │ │ └── context_ext.dart # .showToast(), .hideKeyboard()
│ │ ├── logger.dart # Custom logger (màu sắc theo log level)
│ │ ├── ui_utils.dart # Hiển thị snackbar/toast
│ │ └── image_utils.dart # MỚI: Helper crop/resize/compress ảnh
│ │
│ └── di/  
│ └── service_locator.dart # Đăng ký dependencies với GetIt
│
├── modules/  
│ ├── auth/ # Module Auth (Login/Register/Forgot Password)
│ │ ├── data/  
│ │ │ ├── datasources/  
│ │ │ │ ├── auth_remote_data_source.dart # Gọi API login/register
│ │ │ │ └── auth_local_data_source.dart # Lưu token/user vào cache
│ │ │ ├── models/  
│ │ │ │ └── auth_model.dart # Parse JSON từ API
│ │ │ └── repositories/  
│ │ │ └── auth_repository_impl.dart # Triển khai AuthRepository
│ │ │
│ │ ├── domain/  
│ │ │ ├── entities/  
│ │ │ │ └── auth_entity.dart # Entity độc lập với DTO
│ │ │ ├── repositories/  
│ │ │ │ └── auth_repository.dart # Interface (abstract class)
│ │ │ └── use_cases/  
│ │ │ ├── login_use_case.dart # Logic đăng nhập
│ │ │ ├── register_use_case.dart
│ │ │ └── forgot_password_use_case.dart
│ │ │
│ │ └── presentation/  
│ │ ├── bloc/  
│ │ │ ├── login/
│ │ │ │ ├── login_bloc.dart # Xử lý event đăng nhập
│ │ │ │ ├── login_event.dart # LoginButtonPressed
│ │ │ │ └── login_state.dart # LoginLoading/LoginSuccess
│ │ │ └── register/  
│ │ │ └── ... # Tương tự login
│ │ ├── pages/  
│ │ │ ├── login_page.dart # Màn hình đăng nhập
│ │ │ ├── register_page.dart  
│ │ │ └── forgot_password_page.dart
│ │ └── widgets/  
│ │ ├── auth_form.dart # Form chung (email/password)
│ │ └── social_login_buttons.dart # Nút Google/Facebook
│ │
│ ├── user/ # Module User (Profile/Settings)
│ │ └── ... # Cấu trúc tương tự Auth
│ │
│ └── dashboard/ # Module Dashboard
│ └── ... # Cấu trúc tương tự
│
├── app.dart # Khởi tạo App + Router + Theme
└── main.dart # Entry point (runApp)

assets/ # Thư mục assets
├── images/ # Ảnh PNG/JPG
│ ├── logo.png # Logo app
│ ├── background/ # Ảnh nền
│ └── products/ # Ảnh sản phẩm
├── icons/ # Icons SVG
│ ├── home.svg  
│ ├── profile.svg  
│ └── settings.svg  
└── fonts/ # Font chữ tùy chỉnh
└── custom_font.ttf

.env # biến môi trường DEV
.env.production # biến môi trường product

Giải Thích Các Thành Phần Chính

1. Core Layer
   File/Directory Chức Năng
   api_endpoints.dart Chứa base URL và các endpoint API (ví dụ: static const String login = '/auth/login')
   api_client.dart Cấu hình Dio (base URL, timeout, headers) và xử lý lỗi chung
   auth_interceptor.dart Tự động thêm token vào header request
   app_router.dart Khai báo tất cả routes dùng GoRouter/AutoRoute
   route_guards.dart Kiểm tra điều kiện trước khi điều hướng (ví dụ: đã đăng nhập chưa?)
   primary_button.dart Nút bấm có style đồng bộ cho toàn app
   service_locator.dart Đăng ký dependencies với GetIt (BLoC, UseCase, Repository...)
2. Auth Module (Ví dụ)
   File/Directory Chức Năng
   auth_remote_data_source.dart Gọi API login/register/forgot password
   auth_local_data_source.dart Lưu token/user vào cache (Hive/SharedPreferences) - Khởi tạo sẵn chưa dùng
   auth_entity.dart Đối tượng nghiệp vụ (ví dụ: AuthEntity chứa token)
   login_use_case.dart Đóng gói logic đăng nhập, gọi repository
   login_bloc.dart Xử lý event (LoginButtonPressed) và emit state tương ứng
   login_page.dart Màn hình UI, sử dụng BlocBuilder để hiển thị state
3. Shared Widgets
   File/Directory Chức Năng
   error_dialog.dart Dialog hiển thị lỗi thống nhất
   password_field.dart TextField nhập mật khẩu có toggle hiển thị
   skeleton_loader.dart Hiệu ứng loading skeleton
   📌 Lưu Ý Khi Áp Dụng
   Không bắt buộc triển khai tất cả:

File cache (auth_local_data_source.dart) có thể bỏ qua nếu chưa cần.

Custom transition/guard chỉ cần thiết cho app phức tạp.

Dễ dàng mở rộng:

Thêm module mới (ví dụ: payment) bằng cách copy cấu trúc auth.

Thêm widget chung vào shared/widgets/.

Phù hợp cho team:

Mỗi thành viên có thể làm việc độc lập trên từng module.

BLoC và use cases giúp chia nhỏ logic dễ test.

MÔ TẢ CHI TIẾT CÁC THÀNH PHẦN MỚI (ẢNH/ICONS)

1. Thư mục assets/
   Thư mục Mục đích
   images/ Chứa ảnh bitmap (PNG/JPG) - Nên phân loại theo mục đích (logo, background)
   icons/ Chứa icon dạng SVG - Đặt tên theo chức năng (e.g. home_icon.svg)
   fonts/ Font chữ tùy chỉnh (e.g. Roboto, Poppins)
2. File mới trong core/
   File Mục đích
   asset_constants.dart Khai báo đường dẫn ảnh/icons dạng constant:
   static const String appLogo = 'assets/images/logo.png';
   cached_image.dart Widget load ảnh có cache (dùng cached_network_image)
   svg_icon.dart Widget hiển thị SVG với màu/tùy chỉnh:
   SvgIcon('assets/icons/home.svg', color: Colors.blue)
   image_utils.dart Helper xử lý ảnh:

- ImageUtils.crop()
- ImageUtils.compress()

3. Cấu hình pubspec.yaml
   Thêm đoạn sau để Flutter nhận diện assets:

yaml
flutter:
assets: - assets/images/ - assets/icons/ - assets/fonts/
fonts: - family: CustomFont
fonts: - asset: assets/fonts/custom_font.ttf
📌 LƯU Ý KHI TRIỂN KHAI
Tối ưu ảnh:

Nén ảnh trước khi đưa vào thư mục assets/images/ (dùng tool như TinyPNG).

Với ảnh từ URL, dùng cached_network_image để cache.

SVG:

Sử dụng package flutter_svg để hiển thị.

Luôn kiểm tra kích thước icon tránh bể hình.

Font chữ:

Khai báo font trong pubspec.yaml trước khi dùng trong text_styles.dart.
