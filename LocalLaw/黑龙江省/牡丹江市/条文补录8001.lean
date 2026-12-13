import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第三十条（节选）　法律、法规对物业管理有规定的，依照其规定。
另有规定援引核对
-/
def check_e0f78c6b535f_30 : Rule :=
  ⟨"", "法律、法规对物业管理有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_e0f78c6b535f_30 (e : Evidence) :
    review check_e0f78c6b535f_30 e = branch check_e0f78c6b535f_30 ↔ matched check_e0f78c6b535f_30 e :=
  branch_iff check_e0f78c6b535f_30 e
example : tests check_e0f78c6b535f_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
