import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第一条（节选）　为了加强燃放烟花爆竹安全管理，保障公共安全和人身、财产安全，减少环境污染，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6ec4b6f58f1c_1 : Rule :=
  ⟨["加强燃放烟花爆竹安全管理，保障公共安全和人身、财产安全，减少环境污染"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_6ec4b6f58f1c_1 (e : Review) :
    linked check_6ec4b6f58f1c_1 e = true ↔ e.sameVersion = true ∧ check_6ec4b6f58f1c_1.goals ≠ [] ∧
      (∀ g ∈ check_6ec4b6f58f1c_1.goals, e.supported g = true) ∧
      (∀ s, check_6ec4b6f58f1c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6ec4b6f58f1c_1.background = some s → e.identified s = true) :=
  linked_iff check_6ec4b6f58f1c_1 e
set_option maxRecDepth 4096 in
example : tests check_6ec4b6f58f1c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b285b05dbf89_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_b285b05dbf89_1 (e : Review) :
    linked check_b285b05dbf89_1 e = true ↔ e.sameVersion = true ∧ check_b285b05dbf89_1.goals ≠ [] ∧
      (∀ g ∈ check_b285b05dbf89_1.goals, e.supported g = true) ∧
      (∀ s, check_b285b05dbf89_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b285b05dbf89_1.background = some s → e.identified s = true) :=
  linked_iff check_b285b05dbf89_1 e
set_option maxRecDepth 4096 in
example : tests check_b285b05dbf89_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
