import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第五十二条（节选）　本条例规定的行政处罚，法律法规另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_cde8c0d8a177_52 : Rule :=
  ⟨"本条例规定的行政处罚，", "法律法规另有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_cde8c0d8a177_52 (e : Evidence) :
    review check_cde8c0d8a177_52 e = branch check_cde8c0d8a177_52 ↔ matched check_cde8c0d8a177_52 e :=
  branch_iff check_cde8c0d8a177_52 e
example : tests check_cde8c0d8a177_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_c6a337a87b6d_40 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_c6a337a87b6d_40 (e : Evidence) :
    review check_c6a337a87b6d_40 e = branch check_c6a337a87b6d_40 ↔ matched check_c6a337a87b6d_40 e :=
  branch_iff check_c6a337a87b6d_40 e
example : tests check_c6a337a87b6d_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
