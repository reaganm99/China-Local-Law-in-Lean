import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第五条（节选）　各级劳动和社会保障、人事行政主管部门应当积极开展公共就业服务，促进发展多种类型职业介绍机构，规范人力资源市场秩序和优化运行机制，培育和发展人力资源市场，促进人力资源有序流动和合理配置。
并列五项任务
-/
def check_114b03176ccc_5 : Rule := ⟨"各级劳动和社会保障、人事行政主管部门", "积极开展公共就业服务", "促进发展多种类型职业介绍机构", ["规范人力资源市场秩序和优化运行机制", "培育和发展人力资源市场", "促进人力资源有序流动和合理配置"]⟩
theorem rule_114b03176ccc_5 (x : Record) :
    review check_114b03176ccc_5 x = .missing ↔ gap check_114b03176ccc_5 x :=
  missing_iff check_114b03176ccc_5 x
example : tests check_114b03176ccc_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十四条（节选）　市人民政府及其有关部门应当建立健全数据安全和隐私保护制度，加强公共数据和个人信息的安全管理。
并列两项任务
-/
def check_bdab6769688f_14 : Rule := ⟨"市人民政府及其有关部门", "建立健全数据安全和隐私保护制度", "加强公共数据和个人信息的安全管理", []⟩
theorem rule_bdab6769688f_14 (x : Record) :
    review check_bdab6769688f_14 x = .missing ↔ gap check_bdab6769688f_14 x :=
  missing_iff check_bdab6769688f_14 x
example : tests check_bdab6769688f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十六条（节选）　市、旗县区人民政府及其有关部门应当建立财政科技投入稳定支持机制，强化企业在科技创新决策、研发投入、科研组织、成果转化等方面的主体地位，推进产学研协同创新，培育核心技术能力突出、集成创新能力强的科技型中小企业、高新技术企业、瞪羚企业、自治区科技标杆企业和科技上市企业。
并列四项任务
-/
def check_bdab6769688f_16 : Rule := ⟨"市、旗县区人民政府及其有关部门", "建立财政科技投入稳定支持机制", "强化企业在科技创新决策、研发投入、科研组织、成果转化等方面的主体地位", ["推进产学研协同创新", "培育核心技术能力突出、集成创新能力强的科技型中小企业、高新技术企业、瞪羚企业、自治区科技标杆企业和科技上市企业"]⟩
theorem rule_bdab6769688f_16 (x : Record) :
    review check_bdab6769688f_16 x = .missing ↔ gap check_bdab6769688f_16 x :=
  missing_iff check_bdab6769688f_16 x
example : tests check_bdab6769688f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十五条（节选）　市、旗县区人民政府及其有关部门应当制定完善相关措施，支持和引导企业文化建设。
并列两项任务
-/
def check_bdab6769688f_45 : Rule := ⟨"市、旗县区人民政府及其有关部门", "制定完善相关措施", "支持和引导企业文化建设", []⟩
theorem rule_bdab6769688f_45 (x : Record) :
    review check_bdab6769688f_45 x = .missing ↔ gap check_bdab6769688f_45 x :=
  missing_iff check_bdab6769688f_45 x
example : tests check_bdab6769688f_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四条（节选）　市、旗县区人民政府城乡规划主管部门应当建立地理空间数据库，促进各有关行政主管部门之间的信息共享，保障城乡规划的科学制定、有效实施。
并列三项任务
-/
def check_4bcc27febdad_4 : Rule := ⟨"市、旗县区人民政府城乡规划主管部门", "建立地理空间数据库", "促进各有关行政主管部门之间的信息共享", ["保障城乡规划的科学制定、有效实施"]⟩
theorem rule_4bcc27febdad_4 (x : Record) :
    review check_4bcc27febdad_4 x = .missing ↔ gap check_4bcc27febdad_4 x :=
  missing_iff check_4bcc27febdad_4 x
example : tests check_4bcc27febdad_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十二条（节选）　市、旗县区人民政府及其有关部门应当采取措施推动在历史文化街区、历史地段内合理增设公共开放空间，加大市政基础设施和公共服务设施供给。
并列两项任务
-/
def check_ece0151f5db6_32 : Rule := ⟨"市、旗县区人民政府及其有关部门", "采取措施推动在历史文化街区、历史地段内合理增设公共开放空间", "加大市政基础设施和公共服务设施供给", []⟩
theorem rule_ece0151f5db6_32 (x : Record) :
    review check_ece0151f5db6_32 x = .missing ↔ gap check_ece0151f5db6_32 x :=
  missing_iff check_ece0151f5db6_32 x
example : tests check_ece0151f5db6_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十五条（节选）　市、旗县区人民政府住房和城乡建设主管部门及其他有关部门应当加强城市更新项目质量安全监管，监督落实质量安全责任。
并列两项任务
-/
def check_ece0151f5db6_35 : Rule := ⟨"市、旗县区人民政府住房和城乡建设主管部门及其他有关部门", "加强城市更新项目质量安全监管", "监督落实质量安全责任", []⟩
theorem rule_ece0151f5db6_35 (x : Record) :
    review check_ece0151f5db6_35 x = .missing ↔ gap check_ece0151f5db6_35 x :=
  missing_iff check_ece0151f5db6_35 x
example : tests check_ece0151f5db6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位及其他组织应当采取措施，完善制度，保障妇女在政治、文化教育、劳动和社会保障、财产、人身和婚姻家庭等方面享有同男子平等的权利。
并列三项任务
-/
def check_a0e9d924ed5c_9 : Rule := ⟨"国家机关、社会团体、企业事业单位及其他组织", "采取措施", "完善制度", ["保障妇女在政治、文化教育、劳动和社会保障、财产、人身和婚姻家庭等方面享有同男子平等的权利"]⟩
theorem rule_a0e9d924ed5c_9 (x : Record) :
    review check_a0e9d924ed5c_9 x = .missing ↔ gap check_a0e9d924ed5c_9 x :=
  missing_iff check_a0e9d924ed5c_9 x
example : tests check_a0e9d924ed5c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位应当加强对妇女干部的培训，保障妇女干部接受培训的机会，提高妇女干部政治文化素质和决策管理能力。
并列三项任务
-/
def check_a0e9d924ed5c_13 : Rule := ⟨"国家机关、社会团体、企业事业单位", "加强对妇女干部的培训", "保障妇女干部接受培训的机会", ["提高妇女干部政治文化素质和决策管理能力"]⟩
theorem rule_a0e9d924ed5c_13 (x : Record) :
    review check_a0e9d924ed5c_13 x = .missing ↔ gap check_a0e9d924ed5c_13 x :=
  missing_iff check_a0e9d924ed5c_13 x
example : tests check_a0e9d924ed5c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第十八条（节选）　各级人民政府、学校应当采取有效措施，做好在学习和生活中遇到困难的女学生的救助工作。
并列两项任务
-/
def check_a0e9d924ed5c_18 : Rule := ⟨"各级人民政府、学校", "采取有效措施", "做好在学习和生活中遇到困难的女学生的救助工作", []⟩
theorem rule_a0e9d924ed5c_18 (x : Record) :
    review check_a0e9d924ed5c_18 x = .missing ↔ gap check_a0e9d924ed5c_18 x :=
  missing_iff check_a0e9d924ed5c_18 x
example : tests check_a0e9d924ed5c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第八条（节选）　市、旗县区人民政府城市管理、农牧、住房和城乡建设、生态环境、公安机关交通管理等部门应当加强对主次干道、背街小巷、农贸市场周边、校园周边、城乡结合部、农村牧区等区域的管理，加强农村公共服务体系建设；
并列两项任务
-/
def check_c2caa68dc84c_8 : Rule := ⟨"市、旗县区人民政府城市管理、农牧、住房和城乡建设、生态环境、公安机关交通管理等部门", "加强对主次干道、背街小巷、农贸市场周边、校园周边、城乡结合部、农村牧区等区域的管理", "加强农村公共服务体系建设", []⟩
theorem rule_c2caa68dc84c_8 (x : Record) :
    review check_c2caa68dc84c_8 x = .missing ↔ gap check_c2caa68dc84c_8 x :=
  missing_iff check_c2caa68dc84c_8 x
example : tests check_c2caa68dc84c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第九条（节选）　市、旗县区人民政府公安机关交通管理、城市管理部门应当加强城乡交通秩序管理，加强对互联网租赁车辆（共享车辆）的规范管理。
并列两项任务
-/
def check_c2caa68dc84c_9 : Rule := ⟨"市、旗县区人民政府公安机关交通管理、城市管理部门", "加强城乡交通秩序管理", "加强对互联网租赁车辆（共享车辆）的规范管理", []⟩
theorem rule_c2caa68dc84c_9 (x : Record) :
    review check_c2caa68dc84c_9 x = .missing ↔ gap check_c2caa68dc84c_9 x :=
  missing_iff check_c2caa68dc84c_9 x
example : tests check_c2caa68dc84c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十三条（节选）　市、旗县区人民政府住房和城乡建设、城市管理、工业和信息化等部门应当加强对社区的环境卫生、公共秩序、基础设施、弱电线缆、违法小广告的管理整治，建设文明社区。
并列两项任务
-/
def check_c2caa68dc84c_13 : Rule := ⟨"市、旗县区人民政府住房和城乡建设、城市管理、工业和信息化等部门", "加强对社区的环境卫生、公共秩序、基础设施、弱电线缆、违法小广告的管理整治", "建设文明社区", []⟩
theorem rule_c2caa68dc84c_13 (x : Record) :
    review check_c2caa68dc84c_13 x = .missing ↔ gap check_c2caa68dc84c_13 x :=
  missing_iff check_c2caa68dc84c_13 x
example : tests check_c2caa68dc84c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第十六条（节选）　教育、人事行政部门应当加强特殊教育师资力量的培养，提高特殊教育教学水平。
并列两项任务
-/
def check_b020486b7c59_16 : Rule := ⟨"教育、人事行政部门", "加强特殊教育师资力量的培养", "提高特殊教育教学水平", []⟩
theorem rule_b020486b7c59_16 (x : Record) :
    review check_b020486b7c59_16 x = .missing ↔ gap check_b020486b7c59_16 x :=
  missing_iff check_b020486b7c59_16 x
example : tests check_b020486b7c59_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十八条（节选）　市、旗县区人民政府应当组织有关部门结合本行政区域气象灾害种类、特点及气象灾害风险评估结果，建立气象灾害隐患定期排查治理制度，开展气象灾害隐患专项排查，采取科学有效措施加强隐患治理。
并列四项任务
-/
def check_fbcaefad7311_18 : Rule := ⟨"市、旗县区人民政府", "组织有关部门结合本行政区域气象灾害种类、特点及气象灾害风险评估结果", "建立气象灾害隐患定期排查治理制度", ["开展气象灾害隐患专项排查", "采取科学有效措施加强隐患治理"]⟩
theorem rule_fbcaefad7311_18 (x : Record) :
    review check_fbcaefad7311_18 x = .missing ↔ gap check_fbcaefad7311_18 x :=
  missing_iff check_fbcaefad7311_18 x
example : tests check_fbcaefad7311_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十三条（节选）　市、旗县区人民政府应当加强对人工影响天气工作的领导和协调，建立统一协调的作业指挥体系，统筹考虑作业点布设需求，建设标准化作业点，配备并及时更新维护人工影响天气作业必需的设备、设施；
并列五项任务
-/
def check_fbcaefad7311_23 : Rule := ⟨"市、旗县区人民政府", "加强对人工影响天气工作的领导和协调", "建立统一协调的作业指挥体系", ["统筹考虑作业点布设需求", "建设标准化作业点", "配备并及时更新维护人工影响天气作业必需的设备、设施"]⟩
theorem rule_fbcaefad7311_23 (x : Record) :
    review check_fbcaefad7311_23 x = .missing ↔ gap check_fbcaefad7311_23 x :=
  missing_iff check_fbcaefad7311_23 x
example : tests check_fbcaefad7311_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第十八条（节选）　市、旗县区人民政府应当建立自然资源、生态环境、农牧、公安、城市管理综合执法等部门参加的永久基本农田保护行政执法联动机制，制止和查处违法行为。
并列两项任务
-/
def check_e86f86c458f6_18 : Rule := ⟨"市、旗县区人民政府", "建立自然资源、生态环境、农牧、公安、城市管理综合执法等部门参加的永久基本农田保护行政执法联动机制", "制止和查处违法行为", []⟩
theorem rule_e86f86c458f6_18 (x : Record) :
    review check_e86f86c458f6_18 x = .missing ↔ gap check_e86f86c458f6_18 x :=
  missing_iff check_e86f86c458f6_18 x
example : tests check_e86f86c458f6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第二十九条（节选）　物业服务人应当配合苏木乡镇人民政府、街道办事处以及嘎查村民委员会、居民委员会等，做好社区管理和社区服务相关工作。
并列两项任务
-/
def check_e2279b50fbf3_29 : Rule := ⟨"物业服务人", "配合苏木乡镇人民政府、街道办事处以及嘎查村民委员会、居民委员会等", "做好社区管理和社区服务相关工作", []⟩
theorem rule_e2279b50fbf3_29 (x : Record) :
    review check_e2279b50fbf3_29 x = .missing ↔ gap check_e2279b50fbf3_29 x :=
  missing_iff check_e2279b50fbf3_29 x
example : tests check_e2279b50fbf3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十三条（节选）　市和旗县区卫生行政部门应当指导、督促医疗机构做好老年人医疗保健工作，开展健康教育，普及老年保健知识。
并列三项任务
-/
def check_a54a85d9a01c_33 : Rule := ⟨"市和旗县区卫生行政部门", "指导、督促医疗机构做好老年人医疗保健工作", "开展健康教育", ["普及老年保健知识"]⟩
theorem rule_a54a85d9a01c_33 (x : Record) :
    review check_a54a85d9a01c_33 x = .missing ↔ gap check_a54a85d9a01c_33 x :=
  missing_iff check_a54a85d9a01c_33 x
example : tests check_a54a85d9a01c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
