import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第一条（节选）　为了治理货物运输车辆超限超载行为，保障公路安全和畅通，预防和减少交通事故，保护人民群众生命和财产安全，根据《中华人民共和国安全生产法》、《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bdf1d6c99213_1 : Rule :=
  ⟨["治理货物运输车辆超限超载行为，保障公路安全和畅通，预防和减少交通事故，保护人民群众生命和财产安全"], some "根据《中华人民共和国安全生产法》、《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_bdf1d6c99213_1 (e : Review) :
    linked check_bdf1d6c99213_1 e = true ↔ e.sameVersion = true ∧ check_bdf1d6c99213_1.goals ≠ [] ∧
      (∀ g ∈ check_bdf1d6c99213_1.goals, e.supported g = true) ∧
      (∀ s, check_bdf1d6c99213_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bdf1d6c99213_1.background = some s → e.identified s = true) :=
  linked_iff check_bdf1d6c99213_1 e
set_option maxRecDepth 4096 in
example : tests check_bdf1d6c99213_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
