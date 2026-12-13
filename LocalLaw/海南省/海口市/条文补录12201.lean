import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第一条（节选）　为了加强燃气行业管理，规范燃气经营行为，维护燃气用户和经营企业的合法权益，保障燃气的正常供应和安全使用，促进燃气事业发展，根据国务院《城镇燃气管理条例》《海南省燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a85441047056_1 : Rule :=
  ⟨["加强燃气行业管理", "规范燃气经营行为", "维护燃气用户和经营企业的合法权益", "保障燃气的正常供应和安全使用", "促进燃气事业发展"], some "根据国务院《城镇燃气管理条例》《海南省燃气管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_a85441047056_1 (e : Review) :
    linked check_a85441047056_1 e = true ↔ e.sameVersion = true ∧ check_a85441047056_1.goals ≠ [] ∧
      (∀ g ∈ check_a85441047056_1.goals, e.supported g = true) ∧
      (∀ s, check_a85441047056_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a85441047056_1.background = some s → e.identified s = true) :=
  linked_iff check_a85441047056_1 e
set_option maxRecDepth 4096 in
example : tests check_a85441047056_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第一条（节选）　为了加强本市科学技术普及工作，提高公民科学文化素质，推动经济发展和社会进步,根据《中华人民共和国科学技术普及法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_beea3571e9a6_1 : Rule :=
  ⟨["加强本市科学技术普及工作", "提高公民科学文化素质", "推动经济发展和社会进步"], some "根据《中华人民共和国科学技术普及法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_beea3571e9a6_1 (e : Review) :
    linked check_beea3571e9a6_1 e = true ↔ e.sameVersion = true ∧ check_beea3571e9a6_1.goals ≠ [] ∧
      (∀ g ∈ check_beea3571e9a6_1.goals, e.supported g = true) ∧
      (∀ s, check_beea3571e9a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_beea3571e9a6_1.background = some s → e.identified s = true) :=
  linked_iff check_beea3571e9a6_1 e
set_option maxRecDepth 4096 in
example : tests check_beea3571e9a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
