Line Spin
----

### 使用者影响

本地开发使用 Calcit CLI 和 `@calcit/procs` **0.62.0-alpha.5**。升级后请重装依赖、编译并刷新。轨迹公式、默认参数、滑块、端点和页面 `hud!` 提示保持原行为。

依赖配对 Phlox 0.13.9、Touch Control 0.0.57、JS FFI 0.2.44 和 Pointed Prompt 0.0.44。八个应用控件通过 `phlox.core/on-fn` 派发 `PhloxOp` 事件并在 `app.main/decode-op` 解码为具名 `app.schema/Op`。轨迹继续使用 `Trail`，状态使用 `Store`。原 CSS 来源保持。

### 开发与验收

使用 Node24、Yarn4.18.0、Caps0.1.2，包龄明确60分钟，无版本豁免。

```sh
caps --strict --ci
yarn install --immutable
caps verify --toolchain
calcit --check-only --all-defs
calcit fix --workflow strict --verify
calcit test --require-match
yarn compile
yarn build
yarn dev
```

本地完整 strict、253/253 定义、原三项附带测试、
immutable安装、工具链配对及构建通过，源码unsafe/deprecated均0。
先前版本曾在 IAB 拖动 steps 从200到260，拖动端点从(100,200)到(140,240)，
几何和显示坐标随之变化；刷新恢复默认，控制台无警告/错误；本次 0.52.0 升级尚未重新进行浏览器验收。
未宣称其余全部参数、HMR、触控、移动硬件或跨浏览器验收，开放UI/派发边界保留。
Pixi大chunk提示保留，不提高阈值隐藏。

### 前端发布

本地默认相对路径；原生产CDN为 https://cos-sh.tiye.me/Quamolit/line-spin/ 。
PR只检查、构建并保存原artifact，不上传COS/rsync，不宣称已有远端预览。
main或原手动main发布才上传dist/assets，以COS action内置public-base-url校验，
成功后执行原rsync路径。旧main revision守卫、发布条件、串行队列均不变。
Actions改为对应精确正式tag，接受可移动tag风险；不增加上传校验脚本。
不提交compact.cirru/package.cirru/js-out/dist，本轮不合并部署生产。

Workflow: https://github.com/Phlox-GL/phlox-workflow

### License

MIT
