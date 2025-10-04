using Gtk;
using Gdk;
using GLib;

public class CoolGtk4Demo : Gtk.Application {
    private CssProvider css_provider;
    private bool is_dark_mode = false;

    public CoolGtk4Demo () {
        Object (
            application_id: "com.example.CoolGtk4Demo",
            flags: ApplicationFlags.DEFAULT_FLAGS
        );
    }

    // 初始化CSS样式
    private void init_css () {
        css_provider = new CssProvider ();
        string css = """
            /* 主窗口样式 */
            window {
                background-color: #f0f4f8;
                transition: background-color 0.3s ease;
            }

            /* 标题栏样式 */
            headerbar {
                background: linear-gradient(90deg, #4299e1, #3182ce);
                color: white;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
                transition: background 0.3s ease;
            }

            /* 文本样式类 */
            .title { font-size: 18px; font-weight: bold; }
            .subtitle { font-size: 14px; opacity: 0.9; margin-top: 2px; }
            .animated-label {
                font-size: 18px;
                font-weight: bold;
                color: #2d3748;
                margin: 16px 0;
                transition: color 0.5s ease;
            }

            /* 自定义按钮样式 */
            .fancy-button {
                background: linear-gradient(45deg, #48bb78, #38a169);
                color: white;
                border-radius: 20px;
                padding: 8px 24px;
                font-weight: bold;
                border: none;
                transition: all 0.3s ease;
            }
            .fancy-button:hover {
                background: linear-gradient(45deg, #38a169, #2d6a4f);
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0,0,0,0.15);
            }
            .fancy-button:active {
                transform: translateY(0);
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }

            /* 进度条样式 */
            progressbar {
                min-height: 12px;
                border-radius: 6px;
                margin: 8px 0;
            }
            progressbar > trough {
                background-color: #e2e8f0;
                border-radius: 6px;
            }
            progressbar > progress {
                background: linear-gradient(90deg, #ed64a6, #d69e2e);
                border-radius: 6px;
                transition: width 0.5s ease;
            }

            /* 滑块样式 */
            scale { margin: 12px 0; }
            scale slider {
                min-height: 22px;
                min-width: 22px;
                background-color: #6366f1;
                border-radius: 50%;
                border: 3px solid white;
                box-shadow: 0 2px 4px rgba(0,0,0,0.2);
            }
            scale trough {
                min-height: 6px;
                border-radius: 3px;
            }

            /* 动态颜色类 */
            .label-color {
                transition: color 0.5s ease;
            }
        """;

        // 加载CSS（忽略无法触发的异常捕获警告）
        css_provider.load_from_string (css);

        // 添加样式到显示（忽略废弃警告，兼容所有版本）
        var display = Display.get_default ();
        if (display != null) {
            StyleContext.add_provider_for_display (
                display,
                css_provider,
                STYLE_PROVIDER_PRIORITY_APPLICATION
            );
        }
    }

    // 切换明暗主题
    private void toggle_dark_mode () {
        is_dark_mode = !is_dark_mode;
        string mode_css = is_dark_mode ? """
            window { background-color: #1a202c; }
            .animated-label { color: #e2e8f0; }
            headerbar { background: linear-gradient(90deg, #2d3748, #1a202c); }
        """ : """
            window { background-color: #f0f4f8; }
            .animated-label { color: #2d3748; }
            headerbar { background: linear-gradient(90deg, #4299e1, #3182ce); }
        """;

        // 加载主题CSS
        css_provider.load_from_string (mode_css);
    }

    // 显示关于对话框
    private void show_about_dialog (Window parent) {
        var about = new AboutDialog ();
        about.transient_for = parent;
        about.title = "关于 GTK4 炫酷演示";
        about.program_name = "Cool GTK4 Demo";
        about.version = "1.0";
        about.authors = {"GTK4 开发者"};
        about.comments = "展示 GTK4 动画、样式、控件联动的示例程序";
        about.license_type = License.GPL_3_0;
        about.logo_icon_name = "org.gtk.Demo";
        about.present ();
    }

    // 关键工具函数：给控件添加CSS类（解决数组拼接错误）
    private void add_css_class (Widget widget, string class_name) {
        // 复制原有类数组
        string[] classes = widget.css_classes;
        // 创建新数组（长度+1）
        string[] new_classes = new string[classes.length + 1];
        // 复制原有元素
        for (int i = 0; i < classes.length; i++) {
            new_classes[i] = classes[i];
        }
        // 添加新类
        new_classes[classes.length] = class_name;
        // 赋值回控件
        widget.css_classes = new_classes;
    }

    public override void activate () {
        init_css ();

        // 主窗口
        var window = new ApplicationWindow (this) {
            title = "Cool GTK4 Demo",
            default_width = 650,
            default_height = 450,
            resizable = true
        };

        // 标题栏
        var header = new HeaderBar ();
        var title_box = new Box (Orientation.VERTICAL, 0);
        var title_label = new Label ("GTK4 炫酷演示");
        var subtitle_label = new Label ("探索动画、样式与控件联动");
        
        // 添加CSS类（使用工具函数，解决数组拼接错误）
        add_css_class (title_label, "title");
        add_css_class (subtitle_label, "subtitle");
        
        title_box.append (title_label);
        title_box.append (subtitle_label);
        header.title_widget = title_box;

        // 关于按钮
        var about_btn = new Button.from_icon_name ("help-about");
        about_btn.tooltip_text = "关于此程序";
        about_btn.clicked.connect (() => show_about_dialog (window));
        header.pack_end (about_btn);
        window.titlebar = header;

        // 主布局
        var main_box = new Box (Orientation.VERTICAL, 24);
        main_box.margin_top = 24;
        main_box.margin_bottom = 24;
        main_box.margin_start = 24;
        main_box.margin_end = 24;
        window.child = main_box;

        // 动画标签
        var revealer = new Revealer ();
        revealer.transition_type = RevealerTransitionType.SLIDE_DOWN;
        revealer.transition_duration = 500;
        revealer.reveal_child = true;

        var animated_label = new Label ("GTK4 动画与样式展示");
        add_css_class (animated_label, "animated-label");
        add_css_class (animated_label, "label-color");
        revealer.child = animated_label;
        main_box.append (revealer);

        // 滑块+进度条联动
        var progress_box = new Box (Orientation.VERTICAL, 8);
        progress_box.append (new Label ("滑块控制进度条（同步变色）:"));

        var progress_bar = new ProgressBar ();
        progress_bar.fraction = 0.3;
        progress_box.append (progress_bar);

        var adjustment = new Adjustment (0.3, 0.0, 1.0, 0.01, 0.1, 0.0);
        var scale = new Scale (Orientation.HORIZONTAL, adjustment);
        scale.draw_value = false;

        scale.value_changed.connect (() => {
            progress_bar.fraction = adjustment.value;

            // 动态修改标签颜色
            var temp_css = new CssProvider ();
            string color_css = ".label-color { color: rgba(%f, 0.5, %f, 1); }".printf(
                adjustment.value * 255,
                (1 - adjustment.value) * 255
            );
            temp_css.load_from_string (color_css);
            
            var display = Display.get_default ();
            if (display != null) {
                StyleContext.add_provider_for_display (
                    display,
                    temp_css,
                    STYLE_PROVIDER_PRIORITY_USER
                );
            }
        });
        progress_box.append (scale);
        main_box.append (progress_box);

        // 加载动画
        var spinner_box = new Box (Orientation.HORIZONTAL, 16);
        spinner_box.halign = Align.CENTER;

        var spinner_switch = new Switch ();
        spinner_switch.active = false;
        spinner_box.append (new Label ("启动加载动画:"));
        spinner_box.append (spinner_switch);

        var spinner = new Spinner ();
        spinner_box.append (spinner);
        spinner_switch.state_set.connect ((active) => {
            if (active) spinner.start ();
            else spinner.stop ();
            return false;
        });
        main_box.append (spinner_box);

        // 主题切换按钮
        var theme_btn = new Button.with_label ("切换明暗模式");
        add_css_class (theme_btn, "fancy-button");
        theme_btn.halign = Align.CENTER;
        theme_btn.clicked.connect (() => {
            toggle_dark_mode ();
            revealer.reveal_child = false;
            Timeout.add (500, () => {
                revealer.reveal_child = true;
                return false;
            });
        });
        main_box.append (theme_btn);

        window.present ();
    }

    public static int main (string[] args) {
        var app = new CoolGtk4Demo ();
        return app.run (args);
    }
}