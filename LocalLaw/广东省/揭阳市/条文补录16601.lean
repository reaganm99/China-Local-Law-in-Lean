import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第一条（节选）　为了加强烟花爆竹燃放安全管理，保障公共安全和人身、财产安全，减少大气污染，改善环境质量，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8d1266d5c659_1 : Rule :=
  ⟨["加强烟花爆竹燃放安全管理，保障公共安全和人身、财产安全，减少大气污染，改善环境质量"], some "根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律法规", some "结合本市实际"⟩
theorem rule_8d1266d5c659_1 (e : Review) :
    linked check_8d1266d5c659_1 e = true ↔ e.sameVersion = true ∧ check_8d1266d5c659_1.goals ≠ [] ∧
      (∀ g ∈ check_8d1266d5c659_1.goals, e.supported g = true) ∧
      (∀ s, check_8d1266d5c659_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8d1266d5c659_1.background = some s → e.identified s = true) :=
  linked_iff check_8d1266d5c659_1 e
set_option maxRecDepth 4096 in
example : tests check_8d1266d5c659_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
