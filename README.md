A single SwiftUI paywall screen built from a Figma design. It has a plan picker (Yearly / Monthly), a "Start Free Trial" button, Restore Purchases, and links to the Terms of Use and Privacy Policy. Purchases are simulated without StoreKit: a loading state, then an alert with the result.


## MVVM
- It's the most natural pattern for SwiftUI. The `View` renders state declaratively, and an `@Observable` view model owns and updates that state.
- It's a perfect fit for one small screen: no extra layers (as in VIPER or Clean Architecture) and no extra boilerplate (as in TCA).
- Logic is separated from the UI, so `ContentViewModel` is easy to unit-test without SwiftUI.


## AI usage

**Roles.** I handled the architecture and code review myself. AI (Claude Code) built the design through **Figma MCP** and wrote the state logic, using my Swift skills for Claude (in particular `swiftui-expert-skill`).

**Delegated to AI:**
- pulling the design from Figma: sizes, colors, fonts, exporting icons to Assets;
- building the screen and its components;
- the loading / success / error logic and alerts;
- checking the result: builds and screenshots in the iOS Simulator.

**What I reviewed and changed myself:**
- project structure: organized files into `Models / ViewModels / Views / Components`, renamed types and assets;
- matching the design: the gradient behind the header, the image position, the links.

**Where AI fell short:**
- **Figma access.** Figma MCP can't read files you only have view access to, so I had to duplicate the design into my own Drafts.
- **Extra complexity.** AI sometimes proposed more complex solutions than needed (wrappers, `GeometryReader`), which I had to simplify during review.
