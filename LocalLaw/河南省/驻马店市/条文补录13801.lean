import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十条（节选）　二次供水设备前端应当加装符合国家标准的防倒流装置，并按照规定落实其他安全保障措施。
适用语境与履行义务
-/
def check_065526bfbc6a_40 : Rule :=
  ⟨"二次供水设备前端", "二次供水设备前端", "", "加装符合国家标准的防倒流装置，并按照规定落实其他安全保障措施", .duty⟩
theorem rule_065526bfbc6a_40 (e : Evidence) :
    review check_065526bfbc6a_40 e = outcome check_065526bfbc6a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_065526bfbc6a_40.context = .yes ∧ e.party check_065526bfbc6a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_065526bfbc6a_40.action = .yes ∧ qualification check_065526bfbc6a_40 e = .yes :=
  review_iff check_065526bfbc6a_40 e
example : tests check_065526bfbc6a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十八条（节选）　公共厕所使用人应当自觉维护公共厕所的清洁卫生，爱护公共卫生设施。
适用语境与履行义务
-/
def check_6e0584873b33_28 : Rule :=
  ⟨"公共厕所使用人", "公共厕所使用人", "", "自觉维护公共厕所的清洁卫生，爱护公共卫生设施", .duty⟩
theorem rule_6e0584873b33_28 (e : Evidence) :
    review check_6e0584873b33_28 e = outcome check_6e0584873b33_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_6e0584873b33_28.context = .yes ∧ e.party check_6e0584873b33_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6e0584873b33_28.action = .yes ∧ qualification check_6e0584873b33_28 e = .yes :=
  review_iff check_6e0584873b33_28 e
example : tests check_6e0584873b33_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第十六条（节选）　在人口集中地区和其他依法需要特殊保护的区域内，不得建设产生粉尘、恶臭等刺激性气味的项目。
适用语境与禁止行为
-/
def check_814908832c88_16 : Rule :=
  ⟨"在人口集中地区和其他依法需要特殊保护的区域内", "在人口集中地区和其他依法需要特殊保护的区域内", "", "建设产生粉尘、恶臭等刺激性气味的项目", .ban⟩
theorem rule_814908832c88_16 (e : Evidence) :
    review check_814908832c88_16 e = outcome check_814908832c88_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_814908832c88_16.context = .yes ∧ e.party check_814908832c88_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_814908832c88_16.action = .yes ∧ qualification check_814908832c88_16 e = .yes :=
  review_iff check_814908832c88_16 e
example : tests check_814908832c88_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
