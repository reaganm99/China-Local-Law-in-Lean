import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第二十三条（节选）　电梯维护保养、检验、检测等日常运行费用和电梯的修理费用由电梯所有权人承担，合同另有约定的，从其约定。
另有约定援引核对
-/
def check_5b0652b90ba5_23 : Rule :=
  ⟨"电梯维护保养、检验、检测等日常运行费用和电梯的修理费用由电梯所有权人承担，", "合同另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_5b0652b90ba5_23 (e : Evidence) :
    review check_5b0652b90ba5_23 e = branch check_5b0652b90ba5_23 ↔ matched check_5b0652b90ba5_23 e :=
  branch_iff check_5b0652b90ba5_23 e
example : tests check_5b0652b90ba5_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
