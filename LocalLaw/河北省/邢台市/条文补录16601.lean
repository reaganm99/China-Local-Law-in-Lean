import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第一条（节选）　为了加强河道采砂管理，维护采砂主体合法权益，规范河道采砂秩序，保障防洪及涉河工程安全,根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f451e0e16617_1 : Rule :=
  ⟨["加强河道采砂管理，维护采砂主体合法权益，规范河道采砂秩序，保障防洪及涉河工程安全"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_f451e0e16617_1 (e : Review) :
    linked check_f451e0e16617_1 e = true ↔ e.sameVersion = true ∧ check_f451e0e16617_1.goals ≠ [] ∧
      (∀ g ∈ check_f451e0e16617_1.goals, e.supported g = true) ∧
      (∀ s, check_f451e0e16617_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f451e0e16617_1.background = some s → e.identified s = true) :=
  linked_iff check_f451e0e16617_1 e
set_option maxRecDepth 4096 in
example : tests check_f451e0e16617_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第一条（节选）　为了加强烟花爆竹燃放管理，防治环境污染，保障公共安全和人身、财产安全，根据有关法律、法规，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_2e91f1077eee_1 : Rule :=
  ⟨["加强烟花爆竹燃放管理，防治环境污染，保障公共安全和人身、财产安全"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_2e91f1077eee_1 (e : Review) :
    linked check_2e91f1077eee_1 e = true ↔ e.sameVersion = true ∧ check_2e91f1077eee_1.goals ≠ [] ∧
      (∀ g ∈ check_2e91f1077eee_1.goals, e.supported g = true) ∧
      (∀ s, check_2e91f1077eee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2e91f1077eee_1.background = some s → e.identified s = true) :=
  linked_iff check_2e91f1077eee_1 e
set_option maxRecDepth 4096 in
example : tests check_2e91f1077eee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
