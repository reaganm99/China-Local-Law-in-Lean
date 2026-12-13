import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第一条（节选）　为了加强福州历史文化名城的保护和管理，继承和弘扬优秀历史文化，促进经济和社会协调发展，根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_25f57fdafde8_1 : Rule :=
  ⟨["加强福州历史文化名城的保护和管理", "继承和弘扬优秀历史文化", "促进经济和社会协调发展"], some "根据《中华人民共和国城乡规划法》《历史文化名城名镇名村保护条例》《福建省历史文化名城名镇名村和传统村落保护条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_25f57fdafde8_1 (e : Review) :
    linked check_25f57fdafde8_1 e = true ↔ e.sameVersion = true ∧ check_25f57fdafde8_1.goals ≠ [] ∧
      (∀ g ∈ check_25f57fdafde8_1.goals, e.supported g = true) ∧
      (∀ s, check_25f57fdafde8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25f57fdafde8_1.background = some s → e.identified s = true) :=
  linked_iff check_25f57fdafde8_1 e
set_option maxRecDepth 4096 in
example : tests check_25f57fdafde8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第一条（节选）　为了加强对寿山石资源的保护，规范寿山石资源的开采活动，根据《中华人民共和国矿产资源法》以及《福建省矿产资源条例》等法律法规，结合本市实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_48bfa20e89df_1 : Rule :=
  ⟨["加强对寿山石资源的保护", "规范寿山石资源的开采活动"], some "根据《中华人民共和国矿产资源法》以及《福建省矿产资源条例》等法律法规", some "结合本市实际"⟩
theorem rule_48bfa20e89df_1 (e : Review) :
    linked check_48bfa20e89df_1 e = true ↔ e.sameVersion = true ∧ check_48bfa20e89df_1.goals ≠ [] ∧
      (∀ g ∈ check_48bfa20e89df_1.goals, e.supported g = true) ∧
      (∀ s, check_48bfa20e89df_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_48bfa20e89df_1.background = some s → e.identified s = true) :=
  linked_iff check_48bfa20e89df_1 e
set_option maxRecDepth 4096 in
example : tests check_48bfa20e89df_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
