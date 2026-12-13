import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十八条（节选）　双方另有约定的，从其约定。
另有约定援引核对
-/
def check_b895a1a5951d_38 : Rule :=
  ⟨"", "双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_b895a1a5951d_38 (e : Evidence) :
    review check_b895a1a5951d_38 e = branch check_b895a1a5951d_38 ↔ matched check_b895a1a5951d_38 e :=
  branch_iff check_b895a1a5951d_38 e
example : tests check_b895a1a5951d_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
