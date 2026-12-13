import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第三十五条（节选）　违反本条例规定的行为,法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_0d0b2a2ed124_35 : Rule :=
  ⟨"违反本条例规定的行为,", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_0d0b2a2ed124_35 (e : Evidence) :
    review check_0d0b2a2ed124_35 e = branch check_0d0b2a2ed124_35 ↔ matched check_0d0b2a2ed124_35 e :=
  branch_iff check_0d0b2a2ed124_35 e
example : tests check_0d0b2a2ed124_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
