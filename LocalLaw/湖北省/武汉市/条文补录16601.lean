import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第一条（节选）　为了规范测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、城乡建设和社会发展服务，根据《中华人民共和国测绘法》、《湖北省测绘管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b34aa2023799_1 : Rule :=
  ⟨["规范测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、城乡建设和社会发展服务"], some "根据《中华人民共和国测绘法》、《湖北省测绘管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_b34aa2023799_1 (e : Review) :
    linked check_b34aa2023799_1 e = true ↔ e.sameVersion = true ∧ check_b34aa2023799_1.goals ≠ [] ∧
      (∀ g ∈ check_b34aa2023799_1.goals, e.supported g = true) ∧
      (∀ s, check_b34aa2023799_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b34aa2023799_1.background = some s → e.identified s = true) :=
  linked_iff check_b34aa2023799_1 e
set_option maxRecDepth 4096 in
example : tests check_b34aa2023799_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，保障公共安全和人身、财产安全，防止环境污染，根据国务院《烟花爆竹安全管理条例》和有关法律、法规的规定，结合本市实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_26b473cc0db1_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，保障公共安全和人身、财产安全，防止环境污染"], some "根据国务院《烟花爆竹安全管理条例》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_26b473cc0db1_1 (e : Review) :
    linked check_26b473cc0db1_1 e = true ↔ e.sameVersion = true ∧ check_26b473cc0db1_1.goals ≠ [] ∧
      (∀ g ∈ check_26b473cc0db1_1.goals, e.supported g = true) ∧
      (∀ s, check_26b473cc0db1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_26b473cc0db1_1.background = some s → e.identified s = true) :=
  linked_iff check_26b473cc0db1_1 e
set_option maxRecDepth 4096 in
example : tests check_26b473cc0db1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第一条（节选）　为了保障医疗临床用血需要和安全，保护献血者和用血者身体健康，推动无偿献血事业发展，促进健康武汉建设，弘扬社会主义核心价值观，根据《中华人民共和国献血法》《湖北省实施〈中华人民共和国献血法〉办法》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6e3473c9354e_1 : Rule :=
  ⟨["保障医疗临床用血需要和安全，保护献血者和用血者身体健康，推动无偿献血事业发展，促进健康武汉建设，弘扬社会主义核心价值观"], some "根据《中华人民共和国献血法》《湖北省实施〈中华人民共和国献血法〉办法》等法律、法规", some "结合本市实际"⟩
theorem rule_6e3473c9354e_1 (e : Review) :
    linked check_6e3473c9354e_1 e = true ↔ e.sameVersion = true ∧ check_6e3473c9354e_1.goals ≠ [] ∧
      (∀ g ∈ check_6e3473c9354e_1.goals, e.supported g = true) ∧
      (∀ s, check_6e3473c9354e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6e3473c9354e_1.background = some s → e.identified s = true) :=
  linked_iff check_6e3473c9354e_1 e
set_option maxRecDepth 4096 in
example : tests check_6e3473c9354e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第一条（节选）　为了加强对蔬菜农药残留的监督管理，确保蔬菜质量安全，根据《中华人民共和国农产品质量安全法》和有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_640f15fe7b1d_1 : Rule :=
  ⟨["加强对蔬菜农药残留的监督管理，确保蔬菜质量安全"], some "根据《中华人民共和国农产品质量安全法》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_640f15fe7b1d_1 (e : Review) :
    linked check_640f15fe7b1d_1 e = true ↔ e.sameVersion = true ∧ check_640f15fe7b1d_1.goals ≠ [] ∧
      (∀ g ∈ check_640f15fe7b1d_1.goals, e.supported g = true) ∧
      (∀ s, check_640f15fe7b1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_640f15fe7b1d_1.background = some s → e.identified s = true) :=
  linked_iff check_640f15fe7b1d_1 e
set_option maxRecDepth 4096 in
example : tests check_640f15fe7b1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第一条（节选）　为了规范遗体捐献工作，发展医学科学事业，促进社会主义精神文明建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_40e4c52f193b_1 : Rule :=
  ⟨["规范遗体捐献工作，发展医学科学事业，促进社会主义精神文明建设"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_40e4c52f193b_1 (e : Review) :
    linked check_40e4c52f193b_1 e = true ↔ e.sameVersion = true ∧ check_40e4c52f193b_1.goals ≠ [] ∧
      (∀ g ∈ check_40e4c52f193b_1.goals, e.supported g = true) ∧
      (∀ s, check_40e4c52f193b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_40e4c52f193b_1.background = some s → e.identified s = true) :=
  linked_iff check_40e4c52f193b_1 e
set_option maxRecDepth 4096 in
example : tests check_40e4c52f193b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第一条（节选）　为规范院前医疗急救行为，提高院前医疗急救服务水平和应急救援能力，及时有效地抢救急、危、重伤病员，保障公民的生命安全和身体健康，促进院前医疗急救事业发展，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_be3d90d59304_1 : Rule :=
  ⟨["规范院前医疗急救行为，提高院前医疗急救服务水平和应急救援能力，及时有效地抢救急、危、重伤病员，保障公民的生命安全和身体健康，促进院前医疗急救事业发展"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_be3d90d59304_1 (e : Review) :
    linked check_be3d90d59304_1 e = true ↔ e.sameVersion = true ∧ check_be3d90d59304_1.goals ≠ [] ∧
      (∀ g ∈ check_be3d90d59304_1.goals, e.supported g = true) ∧
      (∀ s, check_be3d90d59304_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_be3d90d59304_1.background = some s → e.identified s = true) :=
  linked_iff check_be3d90d59304_1 e
set_option maxRecDepth 4096 in
example : tests check_be3d90d59304_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
