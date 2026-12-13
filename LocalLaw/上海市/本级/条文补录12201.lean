import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第一条（节选）　为了做好市人民代表大会代表（以下简称代表）建议、批评和意见的办理等相关工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_51bcb0cf8e0a_1 : Rule :=
  ⟨["做好市人民代表大会代表（以下简称代表）建议、批评和意见的办理等相关工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的规定", some "结合本市实际"⟩
theorem rule_51bcb0cf8e0a_1 (e : Review) :
    linked check_51bcb0cf8e0a_1 e = true ↔ e.sameVersion = true ∧ check_51bcb0cf8e0a_1.goals ≠ [] ∧
      (∀ g ∈ check_51bcb0cf8e0a_1.goals, e.supported g = true) ∧
      (∀ s, check_51bcb0cf8e0a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_51bcb0cf8e0a_1.background = some s → e.identified s = true) :=
  linked_iff check_51bcb0cf8e0a_1 e
set_option maxRecDepth 4096 in
example : tests check_51bcb0cf8e0a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第一条（节选）　为了做好市人民代表大会代表（以下简称代表）议案工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的规定，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_8b14ba6289a5_1 : Rule :=
  ⟨["做好市人民代表大会代表（以下简称代表）议案工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的规定", some "结合本市实际"⟩
theorem rule_8b14ba6289a5_1 (e : Review) :
    linked check_8b14ba6289a5_1 e = true ↔ e.sameVersion = true ∧ check_8b14ba6289a5_1.goals ≠ [] ∧
      (∀ g ∈ check_8b14ba6289a5_1.goals, e.supported g = true) ∧
      (∀ s, check_8b14ba6289a5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b14ba6289a5_1.background = some s → e.identified s = true) :=
  linked_iff check_8b14ba6289a5_1 e
set_option maxRecDepth 4096 in
example : tests check_8b14ba6289a5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第一条（节选）　为了使市人民代表大会常务委员会主任会议处理重要日常工作制度化、规范化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《上海市人民代表大会议事规则》和《上海市人民代表大会常务委员会议事规则》，制定本规则。
制定目的与明列依据核对
-/
def check_b6d160302ee2_1 : Rule :=
  ⟨["使市人民代表大会常务委员会主任会议处理重要日常工作制度化、规范化"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《上海市人民代表大会议事规则》和《上海市人民代表大会常务委员会议事规则》", none⟩
theorem rule_b6d160302ee2_1 (e : Review) :
    linked check_b6d160302ee2_1 e = true ↔ e.sameVersion = true ∧ check_b6d160302ee2_1.goals ≠ [] ∧
      (∀ g ∈ check_b6d160302ee2_1.goals, e.supported g = true) ∧
      (∀ s, check_b6d160302ee2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b6d160302ee2_1.background = some s → e.identified s = true) :=
  linked_iff check_b6d160302ee2_1 e
set_option maxRecDepth 4096 in
example : tests check_b6d160302ee2_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第一条（节选）　为了做好任免国家机关工作人员的工作，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》以及全国人民代表大会常务委员会的有关规定，结合本市的实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_01c31fa0278a_1 : Rule :=
  ⟨["做好任免国家机关工作人员的工作"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》以及全国人民代表大会常务委员会的有关规定", some "结合本市的实际情况"⟩
theorem rule_01c31fa0278a_1 (e : Review) :
    linked check_01c31fa0278a_1 e = true ↔ e.sameVersion = true ∧ check_01c31fa0278a_1.goals ≠ [] ∧
      (∀ g ∈ check_01c31fa0278a_1.goals, e.supported g = true) ∧
      (∀ s, check_01c31fa0278a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_01c31fa0278a_1.background = some s → e.identified s = true) :=
  linked_iff check_01c31fa0278a_1 e
set_option maxRecDepth 4096 in
example : tests check_01c31fa0278a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第一条（节选）　为了规范市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项职权，根据宪法、地方组织法和其他有关法律的规定，结合本市实际情况，制定本规定。
制定目的与依据及本地背景核对
-/
def check_d5224918ca12_1 : Rule :=
  ⟨["规范市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项职权"], some "根据宪法、地方组织法和其他有关法律的规定", some "结合本市实际情况"⟩
theorem rule_d5224918ca12_1 (e : Review) :
    linked check_d5224918ca12_1 e = true ↔ e.sameVersion = true ∧ check_d5224918ca12_1.goals ≠ [] ∧
      (∀ g ∈ check_d5224918ca12_1.goals, e.supported g = true) ∧
      (∀ s, check_d5224918ca12_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d5224918ca12_1.background = some s → e.identified s = true) :=
  linked_iff check_d5224918ca12_1 e
set_option maxRecDepth 4096 in
example : tests check_d5224918ca12_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第一条（节选）　为了规范住房租赁行为，保障住房租赁当事人合法权益，促进住房租赁市场健康发展，根据《中华人民共和国民法典》《中华人民共和国城市房地产管理法》和其他有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c9246deba8e8_1 : Rule :=
  ⟨["规范住房租赁行为", "保障住房租赁当事人合法权益", "促进住房租赁市场健康发展"], some "根据《中华人民共和国民法典》《中华人民共和国城市房地产管理法》和其他有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_c9246deba8e8_1 (e : Review) :
    linked check_c9246deba8e8_1 e = true ↔ e.sameVersion = true ∧ check_c9246deba8e8_1.goals ≠ [] ∧
      (∀ g ∈ check_c9246deba8e8_1.goals, e.supported g = true) ∧
      (∀ s, check_c9246deba8e8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c9246deba8e8_1.background = some s → e.identified s = true) :=
  linked_iff check_c9246deba8e8_1 e
set_option maxRecDepth 4096 in
example : tests check_c9246deba8e8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，推进长三角政务服务“一网通办”，更好满足企业和个人办事需求，促进市场化、法治化、国际化一流营商环境建设，推动经济社会高质量发展，根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_a03b36f81274_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "推进长三角政务服务“一网通办”", "更好满足企业和个人办事需求", "促进市场化、法治化、国际化一流营商环境建设", "推动经济社会高质量发展"], some "根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》", some "结合本市实际"⟩
theorem rule_a03b36f81274_1 (e : Review) :
    linked check_a03b36f81274_1 e = true ↔ e.sameVersion = true ∧ check_a03b36f81274_1.goals ≠ [] ∧
      (∀ g ∈ check_a03b36f81274_1.goals, e.supported g = true) ∧
      (∀ s, check_a03b36f81274_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a03b36f81274_1.background = some s → e.identified s = true) :=
  linked_iff check_a03b36f81274_1 e
set_option maxRecDepth 4096 in
example : tests check_a03b36f81274_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第一条（节选）　为了保障公民、法人和其他组织的民主权利及其他合法权益，规范信访工作和信访行为，保持国家机关与人民群众的密切联系，促进国家机关的工作，根据宪法、《中华人民共和国各级人民代表大会常务委员会监督法》、国务院《信访条例》和其他有关法律、行政法规的规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aed97cad5d74_1 : Rule :=
  ⟨["保障公民、法人和其他组织的民主权利及其他合法权益", "规范信访工作和信访行为", "保持国家机关与人民群众的密切联系", "促进国家机关的工作"], some "根据宪法、《中华人民共和国各级人民代表大会常务委员会监督法》、国务院《信访条例》和其他有关法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_aed97cad5d74_1 (e : Review) :
    linked check_aed97cad5d74_1 e = true ↔ e.sameVersion = true ∧ check_aed97cad5d74_1.goals ≠ [] ∧
      (∀ g ∈ check_aed97cad5d74_1.goals, e.supported g = true) ∧
      (∀ s, check_aed97cad5d74_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aed97cad5d74_1.background = some s → e.identified s = true) :=
  linked_iff check_aed97cad5d74_1 e
set_option maxRecDepth 4096 in
example : tests check_aed97cad5d74_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第一条（节选）　为了规范上海市区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的组织和工作制度，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6922a75821e5_1 : Rule :=
  ⟨["规范上海市区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的组织和工作制度"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、行政法规", some "结合本市实际"⟩
theorem rule_6922a75821e5_1 (e : Review) :
    linked check_6922a75821e5_1 e = true ↔ e.sameVersion = true ∧ check_6922a75821e5_1.goals ≠ [] ∧
      (∀ g ∈ check_6922a75821e5_1.goals, e.supported g = true) ∧
      (∀ s, check_6922a75821e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6922a75821e5_1.background = some s → e.identified s = true) :=
  linked_iff check_6922a75821e5_1 e
set_option maxRecDepth 4096 in
example : tests check_6922a75821e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第一条（节选）　为了加强本市历史文化名镇保护，赓续历史文脉，激发发展活力，实现经济与人文相互促进、共同繁荣，根据《历史文化名城名镇名村保护条例》和其他有关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7bb476508a3b_1 : Rule :=
  ⟨["加强本市历史文化名镇保护", "赓续历史文脉", "激发发展活力", "实现经济与人文相互促进、共同繁荣"], some "根据《历史文化名城名镇名村保护条例》和其他有关法律、行政法规", some "结合本市实际"⟩
theorem rule_7bb476508a3b_1 (e : Review) :
    linked check_7bb476508a3b_1 e = true ↔ e.sameVersion = true ∧ check_7bb476508a3b_1.goals ≠ [] ∧
      (∀ g ∈ check_7bb476508a3b_1.goals, e.supported g = true) ∧
      (∀ s, check_7bb476508a3b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7bb476508a3b_1.background = some s → e.identified s = true) :=
  linked_iff check_7bb476508a3b_1 e
set_option maxRecDepth 4096 in
example : tests check_7bb476508a3b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第一条（节选）　为了规范和加强安置帮教工作，帮助刑满释放、解除社区矫正人员融入社会，维护社会和谐稳定，根据国家法律、行政法规等相关规定，结合本市实际情况，制定本规定。
制定目的与依据及本地背景核对
-/
def check_892a2dba3afb_1 : Rule :=
  ⟨["规范和加强安置帮教工作", "帮助刑满释放、解除社区矫正人员融入社会", "维护社会和谐稳定"], some "根据国家法律、行政法规等相关规定", some "结合本市实际情况"⟩
theorem rule_892a2dba3afb_1 (e : Review) :
    linked check_892a2dba3afb_1 e = true ↔ e.sameVersion = true ∧ check_892a2dba3afb_1.goals ≠ [] ∧
      (∀ g ∈ check_892a2dba3afb_1.goals, e.supported g = true) ∧
      (∀ s, check_892a2dba3afb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_892a2dba3afb_1.background = some s → e.identified s = true) :=
  linked_iff check_892a2dba3afb_1 e
set_option maxRecDepth 4096 in
example : tests check_892a2dba3afb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》以及其他有关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c997d5bb5253_1 : Rule :=
  ⟨["保护未成年人身心健康", "保障未成年人合法权益", "促进未成年人德智体美劳全面发展", "培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人", "培养担当民族复兴大任的时代新人"], some "根据《中华人民共和国未成年人保护法》以及其他有关法律、行政法规", some "结合本市实际"⟩
theorem rule_c997d5bb5253_1 (e : Review) :
    linked check_c997d5bb5253_1 e = true ↔ e.sameVersion = true ∧ check_c997d5bb5253_1.goals ≠ [] ∧
      (∀ g ∈ check_c997d5bb5253_1.goals, e.supported g = true) ∧
      (∀ s, check_c997d5bb5253_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c997d5bb5253_1.background = some s → e.identified s = true) :=
  linked_iff check_c997d5bb5253_1 e
set_option maxRecDepth 4096 in
example : tests check_c997d5bb5253_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第一条（节选）　为了优化民营经济发展环境，保证各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，更好发挥民营经济在上海建设“五个中心”、加快建成具有世界影响力的社会主义现代化国际大都市中的重要作用，根据《中华人民共和国民营经济促进法》和相关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c452535b2b0c_1 : Rule :=
  ⟨["优化民营经济发展环境", "保证各类经济组织公平参与市场竞争", "促进民营经济健康发展和民营经济人士健康成长", "更好发挥民营经济在上海建设“五个中心”、加快建成具有世界影响力的社会主义现代化国际大都市中的重要作用"], some "根据《中华人民共和国民营经济促进法》和相关法律、行政法规", some "结合本市实际"⟩
theorem rule_c452535b2b0c_1 (e : Review) :
    linked check_c452535b2b0c_1 e = true ↔ e.sameVersion = true ∧ check_c452535b2b0c_1.goals ≠ [] ∧
      (∀ g ∈ check_c452535b2b0c_1.goals, e.supported g = true) ∧
      (∀ s, check_c452535b2b0c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c452535b2b0c_1.background = some s → e.identified s = true) :=
  linked_iff check_c452535b2b0c_1 e
set_option maxRecDepth 4096 in
example : tests check_c452535b2b0c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第一条（节选）　为了继承和发扬爱国卫生运动优良传统，践行“人民城市”重要理念，推进健康上海建设，普及文明健康生活方式，提高市民健康水平，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_998b11a0c8b4_1 : Rule :=
  ⟨["继承和发扬爱国卫生运动优良传统", "践行“人民城市”重要理念", "推进健康上海建设", "普及文明健康生活方式", "提高市民健康水平"], some "根据有关法律、行政法规的规定", some "结合本市实际"⟩
theorem rule_998b11a0c8b4_1 (e : Review) :
    linked check_998b11a0c8b4_1 e = true ↔ e.sameVersion = true ∧ check_998b11a0c8b4_1.goals ≠ [] ∧
      (∀ g ∈ check_998b11a0c8b4_1.goals, e.supported g = true) ∧
      (∀ s, check_998b11a0c8b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_998b11a0c8b4_1.background = some s → e.identified s = true) :=
  linked_iff check_998b11a0c8b4_1 e
set_option maxRecDepth 4096 in
example : tests check_998b11a0c8b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第一条（节选）　为了进一步扩大对外开放，发展对外经济技术合作和贸易，加快上海市经济技术开发区建设，根据中华人民共和国有关法律、法规，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7e9c7fa3b794_1 : Rule :=
  ⟨["进一步扩大对外开放", "发展对外经济技术合作和贸易", "加快上海市经济技术开发区建设"], some "根据中华人民共和国有关法律、法规", some "结合本市实际情况"⟩
theorem rule_7e9c7fa3b794_1 (e : Review) :
    linked check_7e9c7fa3b794_1 e = true ↔ e.sameVersion = true ∧ check_7e9c7fa3b794_1.goals ≠ [] ∧
      (∀ g ∈ check_7e9c7fa3b794_1.goals, e.supported g = true) ∧
      (∀ s, check_7e9c7fa3b794_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7e9c7fa3b794_1.background = some s → e.identified s = true) :=
  linked_iff check_7e9c7fa3b794_1 e
set_option maxRecDepth 4096 in
example : tests check_7e9c7fa3b794_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，维护统计调查对象合法权益，发挥统计在服务本市经济社会发展中的重要作用，根据《中华人民共和国统计法》和相关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_09241ef1afe9_1 : Rule :=
  ⟨["科学、有效地组织统计工作", "保障统计资料的真实性、准确性、完整性和及时性", "维护统计调查对象合法权益", "发挥统计在服务本市经济社会发展中的重要作用"], some "根据《中华人民共和国统计法》和相关法律、行政法规", some "结合本市实际"⟩
theorem rule_09241ef1afe9_1 (e : Review) :
    linked check_09241ef1afe9_1 e = true ↔ e.sameVersion = true ∧ check_09241ef1afe9_1.goals ≠ [] ∧
      (∀ g ∈ check_09241ef1afe9_1.goals, e.supported g = true) ∧
      (∀ s, check_09241ef1afe9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_09241ef1afe9_1.background = some s → e.identified s = true) :=
  linked_iff check_09241ef1afe9_1 e
set_option maxRecDepth 4096 in
example : tests check_09241ef1afe9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第一条（节选）　为了发展职业教育，完善现代职业教育体系，培养高素质劳动者和技术技能人才，服务科教兴国、人才强国和创新驱动发展战略，服务经济社会发展，根据《中华人民共和国职业教育法》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e2b9ecad8a81_1 : Rule :=
  ⟨["发展职业教育", "完善现代职业教育体系", "培养高素质劳动者和技术技能人才", "服务科教兴国、人才强国和创新驱动发展战略", "服务经济社会发展"], some "根据《中华人民共和国职业教育法》和其他有关法律、行政法规", some "结合本市实际情况"⟩
theorem rule_e2b9ecad8a81_1 (e : Review) :
    linked check_e2b9ecad8a81_1 e = true ↔ e.sameVersion = true ∧ check_e2b9ecad8a81_1.goals ≠ [] ∧
      (∀ g ∈ check_e2b9ecad8a81_1.goals, e.supported g = true) ∧
      (∀ s, check_e2b9ecad8a81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2b9ecad8a81_1.background = some s → e.identified s = true) :=
  linked_iff check_e2b9ecad8a81_1 e
set_option maxRecDepth 4096 in
example : tests check_e2b9ecad8a81_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第一条（节选）　为了深入推进中国（上海）自由贸易试验区临港新片区（以下简称临港新片区）建设，保障深层次、全方位、高水平改革开放，打造更具国际市场影响力和竞争力的特殊经济功能区，根据国务院批准的《中国（上海）自由贸易试验区临港新片区总体方案》和有关法律、行政法规，制定本条例。
制定目的与明列依据核对
-/
def check_cfdad18b2283_1 : Rule :=
  ⟨["深入推进中国（上海）自由贸易试验区临港新片区（以下简称临港新片区）建设", "保障深层次、全方位、高水平改革开放", "打造更具国际市场影响力和竞争力的特殊经济功能区"], some "根据国务院批准的《中国（上海）自由贸易试验区临港新片区总体方案》和有关法律、行政法规", none⟩
theorem rule_cfdad18b2283_1 (e : Review) :
    linked check_cfdad18b2283_1 e = true ↔ e.sameVersion = true ∧ check_cfdad18b2283_1.goals ≠ [] ∧
      (∀ g ∈ check_cfdad18b2283_1.goals, e.supported g = true) ∧
      (∀ s, check_cfdad18b2283_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfdad18b2283_1.background = some s → e.identified s = true) :=
  linked_iff check_cfdad18b2283_1 e
set_option maxRecDepth 4096 in
example : tests check_cfdad18b2283_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第一条（节选）　为了推进和保障中国（上海）自由贸易试验区建设，深入实施自由贸易试验区提升战略，全面对接国际高标准经贸规则，扩大高水平制度型开放，充分发挥自由贸易试验区示范引领作用，根据有关法律、行政法规和国家批准的相关方案，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_61edc11408c6_1 : Rule :=
  ⟨["推进和保障中国（上海）自由贸易试验区建设", "深入实施自由贸易试验区提升战略", "全面对接国际高标准经贸规则", "扩大高水平制度型开放", "充分发挥自由贸易试验区示范引领作用"], some "根据有关法律、行政法规和国家批准的相关方案", some "结合本市实际"⟩
theorem rule_61edc11408c6_1 (e : Review) :
    linked check_61edc11408c6_1 e = true ↔ e.sameVersion = true ∧ check_61edc11408c6_1.goals ≠ [] ∧
      (∀ g ∈ check_61edc11408c6_1.goals, e.supported g = true) ∧
      (∀ s, check_61edc11408c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_61edc11408c6_1.background = some s → e.identified s = true) :=
  linked_iff check_61edc11408c6_1 e
set_option maxRecDepth 4096 in
example : tests check_61edc11408c6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
