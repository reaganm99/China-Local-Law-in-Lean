import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第一条（节选）　为了规范烟花爆竹燃放行为，保障公共安全和人身、财产安全，改善环境质量，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_61b347cb2aa0_1 : Rule :=
  ⟨["规范烟花爆竹燃放行为，保障公共安全和人身、财产安全，改善环境质量"], some "根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_61b347cb2aa0_1 (e : Review) :
    linked check_61b347cb2aa0_1 e = true ↔ e.sameVersion = true ∧ check_61b347cb2aa0_1.goals ≠ [] ∧
      (∀ g ∈ check_61b347cb2aa0_1.goals, e.supported g = true) ∧
      (∀ s, check_61b347cb2aa0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_61b347cb2aa0_1.background = some s → e.identified s = true) :=
  linked_iff check_61b347cb2aa0_1 e
set_option maxRecDepth 4096 in
example : tests check_61b347cb2aa0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第一条（节选）　为了规范院前医疗急救行为，提高院前医疗急救水平，健全院前医疗急救服务体系，及时有效地抢救急危重症患者，根据《中华人民共和国基本医疗卫生与健康促进法》《中华人民共和国突发事件应对法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a3808cc90842_1 : Rule :=
  ⟨["规范院前医疗急救行为，提高院前医疗急救水平，健全院前医疗急救服务体系，及时有效地抢救急危重症患者"], some "根据《中华人民共和国基本医疗卫生与健康促进法》《中华人民共和国突发事件应对法》等法律、法规", some "结合本市实际"⟩
theorem rule_a3808cc90842_1 (e : Review) :
    linked check_a3808cc90842_1 e = true ↔ e.sameVersion = true ∧ check_a3808cc90842_1.goals ≠ [] ∧
      (∀ g ∈ check_a3808cc90842_1.goals, e.supported g = true) ∧
      (∀ s, check_a3808cc90842_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3808cc90842_1.background = some s → e.identified s = true) :=
  linked_iff check_a3808cc90842_1 e
set_option maxRecDepth 4096 in
example : tests check_a3808cc90842_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
