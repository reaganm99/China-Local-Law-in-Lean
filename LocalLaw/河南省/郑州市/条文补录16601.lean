import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第一条（节选）　为规范社会急救医疗秩序，及时有效地抢救急、危、重伤病员，救死扶伤，保障公民生命安全，促进社会急救医疗事业发展，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1fed1a9eb02e_1 : Rule :=
  ⟨["规范社会急救医疗秩序，及时有效地抢救急、危、重伤病员，救死扶伤，保障公民生命安全，促进社会急救医疗事业发展"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_1fed1a9eb02e_1 (e : Review) :
    linked check_1fed1a9eb02e_1 e = true ↔ e.sameVersion = true ∧ check_1fed1a9eb02e_1.goals ≠ [] ∧
      (∀ g ∈ check_1fed1a9eb02e_1.goals, e.supported g = true) ∧
      (∀ s, check_1fed1a9eb02e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1fed1a9eb02e_1.background = some s → e.identified s = true) :=
  linked_iff check_1fed1a9eb02e_1 e
set_option maxRecDepth 4096 in
example : tests check_1fed1a9eb02e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第一条（节选）　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，推动经济社会高质量发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_630ed554cab9_1 : Rule :=
  ⟨["加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，推动经济社会高质量发展，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_630ed554cab9_1 (e : Review) :
    linked check_630ed554cab9_1 e = true ↔ e.sameVersion = true ∧ check_630ed554cab9_1.goals ≠ [] ∧
      (∀ g ∈ check_630ed554cab9_1.goals, e.supported g = true) ∧
      (∀ s, check_630ed554cab9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_630ed554cab9_1.background = some s → e.identified s = true) :=
  linked_iff check_630ed554cab9_1 e
set_option maxRecDepth 4096 in
example : tests check_630ed554cab9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
