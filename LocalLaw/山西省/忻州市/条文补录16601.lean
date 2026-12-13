import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第一条（节选）　为了加强亚高山草甸生态保护，维护生物多样性，促进生态文明建设，实现可持续发展，根据《中华人民共和国草原法》《山西省禁牧轮牧休牧条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a749ce24d6e2_1 : Rule :=
  ⟨["加强亚高山草甸生态保护，维护生物多样性，促进生态文明建设，实现可持续发展"], some "根据《中华人民共和国草原法》《山西省禁牧轮牧休牧条例》等法律、法规", some "结合本市实际"⟩
theorem rule_a749ce24d6e2_1 (e : Review) :
    linked check_a749ce24d6e2_1 e = true ↔ e.sameVersion = true ∧ check_a749ce24d6e2_1.goals ≠ [] ∧
      (∀ g ∈ check_a749ce24d6e2_1.goals, e.supported g = true) ∧
      (∀ s, check_a749ce24d6e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a749ce24d6e2_1.background = some s → e.identified s = true) :=
  linked_iff check_a749ce24d6e2_1 e
set_option maxRecDepth 4096 in
example : tests check_a749ce24d6e2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第一条（节选）　为了加强对静乐汾河川国家湿地公园的保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，根据有关法律法规的规定，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f2c6e0804ee0_1 : Rule :=
  ⟨["加强对静乐汾河川国家湿地公园的保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用"], some "根据有关法律法规的规定", none⟩
theorem rule_f2c6e0804ee0_1 (e : Review) :
    linked check_f2c6e0804ee0_1 e = true ↔ e.sameVersion = true ∧ check_f2c6e0804ee0_1.goals ≠ [] ∧
      (∀ g ∈ check_f2c6e0804ee0_1.goals, e.supported g = true) ∧
      (∀ s, check_f2c6e0804ee0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f2c6e0804ee0_1.background = some s → e.identified s = true) :=
  linked_iff check_f2c6e0804ee0_1 e
set_option maxRecDepth 4096 in
example : tests check_f2c6e0804ee0_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
