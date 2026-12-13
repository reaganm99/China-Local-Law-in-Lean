import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第一条（节选）　为加强河道管理，兴利除害，充分发挥河道的综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《山西省河道管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_3d83fec97de0_1 : Rule :=
  ⟨["加强河道管理，兴利除害，充分发挥河道的综合效益"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《山西省河道管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_3d83fec97de0_1 (e : Review) :
    linked check_3d83fec97de0_1 e = true ↔ e.sameVersion = true ∧ check_3d83fec97de0_1.goals ≠ [] ∧
      (∀ g ∈ check_3d83fec97de0_1.goals, e.supported g = true) ∧
      (∀ s, check_3d83fec97de0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3d83fec97de0_1.background = some s → e.identified s = true) :=
  linked_iff check_3d83fec97de0_1 e
set_option maxRecDepth 4096 in
example : tests check_3d83fec97de0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，保障生态安全，根据《中华人民共和国湿地保护法》《山西省湿地保护条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_cf50ac249548_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，保障生态安全"], some "根据《中华人民共和国湿地保护法》《山西省湿地保护条例》等法律、法规", some "结合本市实际"⟩
theorem rule_cf50ac249548_1 (e : Review) :
    linked check_cf50ac249548_1 e = true ↔ e.sameVersion = true ∧ check_cf50ac249548_1.goals ≠ [] ∧
      (∀ g ∈ check_cf50ac249548_1.goals, e.supported g = true) ∧
      (∀ s, check_cf50ac249548_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf50ac249548_1.background = some s → e.identified s = true) :=
  linked_iff check_cf50ac249548_1 e
set_option maxRecDepth 4096 in
example : tests check_cf50ac249548_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护家庭和睦、社会和谐，根据有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2efcf87bd8c9_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护家庭和睦、社会和谐"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_2efcf87bd8c9_1 (e : Review) :
    linked check_2efcf87bd8c9_1 e = true ↔ e.sameVersion = true ∧ check_2efcf87bd8c9_1.goals ≠ [] ∧
      (∀ g ∈ check_2efcf87bd8c9_1.goals, e.supported g = true) ∧
      (∀ s, check_2efcf87bd8c9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2efcf87bd8c9_1.background = some s → e.identified s = true) :=
  linked_iff check_2efcf87bd8c9_1 e
set_option maxRecDepth 4096 in
example : tests check_2efcf87bd8c9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
