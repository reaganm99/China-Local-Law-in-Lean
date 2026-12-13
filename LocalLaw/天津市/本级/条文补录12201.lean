import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第一条（节选）　为了保障和规范天津市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，结合本市实际情况，制定本规定。
制定目的与依据及本地背景核对
-/
def check_d4c2df3fc5cd_1 : Rule :=
  ⟨["保障和规范天津市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定", some "结合本市实际情况"⟩
theorem rule_d4c2df3fc5cd_1 (e : Review) :
    linked check_d4c2df3fc5cd_1 e = true ↔ e.sameVersion = true ∧ check_d4c2df3fc5cd_1.goals ≠ [] ∧
      (∀ g ∈ check_d4c2df3fc5cd_1.goals, e.supported g = true) ∧
      (∀ s, check_d4c2df3fc5cd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4c2df3fc5cd_1.background = some s → e.identified s = true) :=
  linked_iff check_d4c2df3fc5cd_1 e
set_option maxRecDepth 4096 in
example : tests check_d4c2df3fc5cd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第一条（节选）　为了维护供电用电秩序，规范供电用电行为，保障电力运行安全，维护供电企业与电力用户的合法权益，促进本市经济和社会协调发展，根据《中华人民共和国电力法》和国务院《电力供应与使用条例》等有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1932c9dd51bc_1 : Rule :=
  ⟨["维护供电用电秩序", "规范供电用电行为", "保障电力运行安全", "维护供电企业与电力用户的合法权益", "促进本市经济和社会协调发展"], some "根据《中华人民共和国电力法》和国务院《电力供应与使用条例》等有关法律、法规的规定", some "结合本市实际情况"⟩
theorem rule_1932c9dd51bc_1 (e : Review) :
    linked check_1932c9dd51bc_1 e = true ↔ e.sameVersion = true ∧ check_1932c9dd51bc_1.goals ≠ [] ∧
      (∀ g ∈ check_1932c9dd51bc_1.goals, e.supported g = true) ∧
      (∀ s, check_1932c9dd51bc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1932c9dd51bc_1.background = some s → e.identified s = true) :=
  linked_iff check_1932c9dd51bc_1 e
set_option maxRecDepth 4096 in
example : tests check_1932c9dd51bc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第一条（节选）　为保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，根据《中华人民共和国反不正当竞争法》（以下简称《反不正当竞争法》）和其他有关法律、法规，结合本市实际情况，制定本办法。
制定目的与依据及本地背景核对
-/
def check_c0eb69eaf61a_1 : Rule :=
  ⟨["保障社会主义市场经济健康发展", "鼓励和保护公平竞争", "制止不正当竞争行为", "保护经营者和消费者的合法权益"], some "根据《中华人民共和国反不正当竞争法》（以下简称《反不正当竞争法》）和其他有关法律、法规", some "结合本市实际情况"⟩
theorem rule_c0eb69eaf61a_1 (e : Review) :
    linked check_c0eb69eaf61a_1 e = true ↔ e.sameVersion = true ∧ check_c0eb69eaf61a_1.goals ≠ [] ∧
      (∀ g ∈ check_c0eb69eaf61a_1.goals, e.supported g = true) ∧
      (∀ s, check_c0eb69eaf61a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c0eb69eaf61a_1.background = some s → e.identified s = true) :=
  linked_iff check_c0eb69eaf61a_1 e
set_option maxRecDepth 4096 in
example : tests check_c0eb69eaf61a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_e3ecc4fc9aeb_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本市实际"⟩
theorem rule_e3ecc4fc9aeb_1 (e : Review) :
    linked check_e3ecc4fc9aeb_1 e = true ↔ e.sameVersion = true ∧ check_e3ecc4fc9aeb_1.goals ≠ [] ∧
      (∀ g ∈ check_e3ecc4fc9aeb_1.goals, e.supported g = true) ∧
      (∀ s, check_e3ecc4fc9aeb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e3ecc4fc9aeb_1.background = some s → e.identified s = true) :=
  linked_iff check_e3ecc4fc9aeb_1 e
set_option maxRecDepth 4096 in
example : tests check_e3ecc4fc9aeb_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国村民委员会组织法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_0cb8576f97a7_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国村民委员会组织法》"], none, some "结合本市实际情况"⟩
theorem rule_0cb8576f97a7_1 (e : Review) :
    linked check_0cb8576f97a7_1 e = true ↔ e.sameVersion = true ∧ check_0cb8576f97a7_1.goals ≠ [] ∧
      (∀ g ∈ check_0cb8576f97a7_1.goals, e.supported g = true) ∧
      (∀ s, check_0cb8576f97a7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0cb8576f97a7_1.background = some s → e.identified s = true) :=
  linked_iff check_0cb8576f97a7_1 e
set_option maxRecDepth 4096 in
example : tests check_0cb8576f97a7_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第一条（节选）　为了实施《中华人民共和国种子法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_cde4d7109e23_1 : Rule :=
  ⟨["实施《中华人民共和国种子法》"], none, some "结合本市实际情况"⟩
theorem rule_cde4d7109e23_1 (e : Review) :
    linked check_cde4d7109e23_1 e = true ↔ e.sameVersion = true ∧ check_cde4d7109e23_1.goals ≠ [] ∧
      (∀ g ∈ check_cde4d7109e23_1.goals, e.supported g = true) ∧
      (∀ s, check_cde4d7109e23_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cde4d7109e23_1.background = some s → e.identified s = true) :=
  linked_iff check_cde4d7109e23_1 e
set_option maxRecDepth 4096 in
example : tests check_cde4d7109e23_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第一条（节选）　为实施《中华人民共和国老年人权益保障法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_cfb3ec064d78_1 : Rule :=
  ⟨["实施《中华人民共和国老年人权益保障法》"], none, some "结合本市实际情况"⟩
theorem rule_cfb3ec064d78_1 (e : Review) :
    linked check_cfb3ec064d78_1 e = true ↔ e.sameVersion = true ∧ check_cfb3ec064d78_1.goals ≠ [] ∧
      (∀ g ∈ check_cfb3ec064d78_1.goals, e.supported g = true) ∧
      (∀ s, check_cfb3ec064d78_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfb3ec064d78_1.background = some s → e.identified s = true) :=
  linked_iff check_cfb3ec064d78_1 e
set_option maxRecDepth 4096 in
example : tests check_cfb3ec064d78_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第一条（节选）　为了贯彻执行《中华人民共和国集会游行示威法》，根据《中华人民共和国集会游行示威法》第三十五条第二款的规定，结合本市具体情况，制定本办法。
制定目的与依据及本地背景核对
-/
def check_630fae7820ff_1 : Rule :=
  ⟨["贯彻执行《中华人民共和国集会游行示威法》"], some "根据《中华人民共和国集会游行示威法》第三十五条第二款的规定", some "结合本市具体情况"⟩
theorem rule_630fae7820ff_1 (e : Review) :
    linked check_630fae7820ff_1 e = true ↔ e.sameVersion = true ∧ check_630fae7820ff_1.goals ≠ [] ∧
      (∀ g ∈ check_630fae7820ff_1.goals, e.supported g = true) ∧
      (∀ s, check_630fae7820ff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_630fae7820ff_1.background = some s → e.identified s = true) :=
  linked_iff check_630fae7820ff_1 e
set_option maxRecDepth 4096 in
example : tests check_630fae7820ff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第一条（节选）　为了加强建筑节约能源管理，降低建筑能耗，提高能源和资源利用效率，根据《中华人民共和国节约能源法》和国务院《民用建筑节能条例》等有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_733c1a1fa6bb_1 : Rule :=
  ⟨["加强建筑节约能源管理", "降低建筑能耗", "提高能源和资源利用效率"], some "根据《中华人民共和国节约能源法》和国务院《民用建筑节能条例》等有关法律、法规的规定", some "结合本市实际情况"⟩
theorem rule_733c1a1fa6bb_1 (e : Review) :
    linked check_733c1a1fa6bb_1 e = true ↔ e.sameVersion = true ∧ check_733c1a1fa6bb_1.goals ≠ [] ∧
      (∀ g ∈ check_733c1a1fa6bb_1.goals, e.supported g = true) ∧
      (∀ s, check_733c1a1fa6bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_733c1a1fa6bb_1.background = some s → e.identified s = true) :=
  linked_iff check_733c1a1fa6bb_1 e
set_option maxRecDepth 4096 in
example : tests check_733c1a1fa6bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第一条（节选）　为了推进世界一流的智慧港口、绿色港口建设，加快天津北方国际航运枢纽建设，推动京津冀协同发展，服务“一带一路”建设和陆海双向开放，营造具有国际竞争力的航运发展环境，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_72f30b0c0fa3_1 : Rule :=
  ⟨["推进世界一流的智慧港口、绿色港口建设", "加快天津北方国际航运枢纽建设", "推动京津冀协同发展", "服务“一带一路”建设和陆海双向开放", "营造具有国际竞争力的航运发展环境"], some "根据有关法律、行政法规", some "结合本市实际"⟩
theorem rule_72f30b0c0fa3_1 (e : Review) :
    linked check_72f30b0c0fa3_1 e = true ↔ e.sameVersion = true ∧ check_72f30b0c0fa3_1.goals ≠ [] ∧
      (∀ g ∈ check_72f30b0c0fa3_1.goals, e.supported g = true) ∧
      (∀ s, check_72f30b0c0fa3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_72f30b0c0fa3_1.background = some s → e.identified s = true) :=
  linked_iff check_72f30b0c0fa3_1 e
set_option maxRecDepth 4096 in
example : tests check_72f30b0c0fa3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规的规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f1feda06fcc4_1 : Rule :=
  ⟨["维护残疾人的合法权益", "发展残疾人事业", "保障残疾人平等地充分参与社会生活", "共享社会物质文化成果"], some "根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_f1feda06fcc4_1 (e : Review) :
    linked check_f1feda06fcc4_1 e = true ↔ e.sameVersion = true ∧ check_f1feda06fcc4_1.goals ≠ [] ∧
      (∀ g ∈ check_f1feda06fcc4_1.goals, e.supported g = true) ∧
      (∀ s, check_f1feda06fcc4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f1feda06fcc4_1.background = some s → e.identified s = true) :=
  linked_iff check_f1feda06fcc4_1 e
set_option maxRecDepth 4096 in
example : tests check_f1feda06fcc4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
