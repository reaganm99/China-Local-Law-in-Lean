import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第一条（节选）　为了加强医疗废物管理，防止疾病传播，保障人体健康，保护生态环境，根据有关法律、行政法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d9b4fb1db304_1 : Rule :=
  ⟨["加强医疗废物管理，防止疾病传播，保障人体健康，保护生态环境"], some "根据有关法律、行政法规", some "结合本市实际"⟩
theorem rule_d9b4fb1db304_1 (e : Review) :
    linked check_d9b4fb1db304_1 e = true ↔ e.sameVersion = true ∧ check_d9b4fb1db304_1.goals ≠ [] ∧
      (∀ g ∈ check_d9b4fb1db304_1.goals, e.supported g = true) ∧
      (∀ s, check_d9b4fb1db304_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d9b4fb1db304_1.background = some s → e.identified s = true) :=
  linked_iff check_d9b4fb1db304_1 e
set_option maxRecDepth 4096 in
example : tests check_d9b4fb1db304_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第一条（节选）　为了加强国家湿地公园的保护，维护湿地生态功能和生物多样性，促进湿地资源可持续发展，根据《中华人民共和国湿地保护法》等法律法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fab9b548bbe1_1 : Rule :=
  ⟨["加强国家湿地公园的保护，维护湿地生态功能和生物多样性，促进湿地资源可持续发展"], some "根据《中华人民共和国湿地保护法》等法律法规", some "结合本市实际"⟩
theorem rule_fab9b548bbe1_1 (e : Review) :
    linked check_fab9b548bbe1_1 e = true ↔ e.sameVersion = true ∧ check_fab9b548bbe1_1.goals ≠ [] ∧
      (∀ g ∈ check_fab9b548bbe1_1.goals, e.supported g = true) ∧
      (∀ s, check_fab9b548bbe1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fab9b548bbe1_1.background = some s → e.identified s = true) :=
  linked_iff check_fab9b548bbe1_1 e
set_option maxRecDepth 4096 in
example : tests check_fab9b548bbe1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第一条（节选）　为保障公共安全和公民人身、财产安全，减少环境污染，依据国务院《烟花爆竹安全管理条例》等有关法律、法规的规定，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_e9fe932e6b89_1 : Rule :=
  ⟨["保障公共安全和公民人身、财产安全，减少环境污染"], some "依据国务院《烟花爆竹安全管理条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_e9fe932e6b89_1 (e : Review) :
    linked check_e9fe932e6b89_1 e = true ↔ e.sameVersion = true ∧ check_e9fe932e6b89_1.goals ≠ [] ∧
      (∀ g ∈ check_e9fe932e6b89_1.goals, e.supported g = true) ∧
      (∀ s, check_e9fe932e6b89_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e9fe932e6b89_1.background = some s → e.identified s = true) :=
  linked_iff check_e9fe932e6b89_1 e
set_option maxRecDepth 4096 in
example : tests check_e9fe932e6b89_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
