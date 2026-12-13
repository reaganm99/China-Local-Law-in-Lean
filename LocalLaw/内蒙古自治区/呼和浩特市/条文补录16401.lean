import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第十七条（节选）　未取得运营证的车辆，不得从事公共汽车运营。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_207b63113ee8_17 : Rule :=
  ⟨"未取得运营证的车辆，", "本分句依上下文确定的适用主体", "", "从事公共汽车运营", .ban⟩
theorem rule_207b63113ee8_17 (e : Evidence) :
    review check_207b63113ee8_17 e = outcome check_207b63113ee8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_207b63113ee8_17.context = .yes ∧ e.party check_207b63113ee8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_207b63113ee8_17.action = .yes ∧ qualification check_207b63113ee8_17 e = .yes :=
  review_iff check_207b63113ee8_17 e
example : tests check_207b63113ee8_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第十三条（节选）　禁止店外经营、一证多点或者擅自变更经营地点经营。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f589ed6a6f43_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "店外经营、一证多点或者擅自变更经营地点经营", .ban⟩
theorem rule_f589ed6a6f43_13 (e : Evidence) :
    review check_f589ed6a6f43_13 e = outcome check_f589ed6a6f43_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f589ed6a6f43_13.context = .yes ∧ e.party check_f589ed6a6f43_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f589ed6a6f43_13.action = .yes ∧ qualification check_f589ed6a6f43_13 e = .yes :=
  review_iff check_f589ed6a6f43_13 e
example : tests check_f589ed6a6f43_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第十五条（节选）　禁止无证运输、超量运输、一证多用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f589ed6a6f43_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "无证运输、超量运输、一证多用", .ban⟩
theorem rule_f589ed6a6f43_15 (e : Evidence) :
    review check_f589ed6a6f43_15 e = outcome check_f589ed6a6f43_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f589ed6a6f43_15.context = .yes ∧ e.party check_f589ed6a6f43_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f589ed6a6f43_15.action = .yes ∧ qualification check_f589ed6a6f43_15 e = .yes :=
  review_iff check_f589ed6a6f43_15 e
example : tests check_f589ed6a6f43_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十二条（节选）　禁止对电动自行车实施拆除或者改变限速器以及外设蓄电池托架、更换大功率蓄电池等改装关键性组件的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd4f3347fa18_12 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "对电动自行车实施拆除或者改变限速器以及外设蓄电池托架、更换大功率蓄电池等改装关键性组件的行为", .ban⟩
theorem rule_fd4f3347fa18_12 (e : Evidence) :
    review check_fd4f3347fa18_12 e = outcome check_fd4f3347fa18_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd4f3347fa18_12.context = .yes ∧ e.party check_fd4f3347fa18_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd4f3347fa18_12.action = .yes ∧ qualification check_fd4f3347fa18_12 e = .yes :=
  review_iff check_fd4f3347fa18_12 e
example : tests check_fd4f3347fa18_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第二十四条（节选）　文化、出版、工商、公安等部门，要加强对文化市场的管理，严禁出版、传播反动、淫秽和其它有害公民身心健康的书刊、图片、音像等制品，净化文化环境。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6763d18b9d4d_24 : Rule :=
  ⟨"文化、出版、工商、公安等部门，要加强对文化市场的管理，", "本分句依上下文确定的适用主体", "", "出版、传播反动、淫秽和其它有害公民身心健康的书刊、图片、音像等制品，净化文化环境", .ban⟩
theorem rule_6763d18b9d4d_24 (e : Evidence) :
    review check_6763d18b9d4d_24 e = outcome check_6763d18b9d4d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6763d18b9d4d_24.context = .yes ∧ e.party check_6763d18b9d4d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6763d18b9d4d_24.action = .yes ∧ qualification check_6763d18b9d4d_24 e = .yes :=
  review_iff check_6763d18b9d4d_24 e
example : tests check_6763d18b9d4d_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十二条（节选）　网络信息内容服务平台采用个性化算法推荐技术等推送信息，应当坚持主流价值导向，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd355c1b82ca_12 : Rule :=
  ⟨"网络信息内容服务平台采用个性化算法推荐技术等推送信息，", "本分句依上下文确定的适用主体", "", "坚持主流价值导向", .duty⟩
theorem rule_fd355c1b82ca_12 (e : Evidence) :
    review check_fd355c1b82ca_12 e = outcome check_fd355c1b82ca_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd355c1b82ca_12.context = .yes ∧ e.party check_fd355c1b82ca_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd355c1b82ca_12.action = .yes ∧ qualification check_fd355c1b82ca_12 e = .yes :=
  review_iff check_fd355c1b82ca_12 e
example : tests check_fd355c1b82ca_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
