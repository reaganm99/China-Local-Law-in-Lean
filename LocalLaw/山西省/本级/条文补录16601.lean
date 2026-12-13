import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第一条（节选）　为了预防和处置家庭暴力,保护家庭成员的合法权益,维护平等、和睦、文明的家庭关系,促进家庭和谐、社会稳定,根据《中华人民共和国反家庭暴力法》等有关法律、行政法规，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_81c2dab4fc19_1 : Rule :=
  ⟨["预防和处置家庭暴力,保护家庭成员的合法权益,维护平等、和睦、文明的家庭关系,促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_81c2dab4fc19_1 (e : Review) :
    linked check_81c2dab4fc19_1 e = true ↔ e.sameVersion = true ∧ check_81c2dab4fc19_1.goals ≠ [] ∧
      (∀ g ∈ check_81c2dab4fc19_1.goals, e.supported g = true) ∧
      (∀ s, check_81c2dab4fc19_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81c2dab4fc19_1.background = some s → e.identified s = true) :=
  linked_iff check_81c2dab4fc19_1 e
set_option maxRecDepth 4096 in
example : tests check_81c2dab4fc19_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第一条（节选）　为了规范建设工程抗震设防行为，提高建设工程抗御地震灾害能力，减轻地震灾害损失，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_638e27c35494_1 : Rule :=
  ⟨["规范建设工程抗震设防行为，提高建设工程抗御地震灾害能力，减轻地震灾害损失，保护人民生命和财产安全"], some "根据《中华人民共和国防震减灾法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_638e27c35494_1 (e : Review) :
    linked check_638e27c35494_1 e = true ↔ e.sameVersion = true ∧ check_638e27c35494_1.goals ≠ [] ∧
      (∀ g ∈ check_638e27c35494_1.goals, e.supported g = true) ∧
      (∀ s, check_638e27c35494_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_638e27c35494_1.background = some s → e.identified s = true) :=
  linked_iff check_638e27c35494_1 e
set_option maxRecDepth 4096 in
example : tests check_638e27c35494_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第一条（节选）　为了规范和加强征兵工作，保障征兵工作顺利进行，根据《中华人民共和国兵役法》、《征兵工作条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a825328a09d5_1 : Rule :=
  ⟨["规范和加强征兵工作，保障征兵工作顺利进行"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_a825328a09d5_1 (e : Review) :
    linked check_a825328a09d5_1 e = true ↔ e.sameVersion = true ∧ check_a825328a09d5_1.goals ≠ [] ∧
      (∀ g ∈ check_a825328a09d5_1.goals, e.supported g = true) ∧
      (∀ s, check_a825328a09d5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a825328a09d5_1.background = some s → e.identified s = true) :=
  linked_iff check_a825328a09d5_1 e
set_option maxRecDepth 4096 in
example : tests check_a825328a09d5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第一条（节选）　为了加强河道管理，保障防洪、供水安全，保护河道生态环境，发挥河道综合效益，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5fd285067b00_1 : Rule :=
  ⟨["加强河道管理，保障防洪、供水安全，保护河道生态环境，发挥河道综合效益"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_5fd285067b00_1 (e : Review) :
    linked check_5fd285067b00_1 e = true ↔ e.sameVersion = true ∧ check_5fd285067b00_1.goals ≠ [] ∧
      (∀ g ∈ check_5fd285067b00_1.goals, e.supported g = true) ∧
      (∀ s, check_5fd285067b00_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5fd285067b00_1.background = some s → e.identified s = true) :=
  linked_iff check_5fd285067b00_1 e
set_option maxRecDepth 4096 in
example : tests check_5fd285067b00_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，根据《中华人民共和国湿地保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fc7b5e9e58a3_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设"], some "根据《中华人民共和国湿地保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_fc7b5e9e58a3_1 (e : Review) :
    linked check_fc7b5e9e58a3_1 e = true ↔ e.sameVersion = true ∧ check_fc7b5e9e58a3_1.goals ≠ [] ∧
      (∀ g ∈ check_fc7b5e9e58a3_1.goals, e.supported g = true) ∧
      (∀ s, check_fc7b5e9e58a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc7b5e9e58a3_1.background = some s → e.identified s = true) :=
  linked_iff check_fc7b5e9e58a3_1 e
set_option maxRecDepth 4096 in
example : tests check_fc7b5e9e58a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
