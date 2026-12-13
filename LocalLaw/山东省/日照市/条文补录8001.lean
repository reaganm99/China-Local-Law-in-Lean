import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二条（节选）　法律、法规对风景名胜公园、湿地公园、森林公园等的管理另有规定的，适用其规定。
另有规定援引核对
-/
def check_d3134a3c0314_2 : Rule :=
  ⟨"", "法律、法规对风景名胜公园、湿地公园、森林公园等的管理另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_d3134a3c0314_2 (e : Evidence) :
    review check_d3134a3c0314_2 e = branch check_d3134a3c0314_2 ↔ matched check_d3134a3c0314_2 e :=
  branch_iff check_d3134a3c0314_2 e
example : tests check_d3134a3c0314_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
