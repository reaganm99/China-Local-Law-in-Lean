import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第一条（节选）　为了规范和加强人工影响天气工作，科学开发利用空中云水资源，防御和减轻气象灾害，促进生态文明建设，保障经济社会健康发展，根据《中华人民共和国气象法》《人工影响天气管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_15bfaf706842_1 : Rule :=
  ⟨["规范和加强人工影响天气工作，科学开发利用空中云水资源，防御和减轻气象灾害，促进生态文明建设，保障经济社会健康发展"], some "根据《中华人民共和国气象法》《人工影响天气管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_15bfaf706842_1 (e : Review) :
    linked check_15bfaf706842_1 e = true ↔ e.sameVersion = true ∧ check_15bfaf706842_1.goals ≠ [] ∧
      (∀ g ∈ check_15bfaf706842_1.goals, e.supported g = true) ∧
      (∀ s, check_15bfaf706842_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_15bfaf706842_1.background = some s → e.identified s = true) :=
  linked_iff check_15bfaf706842_1 e
set_option maxRecDepth 4096 in
example : tests check_15bfaf706842_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障和监督公安机关警务辅助人员依法开展工作，维护公安机关警务辅助人员合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0ee12b4ac75d_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障和监督公安机关警务辅助人员依法开展工作，维护公安机关警务辅助人员合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_0ee12b4ac75d_1 (e : Review) :
    linked check_0ee12b4ac75d_1 e = true ↔ e.sameVersion = true ∧ check_0ee12b4ac75d_1.goals ≠ [] ∧
      (∀ g ∈ check_0ee12b4ac75d_1.goals, e.supported g = true) ∧
      (∀ s, check_0ee12b4ac75d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0ee12b4ac75d_1.background = some s → e.identified s = true) :=
  linked_iff check_0ee12b4ac75d_1 e
set_option maxRecDepth 4096 in
example : tests check_0ee12b4ac75d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省地方政府规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128908b9d4728
原文节选
第一条（节选）　为了规范省人民政府和设区的市人民政府制定的规章（以下简称地方政府规章）设定罚款处罚的行为，维护社会主义法制统一，根据《中华人民共和国立法法》和《中华人民共和国行政处罚法》的有关规定，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_a53c3bfb2ccf_1 : Rule :=
  ⟨["规范省人民政府和设区的市人民政府制定的规章（以下简称地方政府规章）设定罚款处罚的行为，维护社会主义法制统一"], some "根据《中华人民共和国立法法》和《中华人民共和国行政处罚法》的有关规定", some "结合本省实际"⟩
theorem rule_a53c3bfb2ccf_1 (e : Review) :
    linked check_a53c3bfb2ccf_1 e = true ↔ e.sameVersion = true ∧ check_a53c3bfb2ccf_1.goals ≠ [] ∧
      (∀ g ∈ check_a53c3bfb2ccf_1.goals, e.supported g = true) ∧
      (∀ s, check_a53c3bfb2ccf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a53c3bfb2ccf_1.background = some s → e.identified s = true) :=
  linked_iff check_a53c3bfb2ccf_1 e
set_option maxRecDepth 4096 in
example : tests check_a53c3bfb2ccf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_30cb59a90895_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_30cb59a90895_1 (e : Review) :
    linked check_30cb59a90895_1 e = true ↔ e.sameVersion = true ∧ check_30cb59a90895_1.goals ≠ [] ∧
      (∀ g ∈ check_30cb59a90895_1.goals, e.supported g = true) ∧
      (∀ s, check_30cb59a90895_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_30cb59a90895_1.background = some s → e.identified s = true) :=
  linked_iff check_30cb59a90895_1 e
set_option maxRecDepth 4096 in
example : tests check_30cb59a90895_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第一条（节选）　为了加强沿海船舶边防治安管理，维护沿海边防治安秩序，保障出海人员的合法权益，促进沿海地区经济社会发展，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a3551adf0959_1 : Rule :=
  ⟨["加强沿海船舶边防治安管理，维护沿海边防治安秩序，保障出海人员的合法权益，促进沿海地区经济社会发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_a3551adf0959_1 (e : Review) :
    linked check_a3551adf0959_1 e = true ↔ e.sameVersion = true ∧ check_a3551adf0959_1.goals ≠ [] ∧
      (∀ g ∈ check_a3551adf0959_1.goals, e.supported g = true) ∧
      (∀ s, check_a3551adf0959_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3551adf0959_1.background = some s → e.identified s = true) :=
  linked_iff check_a3551adf0959_1 e
set_option maxRecDepth 4096 in
example : tests check_a3551adf0959_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第一条（节选）　为了加强海上搜寻救助工作，及时、有效搜寻救助海上遇险人员，保障人命安全，根据《中华人民共和国突发事件应对法》《中华人民共和国海上交通安全法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b778c354ebb3_1 : Rule :=
  ⟨["加强海上搜寻救助工作，及时、有效搜寻救助海上遇险人员，保障人命安全"], some "根据《中华人民共和国突发事件应对法》《中华人民共和国海上交通安全法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_b778c354ebb3_1 (e : Review) :
    linked check_b778c354ebb3_1 e = true ↔ e.sameVersion = true ∧ check_b778c354ebb3_1.goals ≠ [] ∧
      (∀ g ∈ check_b778c354ebb3_1.goals, e.supported g = true) ∧
      (∀ s, check_b778c354ebb3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b778c354ebb3_1.background = some s → e.identified s = true) :=
  linked_iff check_b778c354ebb3_1 e
set_option maxRecDepth 4096 in
example : tests check_b778c354ebb3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第一条（节选）　为了规范涉案财物价格认定行为，有效惩治违法犯罪，维护公共利益，保护公民、法人和其他组织的合法权益，保障监察、司法、行政执法工作的客观公正和顺利进行，根据《中华人民共和国价格法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_34e1f9b0d3fe_1 : Rule :=
  ⟨["规范涉案财物价格认定行为，有效惩治违法犯罪，维护公共利益，保护公民、法人和其他组织的合法权益，保障监察、司法、行政执法工作的客观公正和顺利进行"], some "根据《中华人民共和国价格法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_34e1f9b0d3fe_1 (e : Review) :
    linked check_34e1f9b0d3fe_1 e = true ↔ e.sameVersion = true ∧ check_34e1f9b0d3fe_1.goals ≠ [] ∧
      (∀ g ∈ check_34e1f9b0d3fe_1.goals, e.supported g = true) ∧
      (∀ s, check_34e1f9b0d3fe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_34e1f9b0d3fe_1.background = some s → e.identified s = true) :=
  linked_iff check_34e1f9b0d3fe_1 e
set_option maxRecDepth 4096 in
example : tests check_34e1f9b0d3fe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第一条（节选）　为了规范规划的生态环境影响评价工作，提高规划的科学性，从源头上预防、减轻规划实施对生态环境的不良影响，促进经济、社会和生态环境全面协调可持续发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_93c4d81f64b3_1 : Rule :=
  ⟨["规范规划的生态环境影响评价工作，提高规划的科学性，从源头上预防、减轻规划实施对生态环境的不良影响，促进经济、社会和生态环境全面协调可持续发展"], some "根据《中华人民共和国生态环境法典》等法律、行政法规", some "结合本省实际"⟩
theorem rule_93c4d81f64b3_1 (e : Review) :
    linked check_93c4d81f64b3_1 e = true ↔ e.sameVersion = true ∧ check_93c4d81f64b3_1.goals ≠ [] ∧
      (∀ g ∈ check_93c4d81f64b3_1.goals, e.supported g = true) ∧
      (∀ s, check_93c4d81f64b3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_93c4d81f64b3_1.background = some s → e.identified s = true) :=
  linked_iff check_93c4d81f64b3_1 e
set_option maxRecDepth 4096 in
example : tests check_93c4d81f64b3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第一条（节选）　为了规范院前急救行为，提高院前急救水平，保障人民群众生命安全和身体健康，弘扬良好社会风尚，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3e6fad004101_1 : Rule :=
  ⟨["规范院前急救行为，提高院前急救水平，保障人民群众生命安全和身体健康，弘扬良好社会风尚"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_3e6fad004101_1 (e : Review) :
    linked check_3e6fad004101_1 e = true ↔ e.sameVersion = true ∧ check_3e6fad004101_1.goals ≠ [] ∧
      (∀ g ∈ check_3e6fad004101_1.goals, e.supported g = true) ∧
      (∀ s, check_3e6fad004101_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3e6fad004101_1.background = some s → e.identified s = true) :=
  linked_iff check_3e6fad004101_1 e
set_option maxRecDepth 4096 in
example : tests check_3e6fad004101_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第一条（节选）　为了营造有利于未成年人健康成长的环境，保障未成年人的身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0384efc776c0_1 : Rule :=
  ⟨["营造有利于未成年人健康成长的环境，保障未成年人的身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_0384efc776c0_1 (e : Review) :
    linked check_0384efc776c0_1 e = true ↔ e.sameVersion = true ∧ check_0384efc776c0_1.goals ≠ [] ∧
      (∀ g ∈ check_0384efc776c0_1.goals, e.supported g = true) ∧
      (∀ s, check_0384efc776c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0384efc776c0_1.background = some s → e.identified s = true) :=
  linked_iff check_0384efc776c0_1 e
set_option maxRecDepth 4096 in
example : tests check_0384efc776c0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
