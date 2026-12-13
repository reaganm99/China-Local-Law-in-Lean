import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第一条（节选）　为了加强大数据安全管理，维护国家安全、社会公共利益，保护公民、法人和其他组织的合法权益，促进大数据发展应用，推动实施大数据战略，根据《中华人民共和国网络安全法》等有关法律法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ff4c707c008f_1 : Rule :=
  ⟨["加强大数据安全管理，维护国家安全、社会公共利益，保护公民、法人和其他组织的合法权益，促进大数据发展应用，推动实施大数据战略"], some "根据《中华人民共和国网络安全法》等有关法律法规的规定", some "结合本市实际"⟩
theorem rule_ff4c707c008f_1 (e : Review) :
    linked check_ff4c707c008f_1 e = true ↔ e.sameVersion = true ∧ check_ff4c707c008f_1.goals ≠ [] ∧
      (∀ g ∈ check_ff4c707c008f_1.goals, e.supported g = true) ∧
      (∀ s, check_ff4c707c008f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ff4c707c008f_1.background = some s → e.identified s = true) :=
  linked_iff check_ff4c707c008f_1 e
set_option maxRecDepth 4096 in
example : tests check_ff4c707c008f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第一条（节选）　为了加强建设工程抗震管理，提高建设工程抗震能力，保障人民群众生命和财产安全，根据《中华人民共和国建筑法》、《中华人民共和国防震减灾法》和有关法律、法规的规定，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_d8e6ea65a6e3_1 : Rule :=
  ⟨["加强建设工程抗震管理，提高建设工程抗震能力，保障人民群众生命和财产安全"], some "根据《中华人民共和国建筑法》、《中华人民共和国防震减灾法》和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_d8e6ea65a6e3_1 (e : Review) :
    linked check_d8e6ea65a6e3_1 e = true ↔ e.sameVersion = true ∧ check_d8e6ea65a6e3_1.goals ≠ [] ∧
      (∀ g ∈ check_d8e6ea65a6e3_1.goals, e.supported g = true) ∧
      (∀ s, check_d8e6ea65a6e3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d8e6ea65a6e3_1.background = some s → e.identified s = true) :=
  linked_iff check_d8e6ea65a6e3_1 e
set_option maxRecDepth 4096 in
example : tests check_d8e6ea65a6e3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第一条（节选）　为了规范捐献遗体和角膜工作，发展医学科学事业，促进社会主义精神文明建设，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_9ac3a00d9317_1 : Rule :=
  ⟨["规范捐献遗体和角膜工作，发展医学科学事业，促进社会主义精神文明建设"], none, some "结合本市实际"⟩
theorem rule_9ac3a00d9317_1 (e : Review) :
    linked check_9ac3a00d9317_1 e = true ↔ e.sameVersion = true ∧ check_9ac3a00d9317_1.goals ≠ [] ∧
      (∀ g ∈ check_9ac3a00d9317_1.goals, e.supported g = true) ∧
      (∀ s, check_9ac3a00d9317_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ac3a00d9317_1.background = some s → e.identified s = true) :=
  linked_iff check_9ac3a00d9317_1 e
set_option maxRecDepth 4096 in
example : tests check_9ac3a00d9317_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，保障公共安全和人身、财产安全，根据有关法律法规的规定，结合本市实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_a840bd639631_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，保障公共安全和人身、财产安全"], some "根据有关法律法规的规定", some "结合本市实际"⟩
theorem rule_a840bd639631_1 (e : Review) :
    linked check_a840bd639631_1 e = true ↔ e.sameVersion = true ∧ check_a840bd639631_1.goals ≠ [] ∧
      (∀ g ∈ check_a840bd639631_1.goals, e.supported g = true) ∧
      (∀ s, check_a840bd639631_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a840bd639631_1.background = some s → e.identified s = true) :=
  linked_iff check_a840bd639631_1 e
set_option maxRecDepth 4096 in
example : tests check_a840bd639631_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
