import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第一条（节选）　为了加强本市城市绿化建设管理，保护改善生态环境，提高城市绿化美化水平，增进人民身心健康，根据国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bd3a2edd12a5_1 : Rule :=
  ⟨["加强本市城市绿化建设管理", "保护改善生态环境", "提高城市绿化美化水平", "增进人民身心健康"], some "根据国务院《城市绿化条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_bd3a2edd12a5_1 (e : Review) :
    linked check_bd3a2edd12a5_1 e = true ↔ e.sameVersion = true ∧ check_bd3a2edd12a5_1.goals ≠ [] ∧
      (∀ g ∈ check_bd3a2edd12a5_1.goals, e.supported g = true) ∧
      (∀ s, check_bd3a2edd12a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bd3a2edd12a5_1.background = some s → e.identified s = true) :=
  linked_iff check_bd3a2edd12a5_1 e
set_option maxRecDepth 4096 in
example : tests check_bd3a2edd12a5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第一条（节选）　为了加强对世界文化遗产锁阳城遗址的保护、管理和利用，根据《中华人民共和国文物保护法》《甘肃省文物保护条例》等法律、法规，结合锁阳城遗址保护实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a9636c9b0856_1 : Rule :=
  ⟨["加强对世界文化遗产锁阳城遗址的保护、管理和利用"], some "根据《中华人民共和国文物保护法》《甘肃省文物保护条例》等法律、法规", some "结合锁阳城遗址保护实际"⟩
theorem rule_a9636c9b0856_1 (e : Review) :
    linked check_a9636c9b0856_1 e = true ↔ e.sameVersion = true ∧ check_a9636c9b0856_1.goals ≠ [] ∧
      (∀ g ∈ check_a9636c9b0856_1.goals, e.supported g = true) ∧
      (∀ s, check_a9636c9b0856_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a9636c9b0856_1.background = some s → e.identified s = true) :=
  linked_iff check_a9636c9b0856_1 e
set_option maxRecDepth 4096 in
example : tests check_a9636c9b0856_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
