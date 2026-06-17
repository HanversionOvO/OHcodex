import { common, Want } from '@kit.AbilityKit';
import { promptAction } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { BusinessError } from '@kit.BasicServicesKit';

const DOMAIN = 0x0000;
const TAG = 'ohcodex';

// HiShell 终端 (com.huawei.hmos.hishell / EntryAbility)
const HISHELL_BUNDLE = 'com.huawei.hmos.hishell';
const HISHELL_ABILITY = 'EntryAbility';

// 进程内只自动拉起一次终端,避免每次回到前台都跳转
let autoLaunched: boolean = false;

@Entry
@Component
struct Index {
  openHiShell(showToastOnOk: boolean) {
    let ctx = getContext(this) as common.UIAbilityContext;
    let want: Want = {
      bundleName: HISHELL_BUNDLE,
      abilityName: HISHELL_ABILITY
    };
    ctx.startAbility(want).then(() => {
      hilog.info(DOMAIN, TAG, '%{public}s', 'HiShell launched');
      if (showToastOnOk) {
        promptAction.showToast({ message: '已打开终端 HiShell' });
      }
    }).catch((err: BusinessError) => {
      hilog.error(DOMAIN, TAG, 'startAbility failed: %{public}s', JSON.stringify(err));
      promptAction.showToast({ message: '无法打开 HiShell,请确认已安装。错误码: ' + err.code });
    });
  }

  aboutToAppear(): void {
    // 打开软件时自动拉起终端
    if (!autoLaunched) {
      autoLaunched = true;
      this.openHiShell(false);
    }
  }

  @Builder
  Step(num: string, text: string) {
    Row({ space: 12 }) {
      Text(num)
        .width(26)
        .height(26)
        .borderRadius(13)
        .backgroundColor('#007DFF')
        .fontColor(Color.White)
        .fontSize(14)
        .textAlign(TextAlign.Center)
      Text(text)
        .fontSize(15)
        .fontColor('#333333')
        .layoutWeight(1)
    }
    .alignItems(VerticalAlign.Top)
    .width('100%')
  }

  @Builder
  Cmd(cmd: string) {
    Text(cmd)
      .fontFamily('monospace')
      .fontSize(14)
      .fontColor('#0A0A0A')
      .backgroundColor('#F2F3F5')
      .borderRadius(8)
      .padding({ left: 12, right: 12, top: 8, bottom: 8 })
      .width('100%')
      .margin({ top: 4, bottom: 4 })
  }

  build() {
    Column() {
      Scroll() {
        Column({ space: 18 }) {
          // 标题
          Column({ space: 6 }) {
            Text('AI 编程命令行')
              .fontSize(28)
              .fontWeight(FontWeight.Bold)
              .fontColor('#0A0A0A')
            Text('在 HarmonyOS 上使用 Codex 与 Claude Code')
              .fontSize(14)
              .fontColor('#888888')
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')

          // 使用方法卡片
          Column({ space: 10 }) {
            Text('使用方法')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .fontColor('#0A0A0A')
            this.Step('1', '点击下方「打开终端」,会自动跳转到 HiShell 终端。')
            this.Step('2', '输入对应命令并回车即可启动:')
            this.Cmd('codex      # OpenAI Codex')
            this.Cmd('claude     # Anthropic Claude Code')
            this.Step('3', '首次使用需登录,按各自提示完成认证。')
            this.Step('4', '配置与历史分别保存在 ~/.codex 与 ~/.claude 目录下。')
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')
          .padding(16)
          .backgroundColor('#FFFFFF')
          .borderRadius(16)
          .shadow({ radius: 12, color: '#11000000', offsetY: 2 })

          // 工具卡片
          Column({ space: 10 }) {
            Text('已内置命令')
              .fontSize(18)
              .fontWeight(FontWeight.Medium)
              .fontColor('#0A0A0A')
            Row({ space: 10 }) {
              Text('codex')
                .fontFamily('monospace').fontSize(14).fontColor('#FFFFFF')
                .backgroundColor('#10A37F').borderRadius(6)
                .padding({ left: 10, right: 10, top: 4, bottom: 4 })
              Text('OpenAI Codex CLI')
                .fontSize(14).fontColor('#555555').layoutWeight(1)
            }.width('100%')
            Row({ space: 10 }) {
              Text('claude')
                .fontFamily('monospace').fontSize(14).fontColor('#FFFFFF')
                .backgroundColor('#D97757').borderRadius(6)
                .padding({ left: 10, right: 10, top: 4, bottom: 4 })
              Text('Anthropic Claude Code')
                .fontSize(14).fontColor('#555555').layoutWeight(1)
            }.width('100%')
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')
          .padding(16)
          .backgroundColor('#FFFFFF')
          .borderRadius(16)
          .shadow({ radius: 12, color: '#11000000', offsetY: 2 })

          // 提示卡片
          Column({ space: 8 }) {
            Text('提示')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .fontColor('#0A0A0A')
            Text('• codex 与 claude 已作为系统命令安装,可在终端任意目录直接调用。')
              .fontSize(14)
              .fontColor('#555555')
            Text('• 若提示找不到命令,请重启设备后重试。')
              .fontSize(14)
              .fontColor('#555555')
            Text('• 退出:在其界面中输入 /quit 或按 Ctrl+C。')
              .fontSize(14)
              .fontColor('#555555')
          }
          .alignItems(HorizontalAlign.Start)
          .width('100%')
          .padding(16)
          .backgroundColor('#FFFBF0')
          .borderRadius(16)
        }
        .padding(20)
        .width('100%')
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
      .align(Alignment.Top)

      // 底部按钮
      Button('打开终端')
        .width('100%')
        .height(50)
        .fontSize(17)
        .fontWeight(FontWeight.Medium)
        .backgroundColor('#007DFF')
        .borderRadius(25)
        .margin({ left: 20, right: 20, bottom: 24, top: 8 })
        .onClick(() => this.openHiShell(true))
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F6F8')
  }
}
