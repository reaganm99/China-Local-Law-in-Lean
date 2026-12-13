import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第二十九条（节选）　除法律、法规另有规定外，同级行政机关和上下级行政机关之间应当共享政务数据，政务数据共享权限和流程按照国家和省有关规定执行。
另有规定例外核对
-/
def check_86e46b5115c1_29 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，同级行政机关和上下级行政机关之间应当共享政务数据，政务数据共享权限和流程按照国家和省有关规定执行", .law, [.regulation], false⟩
theorem rule_86e46b5115c1_29 (e : Evidence) :
    review check_86e46b5115c1_29 e = branch check_86e46b5115c1_29 ↔ matched check_86e46b5115c1_29 e :=
  branch_iff check_86e46b5115c1_29 e
example : tests check_86e46b5115c1_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
