import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第一条（节选）　为了规范交通运输综合行政执法行为，监督和保障交通运输主管部门及其综合行政执法机构和执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展，根据《中华人民共和国行政处罚法》等法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8c9d85b768dd_1 : Rule :=
  ⟨["规范交通运输综合行政执法行为，监督和保障交通运输主管部门及其综合行政执法机构和执法人员依法履行职责，保护公民、法人和其他组织的合法权益，促进交通运输事业高质量发展"], some "根据《中华人民共和国行政处罚法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_8c9d85b768dd_1 (e : Review) :
    linked check_8c9d85b768dd_1 e = true ↔ e.sameVersion = true ∧ check_8c9d85b768dd_1.goals ≠ [] ∧
      (∀ g ∈ check_8c9d85b768dd_1.goals, e.supported g = true) ∧
      (∀ s, check_8c9d85b768dd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c9d85b768dd_1.background = some s → e.identified s = true) :=
  linked_iff check_8c9d85b768dd_1 e
set_option maxRecDepth 4096 in
example : tests check_8c9d85b768dd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第一条（节选）　为了促进人才合理流动，规范人才市场活动,根据国家有关法律、法规的规定，结合自治区实际,制定本条例。
首条整组目的和明示背景核对
-/
def check_16809ba9a83b_1 : Rule :=
  ⟨["促进人才合理流动，规范人才市场活动"], some "根据国家有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_16809ba9a83b_1 (e : Review) :
    linked check_16809ba9a83b_1 e = true ↔ e.sameVersion = true ∧ check_16809ba9a83b_1.goals ≠ [] ∧
      (∀ g ∈ check_16809ba9a83b_1.goals, e.supported g = true) ∧
      (∀ s, check_16809ba9a83b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16809ba9a83b_1.background = some s → e.identified s = true) :=
  linked_iff check_16809ba9a83b_1 e
set_option maxRecDepth 4096 in
example : tests check_16809ba9a83b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，维护公安机关警务辅助人员合法权益，发挥其警务辅助作用，根据有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d35b3c504bec_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，维护公安机关警务辅助人员合法权益，发挥其警务辅助作用"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_d35b3c504bec_1 (e : Review) :
    linked check_d35b3c504bec_1 e = true ↔ e.sameVersion = true ∧ check_d35b3c504bec_1.goals ≠ [] ∧
      (∀ g ∈ check_d35b3c504bec_1.goals, e.supported g = true) ∧
      (∀ s, check_d35b3c504bec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d35b3c504bec_1.background = some s → e.identified s = true) :=
  linked_iff check_d35b3c504bec_1 e
set_option maxRecDepth 4096 in
example : tests check_d35b3c504bec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第一条（节选）　为了加强对农业机械以及驾驶操作人员的安全监督管理，预防和减少农业机械事故，保障人民生命财产安全，根据国务院《农业机械安全监督管理条例》和有关法律、法规的规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d56eaefacec4_1 : Rule :=
  ⟨["加强对农业机械以及驾驶操作人员的安全监督管理，预防和减少农业机械事故，保障人民生命财产安全"], some "根据国务院《农业机械安全监督管理条例》和有关法律、法规的规定", some "结合自治区实际"⟩
theorem rule_d56eaefacec4_1 (e : Review) :
    linked check_d56eaefacec4_1 e = true ↔ e.sameVersion = true ∧ check_d56eaefacec4_1.goals ≠ [] ∧
      (∀ g ∈ check_d56eaefacec4_1.goals, e.supported g = true) ∧
      (∀ s, check_d56eaefacec4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d56eaefacec4_1.background = some s → e.identified s = true) :=
  linked_iff check_d56eaefacec4_1 e
set_option maxRecDepth 4096 in
example : tests check_d56eaefacec4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区刑事被害人困难救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf07d19d1
原文节选
第一条（节选）　为了帮助刑事被害人及其近亲属解决特殊生活困难，维护社会稳定，促进社会和谐，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9a9de5683408_1 : Rule :=
  ⟨["帮助刑事被害人及其近亲属解决特殊生活困难，维护社会稳定，促进社会和谐"], none, some "结合自治区实际"⟩
theorem rule_9a9de5683408_1 (e : Review) :
    linked check_9a9de5683408_1 e = true ↔ e.sameVersion = true ∧ check_9a9de5683408_1.goals ≠ [] ∧
      (∀ g ∈ check_9a9de5683408_1.goals, e.supported g = true) ∧
      (∀ s, check_9a9de5683408_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a9de5683408_1.background = some s → e.identified s = true) :=
  linked_iff check_9a9de5683408_1 e
set_option maxRecDepth 4096 in
example : tests check_9a9de5683408_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第一条（节选）　为了促进创业和就业，以创业带动就业，促进经济发展和社会和谐稳定，根据《中华人民共和国就业促进法》和相关法律、行政法规规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5f8ced0e476d_1 : Rule :=
  ⟨["促进创业和就业，以创业带动就业，促进经济发展和社会和谐稳定"], some "根据《中华人民共和国就业促进法》和相关法律、行政法规规定", some "结合自治区实际"⟩
theorem rule_5f8ced0e476d_1 (e : Review) :
    linked check_5f8ced0e476d_1 e = true ↔ e.sameVersion = true ∧ check_5f8ced0e476d_1.goals ≠ [] ∧
      (∀ g ∈ check_5f8ced0e476d_1.goals, e.supported g = true) ∧
      (∀ s, check_5f8ced0e476d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f8ced0e476d_1.background = some s → e.identified s = true) :=
  linked_iff check_5f8ced0e476d_1 e
set_option maxRecDepth 4096 in
example : tests check_5f8ced0e476d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命、财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8f7023be3ad0_1 : Rule :=
  ⟨["加强安全生产工作，防止和减少生产安全事故，保障人民群众生命、财产安全，促进经济社会持续健康发展"], some "根据《中华人民共和国安全生产法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_8f7023be3ad0_1 (e : Review) :
    linked check_8f7023be3ad0_1 e = true ↔ e.sameVersion = true ∧ check_8f7023be3ad0_1.goals ≠ [] ∧
      (∀ g ∈ check_8f7023be3ad0_1.goals, e.supported g = true) ∧
      (∀ s, check_8f7023be3ad0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8f7023be3ad0_1.background = some s → e.identified s = true) :=
  linked_iff check_8f7023be3ad0_1 e
set_option maxRecDepth 4096 in
example : tests check_8f7023be3ad0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第一条（节选）　为了预防和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》（以下简称《消防法》），制定本办法。
首条整组目的和明示背景核对
-/
def check_c603a37ff111_1 : Rule :=
  ⟨["预防和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全"], some "根据《中华人民共和国消防法》（以下简称《消防法》）", none⟩
theorem rule_c603a37ff111_1 (e : Review) :
    linked check_c603a37ff111_1 e = true ↔ e.sameVersion = true ∧ check_c603a37ff111_1.goals ≠ [] ∧
      (∀ g ∈ check_c603a37ff111_1.goals, e.supported g = true) ∧
      (∀ s, check_c603a37ff111_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c603a37ff111_1.background = some s → e.identified s = true) :=
  linked_iff check_c603a37ff111_1 e
set_option maxRecDepth 4096 in
example : tests check_c603a37ff111_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第一条（节选）　为了发展自治区气象事业，规范气象工作，准确、及时地制作发布气象预报，开展气候预测，防御和减轻气象灾害，合理开发利用和保护气候资源，根据《中华人民共和国气象法》和有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4f0ce48c8e81_1 : Rule :=
  ⟨["发展自治区气象事业，规范气象工作，准确、及时地制作发布气象预报，开展气候预测，防御和减轻气象灾害，合理开发利用和保护气候资源"], some "根据《中华人民共和国气象法》和有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_4f0ce48c8e81_1 (e : Review) :
    linked check_4f0ce48c8e81_1 e = true ↔ e.sameVersion = true ∧ check_4f0ce48c8e81_1.goals ≠ [] ∧
      (∀ g ∈ check_4f0ce48c8e81_1.goals, e.supported g = true) ∧
      (∀ s, check_4f0ce48c8e81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4f0ce48c8e81_1.background = some s → e.identified s = true) :=
  linked_iff check_4f0ce48c8e81_1 e
set_option maxRecDepth 4096 in
example : tests check_4f0ce48c8e81_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第一条（节选）　为了防御和减轻气象灾害，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》和有关法律、行政法规的规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3041c040a94d_1 : Rule :=
  ⟨["防御和减轻气象灾害，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》和有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_3041c040a94d_1 (e : Review) :
    linked check_3041c040a94d_1 e = true ↔ e.sameVersion = true ∧ check_3041c040a94d_1.goals ≠ [] ∧
      (∀ g ∈ check_3041c040a94d_1.goals, e.supported g = true) ∧
      (∀ s, check_3041c040a94d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3041c040a94d_1.background = some s → e.identified s = true) :=
  linked_iff check_3041c040a94d_1 e
set_option maxRecDepth 4096 in
example : tests check_3041c040a94d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防范燃气安全事故发生，保障公民生命、财产安全和公共安全，维护燃气经营企业和燃气用户的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_31dd8a21a374_1 : Rule :=
  ⟨["加强燃气管理，保障燃气供应，防范燃气安全事故发生，保障公民生命、财产安全和公共安全，维护燃气经营企业和燃气用户的合法权益，促进燃气事业高质量发展"], some "根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_31dd8a21a374_1 (e : Review) :
    linked check_31dd8a21a374_1 e = true ↔ e.sameVersion = true ∧ check_31dd8a21a374_1.goals ≠ [] ∧
      (∀ g ∈ check_31dd8a21a374_1.goals, e.supported g = true) ∧
      (∀ s, check_31dd8a21a374_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_31dd8a21a374_1.background = some s → e.identified s = true) :=
  linked_iff check_31dd8a21a374_1 e
set_option maxRecDepth 4096 in
example : tests check_31dd8a21a374_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少交通、火灾等安全事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》等法律、行政法规的规定，结合自治区实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_780393bb079a_1 : Rule :=
  ⟨["加强电动自行车管理，维护道路交通秩序，预防和减少交通、火灾等安全事故，保护公民人身和财产安全"], some "根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》等法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_780393bb079a_1 (e : Review) :
    linked check_780393bb079a_1 e = true ↔ e.sameVersion = true ∧ check_780393bb079a_1.goals ≠ [] ∧
      (∀ g ∈ check_780393bb079a_1.goals, e.supported g = true) ∧
      (∀ s, check_780393bb079a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_780393bb079a_1.background = some s → e.identified s = true) :=
  linked_iff check_780393bb079a_1 e
set_option maxRecDepth 4096 in
example : tests check_780393bb079a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障人民身体健康，根据有关法律、行政法规的规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1c587638c036_1 : Rule :=
  ⟨["加强畜禽屠宰管理，保证畜禽产品质量安全，保障人民身体健康"], some "根据有关法律、行政法规的规定", some "结合自治区实际"⟩
theorem rule_1c587638c036_1 (e : Review) :
    linked check_1c587638c036_1 e = true ↔ e.sameVersion = true ∧ check_1c587638c036_1.goals ≠ [] ∧
      (∀ g ∈ check_1c587638c036_1.goals, e.supported g = true) ∧
      (∀ s, check_1c587638c036_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1c587638c036_1.background = some s → e.identified s = true) :=
  linked_iff check_1c587638c036_1 e
set_option maxRecDepth 4096 in
example : tests check_1c587638c036_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第一条（节选）　为了鼓励支持和规范眼角膜捐献工作，保障人体健康，维护公民的合法权益，根据有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e5bb3bfddc0f_1 : Rule :=
  ⟨["鼓励支持和规范眼角膜捐献工作，保障人体健康，维护公民的合法权益"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_e5bb3bfddc0f_1 (e : Review) :
    linked check_e5bb3bfddc0f_1 e = true ↔ e.sameVersion = true ∧ check_e5bb3bfddc0f_1.goals ≠ [] ∧
      (∀ g ∈ check_e5bb3bfddc0f_1.goals, e.supported g = true) ∧
      (∀ s, check_e5bb3bfddc0f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e5bb3bfddc0f_1.background = some s → e.identified s = true) :=
  linked_iff check_e5bb3bfddc0f_1 e
set_option maxRecDepth 4096 in
example : tests check_e5bb3bfddc0f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第一条（节选）　为了加强社会治安综合治理，维护社会治安秩序，根据《中华人民共和国宪法》、全国人大常委会《关于加强社会治安综合治理的决定》和国家有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1563c21dc89d_1 : Rule :=
  ⟨["加强社会治安综合治理，维护社会治安秩序"], some "根据《中华人民共和国宪法》、全国人大常委会《关于加强社会治安综合治理的决定》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_1563c21dc89d_1 (e : Review) :
    linked check_1563c21dc89d_1 e = true ↔ e.sameVersion = true ∧ check_1563c21dc89d_1.goals ≠ [] ∧
      (∀ g ∈ check_1563c21dc89d_1.goals, e.supported g = true) ∧
      (∀ s, check_1563c21dc89d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1563c21dc89d_1.background = some s → e.identified s = true) :=
  linked_iff check_1563c21dc89d_1 e
set_option maxRecDepth 4096 in
example : tests check_1563c21dc89d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第一条（节选）　为了预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动，保护人民生命财产安全，维护公共安全、环境安全和社会秩序，根据《中华人民共和国突发事件应对法》，制定本条例。
首条整组目的和明示背景核对
-/
def check_92ca26063da8_1 : Rule :=
  ⟨["预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动，保护人民生命财产安全，维护公共安全、环境安全和社会秩序"], some "根据《中华人民共和国突发事件应对法》", none⟩
theorem rule_92ca26063da8_1 (e : Review) :
    linked check_92ca26063da8_1 e = true ↔ e.sameVersion = true ∧ check_92ca26063da8_1.goals ≠ [] ∧
      (∀ g ∈ check_92ca26063da8_1.goals, e.supported g = true) ∧
      (∀ s, check_92ca26063da8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_92ca26063da8_1.background = some s → e.identified s = true) :=
  linked_iff check_92ca26063da8_1 e
set_option maxRecDepth 4096 in
example : tests check_92ca26063da8_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第一条（节选）　为了加强对行政执法活动的监督，建立和完善行政系统内部的层级监督制度，切实保障公民、法人和其他组织的合法权益，防止和纠正违法或者不当的行政行为，坚持依法行政，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国行政处罚法》等法律的有关规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_59a581020a34_1 : Rule :=
  ⟨["加强对行政执法活动的监督，建立和完善行政系统内部的层级监督制度，切实保障公民、法人和其他组织的合法权益，防止和纠正违法或者不当的行政行为，坚持依法行政"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国行政处罚法》等法律的有关规定", some "结合自治区实际"⟩
theorem rule_59a581020a34_1 (e : Review) :
    linked check_59a581020a34_1 e = true ↔ e.sameVersion = true ∧ check_59a581020a34_1.goals ≠ [] ∧
      (∀ g ∈ check_59a581020a34_1.goals, e.supported g = true) ∧
      (∀ s, check_59a581020a34_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_59a581020a34_1.background = some s → e.identified s = true) :=
  linked_iff check_59a581020a34_1 e
set_option maxRecDepth 4096 in
example : tests check_59a581020a34_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第一条（节选）　为了保障道路交通安全，预防和减少道路交通事故，提高通行效率，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_50e39f718b2e_1 : Rule :=
  ⟨["保障道路交通安全，预防和减少道路交通事故，提高通行效率"], some "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》", some "结合自治区实际"⟩
theorem rule_50e39f718b2e_1 (e : Review) :
    linked check_50e39f718b2e_1 e = true ↔ e.sameVersion = true ∧ check_50e39f718b2e_1.goals ≠ [] ∧
      (∀ g ∈ check_50e39f718b2e_1.goals, e.supported g = true) ∧
      (∀ s, check_50e39f718b2e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_50e39f718b2e_1.background = some s → e.identified s = true) :=
  linked_iff check_50e39f718b2e_1 e
set_option maxRecDepth 4096 in
example : tests check_50e39f718b2e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
