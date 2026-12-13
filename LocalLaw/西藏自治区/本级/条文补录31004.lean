import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展
立法目的中相邻的多项目标
-/
def check_c8a4fd7ea7a5_1 : Rule :=
  ⟨["防御和减轻地震灾害", "保护人民生命和财产安全", "促进经济社会的可持续发展"], none, none⟩
theorem rule_c8a4fd7ea7a5_1 (e : Review) :
    linked check_c8a4fd7ea7a5_1 e = true ↔ e.sameVersion = true ∧ check_c8a4fd7ea7a5_1.goals ≠ [] ∧
      (∀ g ∈ check_c8a4fd7ea7a5_1.goals, e.supported g = true) ∧
      (∀ s, check_c8a4fd7ea7a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c8a4fd7ea7a5_1.background = some s → e.identified s = true) :=
  linked_iff check_c8a4fd7ea7a5_1 e
set_option maxRecDepth 4096 in
example : tests check_c8a4fd7ea7a5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
