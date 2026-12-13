import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《楚雄彝族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756d8cd00a3dc4
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规另有规定的从其规定。
另有规定援引核对
-/
def check_d0d36481cb91_24 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_d0d36481cb91_24 (e : Evidence) :
    review check_d0d36481cb91_24 e = branch check_d0d36481cb91_24 ↔ matched check_d0d36481cb91_24 e :=
  branch_iff check_d0d36481cb91_24 e
example : tests check_d0d36481cb91_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
