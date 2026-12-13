import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第一条（节选）　为加强水工程的管理和保护，确保防洪安全和水工程正常运行，根据《中华人民共和国水法》、《中华人民共和国防洪法》等法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2a1923a44b40_1 : Rule :=
  ⟨["加强水工程的管理和保护，确保防洪安全和水工程正常运行"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》等法律法规", some "结合本市实际"⟩
theorem rule_2a1923a44b40_1 (e : Review) :
    linked check_2a1923a44b40_1 e = true ↔ e.sameVersion = true ∧ check_2a1923a44b40_1.goals ≠ [] ∧
      (∀ g ∈ check_2a1923a44b40_1.goals, e.supported g = true) ∧
      (∀ s, check_2a1923a44b40_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a1923a44b40_1.background = some s → e.identified s = true) :=
  linked_iff check_2a1923a44b40_1 e
set_option maxRecDepth 4096 in
example : tests check_2a1923a44b40_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，根据《中华人民共和国湿地保护法》、《福建省湿地保护条例》等有关法律法规，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_39f63e2f1184_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全"], some "根据《中华人民共和国湿地保护法》、《福建省湿地保护条例》等有关法律法规", some "结合本市实际"⟩
theorem rule_39f63e2f1184_1 (e : Review) :
    linked check_39f63e2f1184_1 e = true ↔ e.sameVersion = true ∧ check_39f63e2f1184_1.goals ≠ [] ∧
      (∀ g ∈ check_39f63e2f1184_1.goals, e.supported g = true) ∧
      (∀ s, check_39f63e2f1184_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_39f63e2f1184_1.background = some s → e.identified s = true) :=
  linked_iff check_39f63e2f1184_1 e
set_option maxRecDepth 4096 in
example : tests check_39f63e2f1184_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第一条（节选）　为了加强烟花爆竹销售和燃放管理，减少环境污染，保障公共安全和人身、财产安全，根据国务院《烟花爆竹安全管理条例》和有关法律、法规，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_4e10b88741b1_1 : Rule :=
  ⟨["加强烟花爆竹销售和燃放管理，减少环境污染，保障公共安全和人身、财产安全"], some "根据国务院《烟花爆竹安全管理条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_4e10b88741b1_1 (e : Review) :
    linked check_4e10b88741b1_1 e = true ↔ e.sameVersion = true ∧ check_4e10b88741b1_1.goals ≠ [] ∧
      (∀ g ∈ check_4e10b88741b1_1.goals, e.supported g = true) ∧
      (∀ s, check_4e10b88741b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4e10b88741b1_1.background = some s → e.identified s = true) :=
  linked_iff check_4e10b88741b1_1 e
set_option maxRecDepth 4096 in
example : tests check_4e10b88741b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
