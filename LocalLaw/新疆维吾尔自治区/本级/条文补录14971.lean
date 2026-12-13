import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第一条（节选）　为加强对农业机械及其驾驶、操作人员的安全监督管理，预防和减少农业机械事故，保障人民生命财产安全，促进农业机械化事业和农村经济发展，根据有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b1ab13f06661_1 : Rule :=
  ⟨["加强对农业机械及其驾驶、操作人员的安全监督管理，预防和减少农业机械事故，保障人民生命财产安全，促进农业机械化事业和农村经济发展"], some "根据有关法律、法规", some "结合自治区实际"⟩
theorem rule_b1ab13f06661_1 (e : Review) :
    linked check_b1ab13f06661_1 e = true ↔ e.sameVersion = true ∧ check_b1ab13f06661_1.goals ≠ [] ∧
      (∀ g ∈ check_b1ab13f06661_1.goals, e.supported g = true) ∧
      (∀ s, check_b1ab13f06661_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b1ab13f06661_1.background = some s → e.identified s = true) :=
  linked_iff check_b1ab13f06661_1 e
set_option maxRecDepth 4096 in
example : tests check_b1ab13f06661_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f852ae56985f_1 : Rule :=
  ⟨["加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展"], some "根据《中华人民共和国安全生产法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_f852ae56985f_1 (e : Review) :
    linked check_f852ae56985f_1 e = true ↔ e.sameVersion = true ∧ check_f852ae56985f_1.goals ≠ [] ∧
      (∀ g ∈ check_f852ae56985f_1.goals, e.supported g = true) ∧
      (∀ s, check_f852ae56985f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f852ae56985f_1.background = some s → e.identified s = true) :=
  linked_iff check_f852ae56985f_1 e
set_option maxRecDepth 4096 in
example : tests check_f852ae56985f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第一条（节选）　为预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙等灾害，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》和有关法律、法规，结合自治区实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_8e3612cdba1d_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙等灾害，促进生态文明建设，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_8e3612cdba1d_1 (e : Review) :
    linked check_8e3612cdba1d_1 e = true ↔ e.sameVersion = true ∧ check_8e3612cdba1d_1.goals ≠ [] ∧
      (∀ g ∈ check_8e3612cdba1d_1.goals, e.supported g = true) ∧
      (∀ s, check_8e3612cdba1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e3612cdba1d_1.background = some s → e.identified s = true) :=
  linked_iff check_8e3612cdba1d_1 e
set_option maxRecDepth 4096 in
example : tests check_8e3612cdba1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，全面促进家庭家教家风建设，增进家庭幸福与社会和谐，铸牢中华民族共同体意识，推进中华民族共同体建设，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》等法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fc88c3d63b66_1 : Rule :=
  ⟨["发扬中华民族重视家庭教育的优良传统，全面促进家庭家教家风建设，增进家庭幸福与社会和谐，铸牢中华民族共同体意识，推进中华民族共同体建设，培养德智体美劳全面发展的社会主义建设者和接班人"], some "根据《中华人民共和国家庭教育促进法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_fc88c3d63b66_1 (e : Review) :
    linked check_fc88c3d63b66_1 e = true ↔ e.sameVersion = true ∧ check_fc88c3d63b66_1.goals ≠ [] ∧
      (∀ g ∈ check_fc88c3d63b66_1.goals, e.supported g = true) ∧
      (∀ s, check_fc88c3d63b66_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc88c3d63b66_1.background = some s → e.identified s = true) :=
  linked_iff check_fc88c3d63b66_1 e
set_option maxRecDepth 4096 in
example : tests check_fc88c3d63b66_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第一条（节选）　为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_be94c747ad50_1 : Rule :=
  ⟨["加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_be94c747ad50_1 (e : Review) :
    linked check_be94c747ad50_1 e = true ↔ e.sameVersion = true ∧ check_be94c747ad50_1.goals ≠ [] ∧
      (∀ g ∈ check_be94c747ad50_1.goals, e.supported g = true) ∧
      (∀ s, check_be94c747ad50_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_be94c747ad50_1.background = some s → e.identified s = true) :=
  linked_iff check_be94c747ad50_1 e
set_option maxRecDepth 4096 in
example : tests check_be94c747ad50_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全和社会稳定，根据《中华人民共和国消防法》和有关法律法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a2e0db76f97d_1 : Rule :=
  ⟨["预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全和社会稳定"], some "根据《中华人民共和国消防法》和有关法律法规", some "结合自治区实际"⟩
theorem rule_a2e0db76f97d_1 (e : Review) :
    linked check_a2e0db76f97d_1 e = true ↔ e.sameVersion = true ∧ check_a2e0db76f97d_1.goals ≠ [] ∧
      (∀ g ∈ check_a2e0db76f97d_1.goals, e.supported g = true) ∧
      (∀ s, check_a2e0db76f97d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a2e0db76f97d_1.background = some s → e.identified s = true) :=
  linked_iff check_a2e0db76f97d_1 e
set_option maxRecDepth 4096 in
example : tests check_a2e0db76f97d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障公众身体健康、生命安全，根据《中华人民共和国畜牧法》、国务院《生猪屠宰管理条例》等有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fa1568400a61_1 : Rule :=
  ⟨["加强畜禽屠宰管理，保证畜禽产品质量安全，保障公众身体健康、生命安全"], some "根据《中华人民共和国畜牧法》、国务院《生猪屠宰管理条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_fa1568400a61_1 (e : Review) :
    linked check_fa1568400a61_1 e = true ↔ e.sameVersion = true ∧ check_fa1568400a61_1.goals ≠ [] ∧
      (∀ g ∈ check_fa1568400a61_1.goals, e.supported g = true) ∧
      (∀ s, check_fa1568400a61_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fa1568400a61_1.background = some s → e.identified s = true) :=
  linked_iff check_fa1568400a61_1 e
set_option maxRecDepth 4096 in
example : tests check_fa1568400a61_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，发挥警务辅助人员在协助公安机关维护社会治安、打击违法犯罪、开展行政管理和服务人民群众等方面的作用，保护警务辅助人员的合法权益，根据有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9287342dd5f6_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，发挥警务辅助人员在协助公安机关维护社会治安、打击违法犯罪、开展行政管理和服务人民群众等方面的作用，保护警务辅助人员的合法权益"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_9287342dd5f6_1 (e : Review) :
    linked check_9287342dd5f6_1 e = true ↔ e.sameVersion = true ∧ check_9287342dd5f6_1.goals ≠ [] ∧
      (∀ g ∈ check_9287342dd5f6_1.goals, e.supported g = true) ∧
      (∀ s, check_9287342dd5f6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9287342dd5f6_1.background = some s → e.identified s = true) :=
  linked_iff check_9287342dd5f6_1 e
set_option maxRecDepth 4096 in
example : tests check_9287342dd5f6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第一条（节选）　为了全面推进平安铁路建设，保障铁路安全和畅通，预防安全事故发生，保护人身安全和财产安全，根据《中华人民共和国铁路法》、国务院《铁路安全管理条例》等有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4dbc59060259_1 : Rule :=
  ⟨["全面推进平安铁路建设，保障铁路安全和畅通，预防安全事故发生，保护人身安全和财产安全"], some "根据《中华人民共和国铁路法》、国务院《铁路安全管理条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_4dbc59060259_1 (e : Review) :
    linked check_4dbc59060259_1 e = true ↔ e.sameVersion = true ∧ check_4dbc59060259_1.goals ≠ [] ∧
      (∀ g ∈ check_4dbc59060259_1.goals, e.supported g = true) ∧
      (∀ s, check_4dbc59060259_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4dbc59060259_1.background = some s → e.identified s = true) :=
  linked_iff check_4dbc59060259_1 e
set_option maxRecDepth 4096 in
example : tests check_4dbc59060259_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第一条（节选）　为了规范自治区互联网、手机等信息网络传播秩序，防范和惩治虚假信息扰乱社会秩序的违法犯罪行为，保护公民、法人和其他组织的合法权益，根据有关法律法规的规定，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9f36dea8153e_1 : Rule :=
  ⟨["规范自治区互联网、手机等信息网络传播秩序，防范和惩治虚假信息扰乱社会秩序的违法犯罪行为，保护公民、法人和其他组织的合法权益"], some "根据有关法律法规的规定", some "结合自治区实际"⟩
theorem rule_9f36dea8153e_1 (e : Review) :
    linked check_9f36dea8153e_1 e = true ↔ e.sameVersion = true ∧ check_9f36dea8153e_1.goals ≠ [] ∧
      (∀ g ∈ check_9f36dea8153e_1.goals, e.supported g = true) ∧
      (∀ s, check_9f36dea8153e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9f36dea8153e_1.background = some s → e.identified s = true) :=
  linked_iff check_9f36dea8153e_1 e
set_option maxRecDepth 4096 in
example : tests check_9f36dea8153e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a6e41f8169c0
原文节选
第一条（节选）　为了预防中小学生（含中等职业学校、技工学校学生）溺水事故发生，保障中小学生生命安全，结合自治区实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_298db472d5aa_1 : Rule :=
  ⟨["预防中小学生（含中等职业学校、技工学校学生）溺水事故发生，保障中小学生生命安全"], none, some "结合自治区实际"⟩
theorem rule_298db472d5aa_1 (e : Review) :
    linked check_298db472d5aa_1 e = true ↔ e.sameVersion = true ∧ check_298db472d5aa_1.goals ≠ [] ∧
      (∀ g ∈ check_298db472d5aa_1.goals, e.supported g = true) ∧
      (∀ s, check_298db472d5aa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_298db472d5aa_1.background = some s → e.identified s = true) :=
  linked_iff check_298db472d5aa_1 e
set_option maxRecDepth 4096 in
example : tests check_298db472d5aa_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第一条（节选）　为了有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_6ebf0ceac28a_1 : Rule :=
  ⟨["有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_6ebf0ceac28a_1 (e : Review) :
    linked check_6ebf0ceac28a_1 e = true ↔ e.sameVersion = true ∧ check_6ebf0ceac28a_1.goals ≠ [] ∧
      (∀ g ∈ check_6ebf0ceac28a_1.goals, e.supported g = true) ∧
      (∀ s, check_6ebf0ceac28a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6ebf0ceac28a_1.background = some s → e.identified s = true) :=
  linked_iff check_6ebf0ceac28a_1 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
