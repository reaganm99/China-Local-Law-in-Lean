import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第一条（节选）　为了加强西津国家湿地公园的保护和管理，根据有关法律、法规的规定，制定本条例。
制定目的与明列依据核对
-/
def check_c5f3aacb4d97_1 : Rule :=
  ⟨["加强西津国家湿地公园的保护和管理"], some "根据有关法律、法规的规定", none⟩
theorem rule_c5f3aacb4d97_1 (e : Review) :
    linked check_c5f3aacb4d97_1 e = true ↔ e.sameVersion = true ∧ check_c5f3aacb4d97_1.goals ≠ [] ∧
      (∀ g ∈ check_c5f3aacb4d97_1.goals, e.supported g = true) ∧
      (∀ s, check_c5f3aacb4d97_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c5f3aacb4d97_1.background = some s → e.identified s = true) :=
  linked_iff check_c5f3aacb4d97_1 e
set_option maxRecDepth 4096 in
example : tests check_c5f3aacb4d97_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第一条（节选）　为了加强城乡规划管理，制止和查处违法建设，根据《中华人民共和国城乡规划法》、《中华人民共和国行政强制法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c3eb31063bae_1 : Rule :=
  ⟨["加强城乡规划管理", "制止和查处违法建设"], some "根据《中华人民共和国城乡规划法》、《中华人民共和国行政强制法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_c3eb31063bae_1 (e : Review) :
    linked check_c3eb31063bae_1 e = true ↔ e.sameVersion = true ∧ check_c3eb31063bae_1.goals ≠ [] ∧
      (∀ g ∈ check_c3eb31063bae_1.goals, e.supported g = true) ∧
      (∀ s, check_c3eb31063bae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c3eb31063bae_1.background = some s → e.identified s = true) :=
  linked_iff check_c3eb31063bae_1 e
set_option maxRecDepth 4096 in
example : tests check_c3eb31063bae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第一条（节选）　为了加强邕江滨水区域规划、建设和管理，打造“百里秀美邕江”，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_720546f42490_1 : Rule :=
  ⟨["加强邕江滨水区域规划、建设和管理", "打造“百里秀美邕江”"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_720546f42490_1 (e : Review) :
    linked check_720546f42490_1 e = true ↔ e.sameVersion = true ∧ check_720546f42490_1.goals ≠ [] ∧
      (∀ g ∈ check_720546f42490_1.goals, e.supported g = true) ∧
      (∀ s, check_720546f42490_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_720546f42490_1.background = some s → e.identified s = true) :=
  linked_iff check_720546f42490_1 e
set_option maxRecDepth 4096 in
example : tests check_720546f42490_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
