import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第五条（节选）　市发展改革、建设、商务、经济信息化、规划资源、交通等部门应当根据各自职责，规范和优化行政程序，
依明示要求办理
-/
def check_762eb46939fe_5 : Rule := ⟨"市发展改革、建设、商务、经济信息化、规划资源、交通等部门", .instruction, "根据各自职责", "规范和优化行政程序"⟩
theorem rule_762eb46939fe_5 (e : Evidence) :
    review check_762eb46939fe_5 e = .missing ↔ gap check_762eb46939fe_5 e :=
  gap_iff check_762eb46939fe_5 e
example : tests check_762eb46939fe_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第十九条（节选）　发生重大突发事件时，市口岸服务部门应当根据实际需要，加强通关协调服务，
根据实际情况办理
-/
def check_762eb46939fe_19 : Rule := ⟨"发生重大突发事件时，市口岸服务部门", .circumstance, "根据实际需要", "加强通关协调服务"⟩
theorem rule_762eb46939fe_19 (e : Evidence) :
    review check_762eb46939fe_19 e = .missing ↔ gap check_762eb46939fe_19 e :=
  gap_iff check_762eb46939fe_19 e
example : tests check_762eb46939fe_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十条（节选）　医疗机构应当按照中医医疗质量管理制度和标准的要求，加强中医医疗质量和安全管理，
依明示要求办理
-/
def check_081afdb5775d_20 : Rule := ⟨"医疗机构", .instruction, "按照中医医疗质量管理制度和标准的要求", "加强中医医疗质量和安全管理"⟩
theorem rule_081afdb5775d_20 (e : Evidence) :
    review check_081afdb5775d_20 e = .missing ↔ gap check_081afdb5775d_20 e :=
  gap_iff check_081afdb5775d_20 e
example : tests check_081afdb5775d_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十四条（节选）　市科技、中医药管理等部门应当按照各自职责，建立健全中医药科技成果转化机制，
依明示要求办理
-/
def check_081afdb5775d_44 : Rule := ⟨"市科技、中医药管理等部门", .instruction, "按照各自职责", "建立健全中医药科技成果转化机制"⟩
theorem rule_081afdb5775d_44 (e : Evidence) :
    review check_081afdb5775d_44 e = .missing ↔ gap check_081afdb5775d_44 e :=
  gap_iff check_081afdb5775d_44 e
example : tests check_081afdb5775d_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第五条（节选）　学校应当根据国家和本市的有关规定，采取措施，
依明示要求办理
-/
def check_911c981b2ee7_5 : Rule := ⟨"学校", .instruction, "根据国家和本市的有关规定", "采取措施"⟩
theorem rule_911c981b2ee7_5 (e : Evidence) :
    review check_911c981b2ee7_5 e = .missing ↔ gap check_911c981b2ee7_5 e :=
  gap_iff check_911c981b2ee7_5 e
example : tests check_911c981b2ee7_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五条（节选）　市、相关区人民政府应当根据国民经济和社会发展规划，组织编制乡村振兴规划，
依明示要求办理
-/
def check_94f4eb59eabd_5 : Rule := ⟨"市、相关区人民政府", .instruction, "根据国民经济和社会发展规划", "组织编制乡村振兴规划"⟩
theorem rule_94f4eb59eabd_5 (e : Evidence) :
    review check_94f4eb59eabd_5 e = .missing ↔ gap check_94f4eb59eabd_5 e :=
  gap_iff check_94f4eb59eabd_5 e
example : tests check_94f4eb59eabd_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十七条（节选）　市、相关区人民政府应当根据国土空间规划、乡村振兴规划，组织编制乡村产业发展、农业专项等规划。
依明示要求办理
-/
def check_94f4eb59eabd_17 : Rule := ⟨"市、相关区人民政府", .instruction, "根据国土空间规划、乡村振兴规划", "组织编制乡村产业发展、农业专项等规划"⟩
theorem rule_94f4eb59eabd_17 (e : Evidence) :
    review check_94f4eb59eabd_17 e = .missing ↔ gap check_94f4eb59eabd_17 e :=
  gap_iff check_94f4eb59eabd_17 e
example : tests check_94f4eb59eabd_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第三十四条（节选）　各级人民政府应当根据乡村文化传统和农民文化需求，鼓励创作反映乡村生活题材和乡村振兴实践的各种优秀作品，
根据实际情况办理
-/
def check_94f4eb59eabd_34 : Rule := ⟨"各级人民政府", .circumstance, "根据乡村文化传统和农民文化需求", "鼓励创作反映乡村生活题材和乡村振兴实践的各种优秀作品"⟩
theorem rule_94f4eb59eabd_34 (e : Evidence) :
    review check_94f4eb59eabd_34 e = .missing ↔ gap check_94f4eb59eabd_34 e :=
  gap_iff check_94f4eb59eabd_34 e
example : tests check_94f4eb59eabd_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第十六条（节选）　区人民代表大会及其常务委员会和乡镇人民代表大会应当结合本行政区域经济社会发展的实际情况，制定有关讨论、决定重大事项的具体办法，
结合特定情况办理
-/
def check_e21a86e8a194_16 : Rule := ⟨"区人民代表大会及其常务委员会和乡镇人民代表大会", .consider, "结合本行政区域经济社会发展的实际情况", "制定有关讨论、决定重大事项的具体办法"⟩
theorem rule_e21a86e8a194_16 (e : Evidence) :
    review check_e21a86e8a194_16 e = .missing ↔ gap check_e21a86e8a194_16 e :=
  gap_iff check_e21a86e8a194_16 e
example : tests check_e21a86e8a194_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第四条（节选）　开展备案审查工作，应当依照法定权限和程序，坚持有件必备、有备必审、有错必纠的原则。
依明示要求办理
-/
def check_5b5b877011dc_4 : Rule := ⟨"开展备案审查工作，", .instruction, "依照法定权限和程序", "坚持有件必备、有备必审、有错必纠的原则"⟩
theorem rule_5b5b877011dc_4 (e : Evidence) :
    review check_5b5b877011dc_4 e = .missing ↔ gap check_5b5b877011dc_4 e :=
  gap_iff check_5b5b877011dc_4 e
example : tests check_5b5b877011dc_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十四条（节选）　根据国家和本市物价控制目标，市和区、县人民政府及其价格主管部门、有关行政管理部门以及负有行政管理职能的组织，应当依照各自的职责，加强对价格的调控、管理和监督，
依明示要求办理
-/
def check_af5ba4684db7_14 : Rule := ⟨"根据国家和本市物价控制目标，市和区、县人民政府及其价格主管部门、有关行政管理部门以及负有行政管理职能的组织，", .instruction, "依照各自的职责", "加强对价格的调控、管理和监督"⟩
theorem rule_af5ba4684db7_14 (e : Evidence) :
    review check_af5ba4684db7_14 e = .missing ↔ gap check_af5ba4684db7_14 e :=
  gap_iff check_af5ba4684db7_14 e
example : tests check_af5ba4684db7_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八条（节选）　各区、各部门应当根据营商环境评价结果，及时调整完善优化营商环境的政策措施。
根据实际情况办理
-/
def check_9f983cac7d49_8 : Rule := ⟨"各区、各部门", .circumstance, "根据营商环境评价结果", "及时调整完善优化营商环境的政策措施"⟩
theorem rule_9f983cac7d49_8 (e : Evidence) :
    review check_9f983cac7d49_8 e = .missing ↔ gap check_9f983cac7d49_8 e :=
  gap_iff check_9f983cac7d49_8 e
example : tests check_9f983cac7d49_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十条（节选）　各行政执法部门应当根据监管需求，加强执法协作，
根据实际情况办理
-/
def check_9f983cac7d49_70 : Rule := ⟨"各行政执法部门", .circumstance, "根据监管需求", "加强执法协作"⟩
theorem rule_9f983cac7d49_70 (e : Evidence) :
    review check_9f983cac7d49_70 e = .missing ↔ gap check_9f983cac7d49_70 e :=
  gap_iff check_9f983cac7d49_70 e
example : tests check_9f983cac7d49_70 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十七条（节选）　业主、业主委员会、物业服务企业应当按照本市生活垃圾分类管理的规定，履行相应的义务。
依明示要求办理
-/
def check_8951bc663b8b_77 : Rule := ⟨"业主、业主委员会、物业服务企业", .instruction, "按照本市生活垃圾分类管理的规定", "履行相应的义务"⟩
theorem rule_8951bc663b8b_77 (e : Evidence) :
    review check_8951bc663b8b_77 e = .missing ↔ gap check_8951bc663b8b_77 e :=
  gap_iff check_8951bc663b8b_77 e
example : tests check_8951bc663b8b_77 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当根据所联系服务群体的特点，组织开展有针对性的体育活动。
根据实际情况办理
-/
def check_5ebc768aea75_6 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .circumstance, "根据所联系服务群体的特点", "组织开展有针对性的体育活动"⟩
theorem rule_5ebc768aea75_6 (e : Evidence) :
    review check_5ebc768aea75_6 e = .missing ↔ gap check_5ebc768aea75_6 e :=
  gap_iff check_5ebc768aea75_6 e
example : tests check_5ebc768aea75_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六十一条（节选）　体育、公安、文化旅游、应急管理等部门应当按照各自职责，加强对高危险性体育赛事活动的监管，
依明示要求办理
-/
def check_5ebc768aea75_61 : Rule := ⟨"体育、公安、文化旅游、应急管理等部门", .instruction, "按照各自职责", "加强对高危险性体育赛事活动的监管"⟩
theorem rule_5ebc768aea75_61 (e : Evidence) :
    review check_5ebc768aea75_61 e = .missing ↔ gap check_5ebc768aea75_61 e :=
  gap_iff check_5ebc768aea75_61 e
example : tests check_5ebc768aea75_61 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十五条（节选）　人民法院应当结合审判工作实际，建立特邀调解组织、特邀调解员名册制度，
结合特定情况办理
-/
def check_6fc2556db1f8_55 : Rule := ⟨"人民法院", .consider, "结合审判工作实际", "建立特邀调解组织、特邀调解员名册制度"⟩
theorem rule_6fc2556db1f8_55 (e : Evidence) :
    review check_6fc2556db1f8_55 e = .missing ↔ gap check_6fc2556db1f8_55 e :=
  gap_iff check_6fc2556db1f8_55 e
example : tests check_6fc2556db1f8_55 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十九条（节选）　院前急救机构应当按照规范要求，配备一定数量的特种救护车辆、急救药品和设备，
依明示要求办理
-/
def check_ebc060a6c84f_59 : Rule := ⟨"院前急救机构", .instruction, "按照规范要求", "配备一定数量的特种救护车辆、急救药品和设备"⟩
theorem rule_ebc060a6c84f_59 (e : Evidence) :
    review check_ebc060a6c84f_59 e = .missing ↔ gap check_ebc060a6c84f_59 e :=
  gap_iff check_ebc060a6c84f_59 e
example : tests check_ebc060a6c84f_59 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十条（节选）　市商务、发展改革、经济信息化、农业农村、粮食物资储备等部门应当根据本市基本生活必需品的储备和生产情况，协调本市企业与外省市供应基地、生产商和供应商的产销对接，
根据实际情况办理
-/
def check_ebc060a6c84f_70 : Rule := ⟨"市商务、发展改革、经济信息化、农业农村、粮食物资储备等部门", .circumstance, "根据本市基本生活必需品的储备和生产情况", "协调本市企业与外省市供应基地、生产商和供应商的产销对接"⟩
theorem rule_ebc060a6c84f_70 (e : Evidence) :
    review check_ebc060a6c84f_70 e = .missing ↔ gap check_ebc060a6c84f_70 e :=
  gap_iff check_ebc060a6c84f_70 e
example : tests check_ebc060a6c84f_70 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十三条（节选）　公共图书馆应当按照国家和本市规定，合理设置工作岗位，
依明示要求办理
-/
def check_c502f98652d6_13 : Rule := ⟨"公共图书馆", .instruction, "按照国家和本市规定", "合理设置工作岗位"⟩
theorem rule_c502f98652d6_13 (e : Evidence) :
    review check_c502f98652d6_13 e = .missing ↔ gap check_c502f98652d6_13 e :=
  gap_iff check_c502f98652d6_13 e
example : tests check_c502f98652d6_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十六条（节选）　公共图书馆应当按照国家和本市有关规定，采购文献信息。
依明示要求办理
-/
def check_c502f98652d6_16 : Rule := ⟨"公共图书馆", .instruction, "按照国家和本市有关规定", "采购文献信息"⟩
theorem rule_c502f98652d6_16 (e : Evidence) :
    review check_c502f98652d6_16 e = .missing ↔ gap check_c502f98652d6_16 e :=
  gap_iff check_c502f98652d6_16 e
example : tests check_c502f98652d6_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十一条（节选）　城镇化地区的公路路段应当按照国家和本市有关规定，设置人行道、照明、排水等设施。
依明示要求办理
-/
def check_a738fb39af4d_21 : Rule := ⟨"城镇化地区的公路路段", .instruction, "按照国家和本市有关规定", "设置人行道、照明、排水等设施"⟩
theorem rule_a738fb39af4d_21 (e : Evidence) :
    review check_a738fb39af4d_21 e = .missing ↔ gap check_a738fb39af4d_21 e :=
  gap_iff check_a738fb39af4d_21 e
example : tests check_a738fb39af4d_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十三条（节选）　区、乡（镇）人民政府应当按照规定，建立农村公路专管员制度，
依明示要求办理
-/
def check_a738fb39af4d_53 : Rule := ⟨"区、乡（镇）人民政府", .instruction, "按照规定", "建立农村公路专管员制度"⟩
theorem rule_a738fb39af4d_53 (e : Evidence) :
    review check_a738fb39af4d_53 e = .missing ↔ gap check_a738fb39af4d_53 e :=
  gap_iff check_a738fb39af4d_53 e
example : tests check_a738fb39af4d_53 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十六条（节选）　新建居住区应当按照规划要求和建设标准，配套建设相应的养老服务设施。
依明示要求办理
-/
def check_47edc0560861_16 : Rule := ⟨"新建居住区", .instruction, "按照规划要求和建设标准", "配套建设相应的养老服务设施"⟩
theorem rule_47edc0560861_16 (e : Evidence) :
    review check_47edc0560861_16 e = .missing ↔ gap check_47edc0560861_16 e :=
  gap_iff check_47edc0560861_16 e
example : tests check_47edc0560861_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第四十一条（节选）　本市将农村养老服务设施和服务纳入乡村振兴规划，相关区和乡镇人民政府应当按照城乡协调发展的要求，推动农村养老服务设施均衡布局，
依明示要求办理
-/
def check_47edc0560861_41 : Rule := ⟨"本市将农村养老服务设施和服务纳入乡村振兴规划，相关区和乡镇人民政府", .instruction, "按照城乡协调发展的要求", "推动农村养老服务设施均衡布局"⟩
theorem rule_47edc0560861_41 (e : Evidence) :
    review check_47edc0560861_41 e = .missing ↔ gap check_47edc0560861_41 e :=
  gap_iff check_47edc0560861_41 e
example : tests check_47edc0560861_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第六条（节选）　设立为人大基层立法联系点的人大街道工委，应当按照相关规定，组织群众做好参与立法、监督执法、促进守法和宣传普法等工作。
依明示要求办理
-/
def check_6922a75821e5_6 : Rule := ⟨"设立为人大基层立法联系点的人大街道工委，", .instruction, "按照相关规定", "组织群众做好参与立法、监督执法、促进守法和宣传普法等工作"⟩
theorem rule_6922a75821e5_6 (e : Evidence) :
    review check_6922a75821e5_6 e = .missing ↔ gap check_6922a75821e5_6 e :=
  gap_iff check_6922a75821e5_6 e
example : tests check_6922a75821e5_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十二条（节选）　纳入备案管理的经营者应当按照市行业主管部门的规定，及时报送单用途卡发行、兑付等信息，
依明示要求办理
-/
def check_99fe222c87bb_12 : Rule := ⟨"纳入备案管理的经营者", .instruction, "按照市行业主管部门的规定", "及时报送单用途卡发行、兑付等信息"⟩
theorem rule_99fe222c87bb_12 (e : Evidence) :
    review check_99fe222c87bb_12 e = .missing ↔ gap check_99fe222c87bb_12 e :=
  gap_iff check_99fe222c87bb_12 e
example : tests check_99fe222c87bb_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十九条（节选）　确因历史文化名镇保护需要，有关建筑间距、退让、密度、面宽、绿地率、交通、市政配套等无法达到标准和规范的，有关部门应当按照环境改善和整体功能提升的原则，制定适合历史文化名镇保护的技术规定。
依明示要求办理
-/
def check_7bb476508a3b_19 : Rule := ⟨"确因历史文化名镇保护需要，有关建筑间距、退让、密度、面宽、绿地率、交通、市政配套等无法达到标准和规范的，有关部门", .instruction, "按照环境改善和整体功能提升的原则", "制定适合历史文化名镇保护的技术规定"⟩
theorem rule_7bb476508a3b_19 (e : Evidence) :
    review check_7bb476508a3b_19 e = .missing ↔ gap check_7bb476508a3b_19 e :=
  gap_iff check_7bb476508a3b_19 e
example : tests check_7bb476508a3b_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十四条（节选）　执法检查组应当根据需要，综合采取召开座谈会、实地检查、第三方评估、查阅资料、问卷调查、抽查、暗访等形式，
根据实际情况办理
-/
def check_c63def2813fc_44 : Rule := ⟨"执法检查组", .circumstance, "根据需要", "综合采取召开座谈会、实地检查、第三方评估、查阅资料、问卷调查、抽查、暗访等形式"⟩
theorem rule_c63def2813fc_44 (e : Evidence) :
    review check_c63def2813fc_44 e = .missing ↔ gap check_c63def2813fc_44 e :=
  gap_iff check_c63def2813fc_44 e
example : tests check_c63def2813fc_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第十八条（节选）　市、区人民政府和发展改革、经济信息化、规划资源、生态环境等部门应当按照国土空间规划，严格执行相关行业企业布局选址要求，
依明示要求办理
-/
def check_8b94bdea824c_18 : Rule := ⟨"市、区人民政府和发展改革、经济信息化、规划资源、生态环境等部门", .instruction, "按照国土空间规划", "严格执行相关行业企业布局选址要求"⟩
theorem rule_8b94bdea824c_18 (e : Evidence) :
    review check_8b94bdea824c_18 e = .missing ↔ gap check_8b94bdea824c_18 e :=
  gap_iff check_8b94bdea824c_18 e
example : tests check_8b94bdea824c_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第六条（节选）　市和区规划资源、建设、房屋等行政管理部门应当根据各自职责，依法开展地下空间调查，
依明示要求办理
-/
def check_4e0a855a74b7_6 : Rule := ⟨"市和区规划资源、建设、房屋等行政管理部门", .instruction, "根据各自职责", "依法开展地下空间调查"⟩
theorem rule_4e0a855a74b7_6 (e : Evidence) :
    review check_4e0a855a74b7_6 e = .missing ↔ gap check_4e0a855a74b7_6 e :=
  gap_iff check_4e0a855a74b7_6 e
example : tests check_4e0a855a74b7_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第七条（节选）　市和区规划资源、建设、民防、房屋及其他有关行政管理部门应当按照各自分工，履行对地下空间开发的监督检查职责。
依明示要求办理
-/
def check_4e0a855a74b7_7 : Rule := ⟨"市和区规划资源、建设、民防、房屋及其他有关行政管理部门", .instruction, "按照各自分工", "履行对地下空间开发的监督检查职责"⟩
theorem rule_4e0a855a74b7_7 (e : Evidence) :
    review check_4e0a855a74b7_7 e = .missing ↔ gap check_4e0a855a74b7_7 e :=
  gap_iff check_4e0a855a74b7_7 e
example : tests check_4e0a855a74b7_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十九条（节选）　市规划资源、水务、住房城乡建设、交通行政管理部门应当按照各自职责，配备相应的监督管理人员和装备，
依明示要求办理
-/
def check_655bb45f217c_29 : Rule := ⟨"市规划资源、水务、住房城乡建设、交通行政管理部门", .instruction, "按照各自职责", "配备相应的监督管理人员和装备"⟩
theorem rule_655bb45f217c_29 (e : Evidence) :
    review check_655bb45f217c_29 e = .missing ↔ gap check_655bb45f217c_29 e :=
  gap_iff check_655bb45f217c_29 e
example : tests check_655bb45f217c_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十五条（节选）　更新统筹主体应当根据区域更新方案，组织开展产权归集、土地前期准备等工作，
依明示要求办理
-/
def check_6b4826a0ef79_25 : Rule := ⟨"更新统筹主体", .instruction, "根据区域更新方案", "组织开展产权归集、土地前期准备等工作"⟩
theorem rule_6b4826a0ef79_25 (e : Evidence) :
    review check_6b4826a0ef79_25 e = .missing ↔ gap check_6b4826a0ef79_25 e :=
  gap_iff check_6b4826a0ef79_25 e
example : tests check_6b4826a0ef79_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十九条（节选）　因历史风貌保护、旧住房更新、重点产业转型升级需要，有关建筑间距、退让、密度、面宽、绿地率、交通、市政配套等无法达到标准和规范的，有关部门应当按照环境改善和整体功能提升的原则，制定适合城市更新的标准和规范。
依明示要求办理
-/
def check_6b4826a0ef79_39 : Rule := ⟨"因历史风貌保护、旧住房更新、重点产业转型升级需要，有关建筑间距、退让、密度、面宽、绿地率、交通、市政配套等无法达到标准和规范的，有关部门", .instruction, "按照环境改善和整体功能提升的原则", "制定适合城市更新的标准和规范"⟩
theorem rule_6b4826a0ef79_39 (e : Evidence) :
    review check_6b4826a0ef79_39 e = .missing ↔ gap check_6b4826a0ef79_39 e :=
  gap_iff check_6b4826a0ef79_39 e
example : tests check_6b4826a0ef79_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十五条（节选）　市生态环境部门应当按照城市总体规划、环境保护规划目标和大气环境质量功能区的要求，提出本市大气污染重点整治地区及其整治目标、职责分工和限期达标计划的方案，
依明示要求办理
-/
def check_8cf39f0bccc5_15 : Rule := ⟨"市生态环境部门", .instruction, "按照城市总体规划、环境保护规划目标和大气环境质量功能区的要求", "提出本市大气污染重点整治地区及其整治目标、职责分工和限期达标计划的方案"⟩
theorem rule_8cf39f0bccc5_15 (e : Evidence) :
    review check_8cf39f0bccc5_15 e = .missing ↔ gap check_8cf39f0bccc5_15 e :=
  gap_iff check_8cf39f0bccc5_15 e
example : tests check_8cf39f0bccc5_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十六条（节选）　生产经营单位应当按照国家有关规定，建立安全生产费用管理制度，
依明示要求办理
-/
def check_52431c4bad2c_36 : Rule := ⟨"生产经营单位", .instruction, "按照国家有关规定", "建立安全生产费用管理制度"⟩
theorem rule_52431c4bad2c_36 (e : Evidence) :
    review check_52431c4bad2c_36 e = .missing ↔ gap check_52431c4bad2c_36 e :=
  gap_iff check_52431c4bad2c_36 e
example : tests check_52431c4bad2c_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十九条（节选）　市人民政府及其有关行政部门应当按照国家规定，制定本市学校建设、学生人均公用经费、教职工编制等标准。
依明示要求办理
-/
def check_3cfef4b3db1f_19 : Rule := ⟨"市人民政府及其有关行政部门", .instruction, "按照国家规定", "制定本市学校建设、学生人均公用经费、教职工编制等标准"⟩
theorem rule_3cfef4b3db1f_19 (e : Evidence) :
    review check_3cfef4b3db1f_19 e = .missing ↔ gap check_3cfef4b3db1f_19 e :=
  gap_iff check_3cfef4b3db1f_19 e
example : tests check_3cfef4b3db1f_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十四条（节选）　农民专业合作社联合社应当按照法律法规和章程的规定，开展生产经营活动，
依明示要求办理
-/
def check_e04cbaf9dbe2_24 : Rule := ⟨"农民专业合作社联合社", .instruction, "按照法律法规和章程的规定", "开展生产经营活动"⟩
theorem rule_e04cbaf9dbe2_24 (e : Evidence) :
    review check_e04cbaf9dbe2_24 e = .missing ↔ gap check_e04cbaf9dbe2_24 e :=
  gap_iff check_e04cbaf9dbe2_24 e
example : tests check_e04cbaf9dbe2_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第十四条（节选）　市和区人民政府应当根据经济社会发展情况，制定和完善残疾少年儿童康复救助、残疾人辅助器具适配补贴等残疾人康复补贴政策，
根据实际情况办理
-/
def check_017a46b6a220_14 : Rule := ⟨"市和区人民政府", .circumstance, "根据经济社会发展情况", "制定和完善残疾少年儿童康复救助、残疾人辅助器具适配补贴等残疾人康复补贴政策"⟩
theorem rule_017a46b6a220_14 (e : Evidence) :
    review check_017a46b6a220_14 e = .missing ↔ gap check_017a46b6a220_14 e :=
  gap_iff check_017a46b6a220_14 e
example : tests check_017a46b6a220_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第三十一条（节选）　税务部门应当按照国家规定，给予税收优惠。
依明示要求办理
-/
def check_017a46b6a220_31 : Rule := ⟨"税务部门", .instruction, "按照国家规定", "给予税收优惠"⟩
theorem rule_017a46b6a220_31 (e : Evidence) :
    review check_017a46b6a220_31 e = .missing ↔ gap check_017a46b6a220_31 e :=
  gap_iff check_017a46b6a220_31 e
example : tests check_017a46b6a220_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第十条（节选）　区人民政府及其部门，乡、镇人民政府应当结合实际，制定相应的突发事件应急预案。
结合特定情况办理
-/
def check_65cd11a7a5ee_10 : Rule := ⟨"区人民政府及其部门，乡、镇人民政府", .consider, "结合实际", "制定相应的突发事件应急预案"⟩
theorem rule_65cd11a7a5ee_10 (e : Evidence) :
    review check_65cd11a7a5ee_10 e = .missing ↔ gap check_65cd11a7a5ee_10 e :=
  gap_iff check_65cd11a7a5ee_10 e
example : tests check_65cd11a7a5ee_10 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十四条（节选）　有关单位应当按照要求，及时开放被指定的设施、场地。
依明示要求办理
-/
def check_65cd11a7a5ee_34 : Rule := ⟨"有关单位", .instruction, "按照要求", "及时开放被指定的设施、场地"⟩
theorem rule_65cd11a7a5ee_34 (e : Evidence) :
    review check_65cd11a7a5ee_34 e = .missing ↔ gap check_65cd11a7a5ee_34 e :=
  gap_iff check_65cd11a7a5ee_34 e
example : tests check_65cd11a7a5ee_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十七条（节选）　高速公路经营管理单位应当根据突发事件避险、救援的需要，配合公安机关交通管理部门采取发布信息、限速通行、临时封闭等措施，
根据实际情况办理
-/
def check_65cd11a7a5ee_37 : Rule := ⟨"高速公路经营管理单位", .circumstance, "根据突发事件避险、救援的需要", "配合公安机关交通管理部门采取发布信息、限速通行、临时封闭等措施"⟩
theorem rule_65cd11a7a5ee_37 (e : Evidence) :
    review check_65cd11a7a5ee_37 e = .missing ↔ gap check_65cd11a7a5ee_37 e :=
  gap_iff check_65cd11a7a5ee_37 e
example : tests check_65cd11a7a5ee_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七条（节选）　市、区发展改革、经济信息化、商务、教育、公安、住房城乡建设管理、交通、农业农村、国有资产监管、医保、财政、税务、市场监管、金融管理、规划资源、大数据中心等有关部门和单位应当按照各自职责，共同做好促进就业相关工作。
依明示要求办理
-/
def check_cec54cbf2876_7 : Rule := ⟨"市、区发展改革、经济信息化、商务、教育、公安、住房城乡建设管理、交通、农业农村、国有资产监管、医保、财政、税务、市场监管、金融管理、规划资源、大数据中心等有关部门和单位", .instruction, "按照各自职责", "共同做好促进就业相关工作"⟩
theorem rule_cec54cbf2876_7 (e : Evidence) :
    review check_cec54cbf2876_7 e = .missing ↔ gap check_cec54cbf2876_7 e :=
  gap_iff check_cec54cbf2876_7 e
example : tests check_cec54cbf2876_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十七条（节选）　人力资源社会保障、经济信息化、国有资产监管、住房城乡建设管理、应急、商务等部门应当根据本市产业发展、安全生产和劳动者技能提升等需求，推动职业技能培训和评价项目开发，
根据实际情况办理
-/
def check_cec54cbf2876_47 : Rule := ⟨"人力资源社会保障、经济信息化、国有资产监管、住房城乡建设管理、应急、商务等部门", .circumstance, "根据本市产业发展、安全生产和劳动者技能提升等需求", "推动职业技能培训和评价项目开发"⟩
theorem rule_cec54cbf2876_47 (e : Evidence) :
    review check_cec54cbf2876_47 e = .missing ↔ gap check_cec54cbf2876_47 e :=
  gap_iff check_cec54cbf2876_47 e
example : tests check_cec54cbf2876_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第五十条（节选）　高等学校、职业学校（含技工学校）、职业技能培训机构开展职业培训的，应当按照相关要求，制定培训计划，
依明示要求办理
-/
def check_cec54cbf2876_50 : Rule := ⟨"高等学校、职业学校（含技工学校）、职业技能培训机构开展职业培训的，", .instruction, "按照相关要求", "制定培训计划"⟩
theorem rule_cec54cbf2876_50 (e : Evidence) :
    review check_cec54cbf2876_50 e = .missing ↔ gap check_cec54cbf2876_50 e :=
  gap_iff check_cec54cbf2876_50 e
example : tests check_cec54cbf2876_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三十三条（节选）　市财政、民政等部门应当按照规范管理、勤俭节约、高效便捷、公开透明的原则，制定和完善居民委员会经费使用、管理规定，
依明示要求办理
-/
def check_142b5a1330fc_33 : Rule := ⟨"市财政、民政等部门", .instruction, "按照规范管理、勤俭节约、高效便捷、公开透明的原则", "制定和完善居民委员会经费使用、管理规定"⟩
theorem rule_142b5a1330fc_33 (e : Evidence) :
    review check_142b5a1330fc_33 e = .missing ↔ gap check_142b5a1330fc_33 e :=
  gap_iff check_142b5a1330fc_33 e
example : tests check_142b5a1330fc_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第四十四条（节选）　船舶应当按照标准，设置与生活垃圾、生活污水、含油污水产生量相适应的收集容器，
依明示要求办理
-/
def check_99d08ad3a950_44 : Rule := ⟨"船舶", .instruction, "按照标准", "设置与生活垃圾、生活污水、含油污水产生量相适应的收集容器"⟩
theorem rule_99d08ad3a950_44 (e : Evidence) :
    review check_99d08ad3a950_44 e = .missing ↔ gap check_99d08ad3a950_44 e :=
  gap_iff check_99d08ad3a950_44 e
example : tests check_99d08ad3a950_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第九条（节选）　国家机关、企业事业单位、社会团体和其他组织应当根据本单位的特点，提供设施、经费、时间等必要条件，
根据实际情况办理
-/
def check_35b03af98b37_9 : Rule := ⟨"国家机关、企业事业单位、社会团体和其他组织", .circumstance, "根据本单位的特点", "提供设施、经费、时间等必要条件"⟩
theorem rule_35b03af98b37_9 (e : Evidence) :
    review check_35b03af98b37_9 e = .missing ↔ gap check_35b03af98b37_9 e :=
  gap_iff check_35b03af98b37_9 e
example : tests check_35b03af98b37_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第十二条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体应当结合自身特点，组织成员开展体育健身活动。
结合特定情况办理
-/
def check_35b03af98b37_12 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等社会团体", .consider, "结合自身特点", "组织成员开展体育健身活动"⟩
theorem rule_35b03af98b37_12 (e : Evidence) :
    review check_35b03af98b37_12 e = .missing ↔ gap check_35b03af98b37_12 e :=
  gap_iff check_35b03af98b37_12 e
example : tests check_35b03af98b37_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第四十七条（节选）　发展改革、财政、审计、国资、规划资源、市场监管、公安、人力资源社会保障等行政管理部门应当按照职责，加强对建筑市场活动的协同监管。
依明示要求办理
-/
def check_0520e5e1d2ae_47 : Rule := ⟨"发展改革、财政、审计、国资、规划资源、市场监管、公安、人力资源社会保障等行政管理部门", .instruction, "按照职责", "加强对建筑市场活动的协同监管"⟩
theorem rule_0520e5e1d2ae_47 (e : Evidence) :
    review check_0520e5e1d2ae_47 e = .missing ↔ gap check_0520e5e1d2ae_47 e :=
  gap_iff check_0520e5e1d2ae_47 e
example : tests check_0520e5e1d2ae_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十条（节选）　区人民政府应当按照本市院前急救设施建设专项规划，建设院前急救机构的相关设施。
依明示要求办理
-/
def check_28c4a859cadc_10 : Rule := ⟨"区人民政府", .instruction, "按照本市院前急救设施建设专项规划", "建设院前急救机构的相关设施"⟩
theorem rule_28c4a859cadc_10 (e : Evidence) :
    review check_28c4a859cadc_10 e = .missing ↔ gap check_28c4a859cadc_10 e :=
  gap_iff check_28c4a859cadc_10 e
example : tests check_28c4a859cadc_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十四条（节选）　市、区水务部门应当根据排水与污水处理规划，制定城镇排水与污水处理设施建设计划，
依明示要求办理
-/
def check_efc9d9465cf8_14 : Rule := ⟨"市、区水务部门", .instruction, "根据排水与污水处理规划", "制定城镇排水与污水处理设施建设计划"⟩
theorem rule_efc9d9465cf8_14 (e : Evidence) :
    review check_efc9d9465cf8_14 e = .missing ↔ gap check_efc9d9465cf8_14 e :=
  gap_iff check_efc9d9465cf8_14 e
example : tests check_efc9d9465cf8_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十八条（节选）　中心城区范围内新建、改建、扩建建设项目，应当按照相关规划要求和雨水源头减排建设标准，建设雨水集蓄利用设施。
依明示要求办理
-/
def check_efc9d9465cf8_18 : Rule := ⟨"中心城区范围内新建、改建、扩建建设项目，", .instruction, "按照相关规划要求和雨水源头减排建设标准", "建设雨水集蓄利用设施"⟩
theorem rule_efc9d9465cf8_18 (e : Evidence) :
    review check_efc9d9465cf8_18 e = .missing ↔ gap check_efc9d9465cf8_18 e :=
  gap_iff check_efc9d9465cf8_18 e
example : tests check_efc9d9465cf8_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十五条（节选）　建设住宅项目的，阳台、露台应当按照住宅设计规范，设置污水管道。
依明示要求办理
-/
def check_efc9d9465cf8_25 : Rule := ⟨"建设住宅项目的，阳台、露台", .instruction, "按照住宅设计规范", "设置污水管道"⟩
theorem rule_efc9d9465cf8_25 (e : Evidence) :
    review check_efc9d9465cf8_25 e = .missing ↔ gap check_efc9d9465cf8_25 e :=
  gap_iff check_efc9d9465cf8_25 e
example : tests check_efc9d9465cf8_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第三十五条（节选）　各行业主管部门应当按照各自职责，落实外商投资准入和市场准入负面清单管理制度，
依明示要求办理
-/
def check_508530a13f21_35 : Rule := ⟨"各行业主管部门", .instruction, "按照各自职责", "落实外商投资准入和市场准入负面清单管理制度"⟩
theorem rule_508530a13f21_35 (e : Evidence) :
    review check_508530a13f21_35 e = .missing ↔ gap check_508530a13f21_35 e :=
  gap_iff check_508530a13f21_35 e
example : tests check_508530a13f21_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第十八条（节选）　各行业主管部门应当按照各自职责，落实跨境服务贸易负面清单，
依明示要求办理
-/
def check_3fad0a1087d9_18 : Rule := ⟨"各行业主管部门", .instruction, "按照各自职责", "落实跨境服务贸易负面清单"⟩
theorem rule_3fad0a1087d9_18 (e : Evidence) :
    review check_3fad0a1087d9_18 e = .missing ↔ gap check_3fad0a1087d9_18 e :=
  gap_iff check_3fad0a1087d9_18 e
example : tests check_3fad0a1087d9_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第二十六条（节选）　浦东新区、中国（上海）自由贸易试验区及临港新片区等区域应当根据国家和本市有关规定，制定鼓励类境外专业人员提供专业服务清单，
依明示要求办理
-/
def check_3fad0a1087d9_26 : Rule := ⟨"浦东新区、中国（上海）自由贸易试验区及临港新片区等区域", .instruction, "根据国家和本市有关规定", "制定鼓励类境外专业人员提供专业服务清单"⟩
theorem rule_3fad0a1087d9_26 (e : Evidence) :
    review check_3fad0a1087d9_26 e = .missing ↔ gap check_3fad0a1087d9_26 e :=
  gap_iff check_3fad0a1087d9_26 e
example : tests check_3fad0a1087d9_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第十四条（节选）　市人民政府及其有关部门应当按照国家要求，配合中央金融管理部门深化货币、外汇、债券、股票、期货和衍生品、保险、黄金、票据、信托、股权等金融市场改革，
依明示要求办理
-/
def check_7d11432b70f0_14 : Rule := ⟨"市人民政府及其有关部门", .instruction, "按照国家要求", "配合中央金融管理部门深化货币、外汇、债券、股票、期货和衍生品、保险、黄金、票据、信托、股权等金融市场改革"⟩
theorem rule_7d11432b70f0_14 (e : Evidence) :
    review check_7d11432b70f0_14 e = .missing ↔ gap check_7d11432b70f0_14 e :=
  gap_iff check_7d11432b70f0_14 e
example : tests check_7d11432b70f0_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十八条（节选）　市级责任部门应当按照数据与业务对应的原则，编制本系统、行业公共数据目录，
依明示要求办理
-/
def check_73ae098bb7c2_28 : Rule := ⟨"市级责任部门", .instruction, "按照数据与业务对应的原则", "编制本系统、行业公共数据目录"⟩
theorem rule_73ae098bb7c2_28 (e : Evidence) :
    review check_73ae098bb7c2_28 e = .missing ↔ gap check_73ae098bb7c2_28 e :=
  gap_iff check_73ae098bb7c2_28 e
example : tests check_73ae098bb7c2_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十九条（节选）　市大数据中心应当根据公共数据的通用性、基础性、重要性和数据来源属性等制定公共数据分类规则和标准，明确不同类别公共数据的管理要求，
依明示要求办理
-/
def check_73ae098bb7c2_29 : Rule := ⟨"市大数据中心", .instruction, "根据公共数据的通用性、基础性、重要性和数据来源属性等制定公共数据分类规则和标准", "明确不同类别公共数据的管理要求"⟩
theorem rule_73ae098bb7c2_29 (e : Evidence) :
    review check_73ae098bb7c2_29 e = .missing ↔ gap check_73ae098bb7c2_29 e :=
  gap_iff check_73ae098bb7c2_29 e
example : tests check_73ae098bb7c2_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第六十四条（节选）　市、区人民政府应当根据本市产业功能布局，推动园区整体数字化转型，
根据实际情况办理
-/
def check_73ae098bb7c2_64 : Rule := ⟨"市、区人民政府", .circumstance, "根据本市产业功能布局", "推动园区整体数字化转型"⟩
theorem rule_73ae098bb7c2_64 (e : Evidence) :
    review check_73ae098bb7c2_64 e = .missing ↔ gap check_73ae098bb7c2_64 e :=
  gap_iff check_73ae098bb7c2_64 e
example : tests check_73ae098bb7c2_64 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十七条（节选）　景区（点）经营者应当根据旅游安全及服务质量等要求，确定旅游接待承载力，
依明示要求办理
-/
def check_e522a675232f_57 : Rule := ⟨"景区（点）经营者", .instruction, "根据旅游安全及服务质量等要求", "确定旅游接待承载力"⟩
theorem rule_e522a675232f_57 (e : Evidence) :
    review check_e522a675232f_57 e = .missing ↔ gap check_e522a675232f_57 e :=
  gap_iff check_e522a675232f_57 e
example : tests check_e522a675232f_57 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第六十一条（节选）　市人民政府应当结合本市实际情况，遵循促进发展、适度监管的原则，
结合特定情况办理
-/
def check_e522a675232f_61 : Rule := ⟨"市人民政府", .consider, "结合本市实际情况", "遵循促进发展、适度监管的原则"⟩
theorem rule_e522a675232f_61 (e : Evidence) :
    review check_e522a675232f_61 e = .missing ↔ gap check_e522a675232f_61 e :=
  gap_iff check_e522a675232f_61 e
example : tests check_e522a675232f_61 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十二条（节选）　工会、共青团、妇联等组织应当结合各自工作对象的特点，组织开展多种形式的无废城市宣传。
结合特定情况办理
-/
def check_041a6a6c507b_42 : Rule := ⟨"工会、共青团、妇联等组织", .consider, "结合各自工作对象的特点", "组织开展多种形式的无废城市宣传"⟩
theorem rule_041a6a6c507b_42 (e : Evidence) :
    review check_041a6a6c507b_42 e = .missing ↔ gap check_041a6a6c507b_42 e :=
  gap_iff check_041a6a6c507b_42 e
example : tests check_041a6a6c507b_42 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十八条（节选）　旅馆、酒店等应当按照无障碍设施工程建设标准，逐步配置一定比例的无障碍客房。
依明示要求办理
-/
def check_8ffd735b1987_28 : Rule := ⟨"旅馆、酒店等", .instruction, "按照无障碍设施工程建设标准", "逐步配置一定比例的无障碍客房"⟩
theorem rule_8ffd735b1987_28 (e : Evidence) :
    review check_8ffd735b1987_28 e = .missing ↔ gap check_8ffd735b1987_28 e :=
  gap_iff check_8ffd735b1987_28 e
example : tests check_8ffd735b1987_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十五条（节选）　区、乡镇人民政府和街道办事处应当根据本辖区的实际情况，组织编制无障碍环境信息指南。
根据实际情况办理
-/
def check_8ffd735b1987_45 : Rule := ⟨"区、乡镇人民政府和街道办事处", .circumstance, "根据本辖区的实际情况", "组织编制无障碍环境信息指南"⟩
theorem rule_8ffd735b1987_45 (e : Evidence) :
    review check_8ffd735b1987_45 e = .missing ↔ gap check_8ffd735b1987_45 e :=
  gap_iff check_8ffd735b1987_45 e
example : tests check_8ffd735b1987_45 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十九条（节选）　广播、电视、报刊、网站等应当按照有关规定，开展无障碍环境建设公益宣传。
依明示要求办理
-/
def check_8ffd735b1987_59 : Rule := ⟨"广播、电视、报刊、网站等", .instruction, "按照有关规定", "开展无障碍环境建设公益宣传"⟩
theorem rule_8ffd735b1987_59 (e : Evidence) :
    review check_8ffd735b1987_59 e = .missing ↔ gap check_8ffd735b1987_59 e :=
  gap_iff check_8ffd735b1987_59 e
example : tests check_8ffd735b1987_59 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第五条（节选）　公安、交通、卫生健康、应急管理、绿化市容等部门和单位应当按照各自分工，做好服务办好进口博览会的相关工作。
依明示要求办理
-/
def check_ef47906d77e0_5 : Rule := ⟨"公安、交通、卫生健康、应急管理、绿化市容等部门和单位", .instruction, "按照各自分工", "做好服务办好进口博览会的相关工作"⟩
theorem rule_ef47906d77e0_5 (e : Evidence) :
    review check_ef47906d77e0_5 e = .missing ↔ gap check_ef47906d77e0_5 e :=
  gap_iff check_ef47906d77e0_5 e
example : tests check_ef47906d77e0_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第十条（节选）　市有关部门和各区人民政府应当根据各自任务分工，做好相关行业、区域的采购商组织、采购对接等工作，
依明示要求办理
-/
def check_ef47906d77e0_10 : Rule := ⟨"市有关部门和各区人民政府", .instruction, "根据各自任务分工", "做好相关行业、区域的采购商组织、采购对接等工作"⟩
theorem rule_ef47906d77e0_10 (e : Evidence) :
    review check_ef47906d77e0_10 e = .missing ↔ gap check_ef47906d77e0_10 e :=
  gap_iff check_ef47906d77e0_10 e
example : tests check_ef47906d77e0_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十六条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定，确定本单位归档范围和档案保管期限。
依明示要求办理
-/
def check_d5645e67f5b6_16 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .instruction, "按照国家有关规定", "确定本单位归档范围和档案保管期限"⟩
theorem rule_d5645e67f5b6_16 (e : Evidence) :
    review check_d5645e67f5b6_16 e = .missing ↔ gap check_d5645e67f5b6_16 e :=
  gap_iff check_d5645e67f5b6_16 e
example : tests check_d5645e67f5b6_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十六条（节选）　育龄夫妻应当根据医师的医学意见，采取相应的措施。
根据实际情况办理
-/
def check_014077948906_26 : Rule := ⟨"育龄夫妻", .circumstance, "根据医师的医学意见", "采取相应的措施"⟩
theorem rule_014077948906_26 (e : Evidence) :
    review check_014077948906_26 e = .missing ↔ gap check_014077948906_26 e :=
  gap_iff check_014077948906_26 e
example : tests check_014077948906_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第三十六条（节选）　医疗保健机构应当根据检查情况，提出医学意见。
根据实际情况办理
-/
def check_014077948906_36 : Rule := ⟨"医疗保健机构", .circumstance, "根据检查情况", "提出医学意见"⟩
theorem rule_014077948906_36 (e : Evidence) :
    review check_014077948906_36 e = .missing ↔ gap check_014077948906_36 e :=
  gap_iff check_014077948906_36 e
example : tests check_014077948906_36 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第五条（节选）　发展改革、应急管理、水务（海洋）、交通、财政、经济信息化、教育、科技、规划资源、生态环境、住房城乡建设管理、农业农村、文化旅游、数据等部门应当按照各自职责，共同做好气象相关工作。
依明示要求办理
-/
def check_3d1bc764b829_5 : Rule := ⟨"发展改革、应急管理、水务（海洋）、交通、财政、经济信息化、教育、科技、规划资源、生态环境、住房城乡建设管理、农业农村、文化旅游、数据等部门", .instruction, "按照各自职责", "共同做好气象相关工作"⟩
theorem rule_3d1bc764b829_5 (e : Evidence) :
    review check_3d1bc764b829_5 e = .missing ↔ gap check_3d1bc764b829_5 e :=
  gap_iff check_3d1bc764b829_5 e
example : tests check_3d1bc764b829_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十一条（节选）　发生突发事件，气象主管机构应当根据有关应急预案的要求，组织开展现场气象跟踪监测、预报，
依明示要求办理
-/
def check_3d1bc764b829_21 : Rule := ⟨"发生突发事件，气象主管机构", .instruction, "根据有关应急预案的要求", "组织开展现场气象跟踪监测、预报"⟩
theorem rule_3d1bc764b829_21 (e : Evidence) :
    review check_3d1bc764b829_21 e = .missing ↔ gap check_3d1bc764b829_21 e :=
  gap_iff check_3d1bc764b829_21 e
example : tests check_3d1bc764b829_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第十三条（节选）　搜救中心、搜救分中心及搜救中心成员单位应当根据不同水域特点，完善水上搜救通信服务网络，
根据实际情况办理
-/
def check_c2f81e80b2e6_13 : Rule := ⟨"搜救中心、搜救分中心及搜救中心成员单位", .circumstance, "根据不同水域特点", "完善水上搜救通信服务网络"⟩
theorem rule_c2f81e80b2e6_13 (e : Evidence) :
    review check_c2f81e80b2e6_13 e = .missing ↔ gap check_c2f81e80b2e6_13 e :=
  gap_iff check_c2f81e80b2e6_13 e
example : tests check_c2f81e80b2e6_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十四条（节选）　相关单位应当按照国家工程建设消防技术标准，配置火灾自动报警系统、固定灭火系统和防排烟系统等消防设施，
依明示要求办理
-/
def check_7fa2c991aff9_24 : Rule := ⟨"相关单位", .instruction, "按照国家工程建设消防技术标准", "配置火灾自动报警系统、固定灭火系统和防排烟系统等消防设施"⟩
theorem rule_7fa2c991aff9_24 (e : Evidence) :
    review check_7fa2c991aff9_24 e = .missing ↔ gap check_7fa2c991aff9_24 e :=
  gap_iff check_7fa2c991aff9_24 e
example : tests check_7fa2c991aff9_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十条（节选）　市、区住房城乡建设管理部门应当按照本市建设工程质量安全监督管理的职责分工，开展建设工程消防设计审查、验收。
依明示要求办理
-/
def check_7fa2c991aff9_30 : Rule := ⟨"市、区住房城乡建设管理部门", .instruction, "按照本市建设工程质量安全监督管理的职责分工", "开展建设工程消防设计审查、验收"⟩
theorem rule_7fa2c991aff9_30 (e : Evidence) :
    review check_7fa2c991aff9_30 e = .missing ↔ gap check_7fa2c991aff9_30 e :=
  gap_iff check_7fa2c991aff9_30 e
example : tests check_7fa2c991aff9_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十一条（节选）　有关部门应当按照个人信息、商业秘密和社会公共利益保护等方面法律法规的规定，保护数据信息的安全。
依明示要求办理
-/
def check_998b11a0c8b4_41 : Rule := ⟨"有关部门", .instruction, "按照个人信息、商业秘密和社会公共利益保护等方面法律法规的规定", "保护数据信息的安全"⟩
theorem rule_998b11a0c8b4_41 (e : Evidence) :
    review check_998b11a0c8b4_41 e = .missing ↔ gap check_998b11a0c8b4_41 e :=
  gap_iff check_998b11a0c8b4_41 e
example : tests check_998b11a0c8b4_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第十九条（节选）　市住房城乡建设、绿化市容等行政管理部门在组织编制道路照明、景观照明等城市照明相关规划时，应当根据本市经济社会发展水平以及生态环境保护、交通安全和提升城市品质等需要，明确分区域亮度管理措施，
根据实际情况办理
-/
def check_5065a928fc91_19 : Rule := ⟨"市住房城乡建设、绿化市容等行政管理部门在组织编制道路照明、景观照明等城市照明相关规划时，", .circumstance, "根据本市经济社会发展水平以及生态环境保护、交通安全和提升城市品质等需要", "明确分区域亮度管理措施"⟩
theorem rule_5065a928fc91_19 (e : Evidence) :
    review check_5065a928fc91_19 e = .missing ↔ gap check_5065a928fc91_19 e :=
  gap_iff check_5065a928fc91_19 e
example : tests check_5065a928fc91_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十七条（节选）　本市住房城乡建设、绿化市容等行政管理部门应当依据城市照明相关规划和节能计划，完善城市照明智能控制网络，
依明示要求办理
-/
def check_5065a928fc91_27 : Rule := ⟨"本市住房城乡建设、绿化市容等行政管理部门", .instruction, "依据城市照明相关规划和节能计划", "完善城市照明智能控制网络"⟩
theorem rule_5065a928fc91_27 (e : Evidence) :
    review check_5065a928fc91_27 e = .missing ↔ gap check_5065a928fc91_27 e :=
  gap_iff check_5065a928fc91_27 e
example : tests check_5065a928fc91_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第八条（节选）　各区人民政府应当按照本区生活垃圾处置总量控制计划，落实生活垃圾减量和资源化利用措施。
依明示要求办理
-/
def check_247de5fb2342_8 : Rule := ⟨"各区人民政府", .instruction, "按照本区生活垃圾处置总量控制计划", "落实生活垃圾减量和资源化利用措施"⟩
theorem rule_247de5fb2342_8 (e : Evidence) :
    review check_247de5fb2342_8 e = .missing ↔ gap check_247de5fb2342_8 e :=
  gap_iff check_247de5fb2342_8 e
example : tests check_247de5fb2342_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十三条（节选）　市、区绿化市容部门应当根据生活垃圾处理设施专项规划，制定生活垃圾处理设施年度建设计划并组织实施。
依明示要求办理
-/
def check_247de5fb2342_13 : Rule := ⟨"市、区绿化市容部门", .instruction, "根据生活垃圾处理设施专项规划", "制定生活垃圾处理设施年度建设计划并组织实施"⟩
theorem rule_247de5fb2342_13 (e : Evidence) :
    review check_247de5fb2342_13 e = .missing ↔ gap check_247de5fb2342_13 e :=
  gap_iff check_247de5fb2342_13 e
example : tests check_247de5fb2342_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第十八条（节选）　市、区市场监管部门应当按照国家和本市有关法律、法规的规定，做好产品包装物减量的监督管理工作。
依明示要求办理
-/
def check_247de5fb2342_18 : Rule := ⟨"市、区市场监管部门", .instruction, "按照国家和本市有关法律、法规的规定", "做好产品包装物减量的监督管理工作"⟩
theorem rule_247de5fb2342_18 (e : Evidence) :
    review check_247de5fb2342_18 e = .missing ↔ gap check_247de5fb2342_18 e :=
  gap_iff check_247de5fb2342_18 e
example : tests check_247de5fb2342_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十一条（节选）　政府采购应当按照规定，优先采购可循环利用的产品。
依明示要求办理
-/
def check_247de5fb2342_21 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用的产品"⟩
theorem rule_247de5fb2342_21 (e : Evidence) :
    review check_247de5fb2342_21 e = .missing ↔ gap check_247de5fb2342_21 e :=
  gap_iff check_247de5fb2342_21 e
example : tests check_247de5fb2342_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第十五条（节选）　社区公共文化设施应当根据老年人、未成年人和残疾人等群体的特殊需求，提供有针对性的公共文化服务。
根据实际情况办理
-/
def check_4634fbdddd88_15 : Rule := ⟨"社区公共文化设施", .circumstance, "根据老年人、未成年人和残疾人等群体的特殊需求", "提供有针对性的公共文化服务"⟩
theorem rule_4634fbdddd88_15 (e : Evidence) :
    review check_4634fbdddd88_15 e = .missing ↔ gap check_4634fbdddd88_15 e :=
  gap_iff check_4634fbdddd88_15 e
example : tests check_4634fbdddd88_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十一条（节选）　市农业农村、林业部门应当根据国家部署和本市实际需要，组织开展种质资源普查，
根据实际情况办理
-/
def check_9e25e61ea8fc_11 : Rule := ⟨"市农业农村、林业部门", .circumstance, "根据国家部署和本市实际需要", "组织开展种质资源普查"⟩
theorem rule_9e25e61ea8fc_11 (e : Evidence) :
    review check_9e25e61ea8fc_11 e = .missing ↔ gap check_9e25e61ea8fc_11 e :=
  gap_iff check_9e25e61ea8fc_11 e
example : tests check_9e25e61ea8fc_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当结合各自工作对象的特点，组织开展形式多样的科普活动。
结合特定情况办理
-/
def check_0001d21d3106_16 : Rule := ⟨"工会、共产主义青年团、妇女联合会等人民团体", .consider, "结合各自工作对象的特点", "组织开展形式多样的科普活动"⟩
theorem rule_0001d21d3106_16 (e : Evidence) :
    review check_0001d21d3106_16 e = .missing ↔ gap check_0001d21d3106_16 e :=
  gap_iff check_0001d21d3106_16 e
example : tests check_0001d21d3106_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二十七条（节选）　市人民政府应当根据本市经济社会发展水平，制定公办职业学校学生人均经费基本支出标准。
根据实际情况办理
-/
def check_e2b9ecad8a81_27 : Rule := ⟨"市人民政府", .circumstance, "根据本市经济社会发展水平", "制定公办职业学校学生人均经费基本支出标准"⟩
theorem rule_e2b9ecad8a81_27 (e : Evidence) :
    review check_e2b9ecad8a81_27 e = .missing ↔ gap check_e2b9ecad8a81_27 e :=
  gap_iff check_e2b9ecad8a81_27 e
example : tests check_e2b9ecad8a81_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第三条（节选）　本市航道的规划、建设、养护和保护，应当根据经济社会发展和国防建设的需要，遵循综合利用和保护水资源、保护生态环境的原则，
根据实际情况办理
-/
def check_3b2b686147cd_3 : Rule := ⟨"本市航道的规划、建设、养护和保护，", .circumstance, "根据经济社会发展和国防建设的需要", "遵循综合利用和保护水资源、保护生态环境的原则"⟩
theorem rule_3b2b686147cd_3 (e : Evidence) :
    review check_3b2b686147cd_3 e = .missing ↔ gap check_3b2b686147cd_3 e :=
  gap_iff check_3b2b686147cd_3 e
example : tests check_3b2b686147cd_3 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第六条（节选）　船舶及有关作业单位、个人应当按照国家和本市的有关要求，建立健全船舶污染防治责任制度，
依明示要求办理
-/
def check_9a97b3fe4cc8_6 : Rule := ⟨"船舶及有关作业单位、个人", .instruction, "按照国家和本市的有关要求", "建立健全船舶污染防治责任制度"⟩
theorem rule_9a97b3fe4cc8_6 (e : Evidence) :
    review check_9a97b3fe4cc8_6 e = .missing ↔ gap check_9a97b3fe4cc8_6 e :=
  gap_iff check_9a97b3fe4cc8_6 e
example : tests check_9a97b3fe4cc8_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十三条（节选）　船舶污染防治主管部门、生态环境部门应当按照各自职责，加强对水上和岸上船舶修造及其有关作业活动的监督检查，
依明示要求办理
-/
def check_9a97b3fe4cc8_33 : Rule := ⟨"船舶污染防治主管部门、生态环境部门", .instruction, "按照各自职责", "加强对水上和岸上船舶修造及其有关作业活动的监督检查"⟩
theorem rule_9a97b3fe4cc8_33 (e : Evidence) :
    review check_9a97b3fe4cc8_33 e = .missing ↔ gap check_9a97b3fe4cc8_33 e :=
  gap_iff check_9a97b3fe4cc8_33 e
example : tests check_9a97b3fe4cc8_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十六条（节选）　港口、码头、装卸站、水上服务区以及从事船舶修造、拆解、打捞等作业活动的单位应当按照规定，制定防治船舶及其有关作业活动污染环境的应急预案，
依明示要求办理
-/
def check_9a97b3fe4cc8_36 : Rule := ⟨"港口、码头、装卸站、水上服务区以及从事船舶修造、拆解、打捞等作业活动的单位", .instruction, "按照规定", "制定防治船舶及其有关作业活动污染环境的应急预案"⟩
theorem rule_9a97b3fe4cc8_36 (e : Evidence) :
    review check_9a97b3fe4cc8_36 e = .missing ↔ gap check_9a97b3fe4cc8_36 e :=
  gap_iff check_9a97b3fe4cc8_36 e
example : tests check_9a97b3fe4cc8_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第六条（节选）　区人民政府应当根据街道面积、人口规模等实际情况和工作需要，合理配置街道办事处的行政编制和事业编制。
根据实际情况办理
-/
def check_bc3d8a37042e_6 : Rule := ⟨"区人民政府", .circumstance, "根据街道面积、人口规模等实际情况和工作需要", "合理配置街道办事处的行政编制和事业编制"⟩
theorem rule_bc3d8a37042e_6 (e : Evidence) :
    review check_bc3d8a37042e_6 e = .missing ↔ gap check_bc3d8a37042e_6 e :=
  gap_iff check_bc3d8a37042e_6 e
example : tests check_bc3d8a37042e_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十五条（节选）　城市快速路（含高架道路，下同）、隧道、桥梁等道路应当按照科学、安全、畅通的原则，设置限速标志、标线。
依明示要求办理
-/
def check_6554fedcb342_15 : Rule := ⟨"城市快速路（含高架道路，下同）、隧道、桥梁等道路", .instruction, "按照科学、安全、畅通的原则", "设置限速标志、标线"⟩
theorem rule_6554fedcb342_15 (e : Evidence) :
    review check_6554fedcb342_15 e = .missing ↔ gap check_6554fedcb342_15 e :=
  gap_iff check_6554fedcb342_15 e
example : tests check_6554fedcb342_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十八条（节选）　新建轨道交通站点、公共汽（电）车站点，应当按照规划要求，配套建设机动车和非机动车停车设施。
依明示要求办理
-/
def check_6554fedcb342_18 : Rule := ⟨"新建轨道交通站点、公共汽（电）车站点，", .instruction, "按照规划要求", "配套建设机动车和非机动车停车设施"⟩
theorem rule_6554fedcb342_18 (e : Evidence) :
    review check_6554fedcb342_18 e = .missing ↔ gap check_6554fedcb342_18 e :=
  gap_iff check_6554fedcb342_18 e
example : tests check_6554fedcb342_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第四条（节选）　市人民政府以及沿线区、镇人民政府应当按照各自职责，加强保障铁路安全的教育，
依明示要求办理
-/
def check_3e5067337c17_4 : Rule := ⟨"市人民政府以及沿线区、镇人民政府", .instruction, "按照各自职责", "加强保障铁路安全的教育"⟩
theorem rule_3e5067337c17_4 (e : Evidence) :
    review check_3e5067337c17_4 e = .missing ↔ gap check_3e5067337c17_4 e :=
  gap_iff check_3e5067337c17_4 e
example : tests check_3e5067337c17_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十四条（节选）　各级防汛指挥机构、有防汛任务的部门和单位应当按照防汛预案的规定，定期组织应急演练和评估。
依明示要求办理
-/
def check_80cb2a349fed_14 : Rule := ⟨"各级防汛指挥机构、有防汛任务的部门和单位", .instruction, "按照防汛预案的规定", "定期组织应急演练和评估"⟩
theorem rule_80cb2a349fed_14 (e : Evidence) :
    review check_80cb2a349fed_14 e = .missing ↔ gap check_80cb2a349fed_14 e :=
  gap_iff check_80cb2a349fed_14 e
example : tests check_80cb2a349fed_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十六条（节选）　水行政主管部门、乡镇人民政府应当按照防汛专项规划，制定防汛工程设施建设的年度计划。
依明示要求办理
-/
def check_80cb2a349fed_16 : Rule := ⟨"水行政主管部门、乡镇人民政府", .instruction, "按照防汛专项规划", "制定防汛工程设施建设的年度计划"⟩
theorem rule_80cb2a349fed_16 (e : Evidence) :
    review check_80cb2a349fed_16 e = .missing ↔ gap check_80cb2a349fed_16 e :=
  gap_iff check_80cb2a349fed_16 e
example : tests check_80cb2a349fed_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十五条（节选）　台风、暴雨、高潮、洪水灾害发生后，防汛指挥机构应当按照国家统计部门的要求，核实和统计所管辖范围的受灾情况，
依明示要求办理
-/
def check_80cb2a349fed_45 : Rule := ⟨"台风、暴雨、高潮、洪水灾害发生后，防汛指挥机构", .instruction, "按照国家统计部门的要求", "核实和统计所管辖范围的受灾情况"⟩
theorem rule_80cb2a349fed_45 (e : Evidence) :
    review check_80cb2a349fed_45 e = .missing ↔ gap check_80cb2a349fed_45 e :=
  gap_iff check_80cb2a349fed_45 e
example : tests check_80cb2a349fed_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第五条（节选）　区、县人民政府应当根据本行政区域内非物质文化遗产保护工作的实际需要，建立和完善保护机构，
根据实际情况办理
-/
def check_866ab8169fa6_5 : Rule := ⟨"区、县人民政府", .circumstance, "根据本行政区域内非物质文化遗产保护工作的实际需要", "建立和完善保护机构"⟩
theorem rule_866ab8169fa6_5 (e : Evidence) :
    review check_866ab8169fa6_5 e = .missing ↔ gap check_866ab8169fa6_5 e :=
  gap_iff check_866ab8169fa6_5 e
example : tests check_866ab8169fa6_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第五条（节选）　区人民政府应当依照国家和本市有关规定，明确乡镇人民政府和街道办事处的食品安全管理职责，
依明示要求办理
-/
def check_aabc3adf7d85_5 : Rule := ⟨"区人民政府", .instruction, "依照国家和本市有关规定", "明确乡镇人民政府和街道办事处的食品安全管理职责"⟩
theorem rule_aabc3adf7d85_5 (e : Evidence) :
    review check_aabc3adf7d85_5 e = .missing ↔ gap check_aabc3adf7d85_5 e :=
  gap_iff check_aabc3adf7d85_5 e
example : tests check_aabc3adf7d85_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第十七条（节选）　市市场监督管理、农业农村、卫生健康等部门和食品安全风险评估专家委员会及其技术机构应当按照科学、客观、及时、公开的原则，组织食品生产经营者、食品检验机构、认证机构、有关行业组织、消费者权益保护委员会以及新闻媒体等，
依明示要求办理
-/
def check_aabc3adf7d85_17 : Rule := ⟨"市市场监督管理、农业农村、卫生健康等部门和食品安全风险评估专家委员会及其技术机构", .instruction, "按照科学、客观、及时、公开的原则", "组织食品生产经营者、食品检验机构、认证机构、有关行业组织、消费者权益保护委员会以及新闻媒体等"⟩
theorem rule_aabc3adf7d85_17 (e : Evidence) :
    review check_aabc3adf7d85_17 e = .missing ↔ gap check_aabc3adf7d85_17 e :=
  gap_iff check_aabc3adf7d85_17 e
example : tests check_aabc3adf7d85_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十七条（节选）　产生餐厨废弃油脂和餐厨垃圾的食品生产经营者以及从事餐厨废弃油脂和餐厨垃圾收运和处置活动的单位应当按照国家和本市有关法律、法规、规章的规定，收集、处置餐厨废弃油脂和餐厨垃圾。
依明示要求办理
-/
def check_aabc3adf7d85_47 : Rule := ⟨"产生餐厨废弃油脂和餐厨垃圾的食品生产经营者以及从事餐厨废弃油脂和餐厨垃圾收运和处置活动的单位", .instruction, "按照国家和本市有关法律、法规、规章的规定", "收集、处置餐厨废弃油脂和餐厨垃圾"⟩
theorem rule_aabc3adf7d85_47 (e : Evidence) :
    review check_aabc3adf7d85_47 e = .missing ↔ gap check_aabc3adf7d85_47 e :=
  gap_iff check_aabc3adf7d85_47 e
example : tests check_aabc3adf7d85_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十七条（节选）　市、区人民政府应当按照国家有关规定，组织本级市场监督管理、农业农村等部门制定本行政区域的食品安全年度监督管理计划，
依明示要求办理
-/
def check_aabc3adf7d85_77 : Rule := ⟨"市、区人民政府", .instruction, "按照国家有关规定", "组织本级市场监督管理、农业农村等部门制定本行政区域的食品安全年度监督管理计划"⟩
theorem rule_aabc3adf7d85_77 (e : Evidence) :
    review check_aabc3adf7d85_77 e = .missing ↔ gap check_aabc3adf7d85_77 e :=
  gap_iff check_aabc3adf7d85_77 e
example : tests check_aabc3adf7d85_77 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十条（节选）　市财政、教育、国有资产监督等部门应当根据有关规定和高等教育发展需求，完善政府采购和国有资产管理制度，
根据实际情况办理
-/
def check_5afeaa5b644d_30 : Rule := ⟨"市财政、教育、国有资产监督等部门", .circumstance, "根据有关规定和高等教育发展需求", "完善政府采购和国有资产管理制度"⟩
theorem rule_5afeaa5b644d_30 (e : Evidence) :
    review check_5afeaa5b644d_30 e = .missing ↔ gap check_5afeaa5b644d_30 e :=
  gap_iff check_5afeaa5b644d_30 e
example : tests check_5afeaa5b644d_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第三十七条（节选）　市规划国土资源、发展改革等部门应当根据国家和本市高等教育规划，科学安排高等教育发展用地，
依明示要求办理
-/
def check_5afeaa5b644d_37 : Rule := ⟨"市规划国土资源、发展改革等部门", .instruction, "根据国家和本市高等教育规划", "科学安排高等教育发展用地"⟩
theorem rule_5afeaa5b644d_37 (e : Evidence) :
    review check_5afeaa5b644d_37 e = .missing ↔ gap check_5afeaa5b644d_37 e :=
  gap_iff check_5afeaa5b644d_37 e
example : tests check_5afeaa5b644d_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第四十四条（节选）　在滨水公共空间内进行大型群众性活动的，组织方应当按照国家和本市有关规定，制定安全工作方案，
依明示要求办理
-/
def check_4eb9d9312d05_44 : Rule := ⟨"在滨水公共空间内进行大型群众性活动的，组织方", .instruction, "按照国家和本市有关规定", "制定安全工作方案"⟩
theorem rule_4eb9d9312d05_44 (e : Evidence) :
    review check_4eb9d9312d05_44 e = .missing ↔ gap check_4eb9d9312d05_44 e :=
  gap_iff check_4eb9d9312d05_44 e
example : tests check_4eb9d9312d05_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
