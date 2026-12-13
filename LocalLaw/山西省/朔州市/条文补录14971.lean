import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第一条（节选）　为了加强对应县佛宫寺释迦塔（又名应县木塔，以下简称佛宫寺释迦塔）的保护，传承和弘扬历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f3dfb5f6dd55_1 : Rule :=
  ⟨["加强对应县佛宫寺释迦塔（又名应县木塔，以下简称佛宫寺释迦塔）的保护，传承和弘扬历史文化"], some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_f3dfb5f6dd55_1 (e : Review) :
    linked check_f3dfb5f6dd55_1 e = true ↔ e.sameVersion = true ∧ check_f3dfb5f6dd55_1.goals ≠ [] ∧
      (∀ g ∈ check_f3dfb5f6dd55_1.goals, e.supported g = true) ∧
      (∀ s, check_f3dfb5f6dd55_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f3dfb5f6dd55_1.background = some s → e.identified s = true) :=
  linked_iff check_f3dfb5f6dd55_1 e
set_option maxRecDepth 4096 in
example : tests check_f3dfb5f6dd55_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
