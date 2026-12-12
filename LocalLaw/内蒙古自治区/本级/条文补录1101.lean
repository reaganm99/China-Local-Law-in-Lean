import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十一条（节选）　盟行政公署、设区的市以上人民政府管理专利工作的部门应当推动专利技术与标准的有效融合，鼓励、支持专利权人将专利技术转化为标准，参与国际标准、国家标准、行业标准、地方标准、团体标准以及企业标准的制定，促进专利运用。
并列四项任务
-/
def check_732d5ae21aba_21 : Rule := ⟨"盟行政公署、设区的市以上人民政府管理专利工作的部门", "推动专利技术与标准的有效融合", "鼓励、支持专利权人将专利技术转化为标准", ["参与国际标准、国家标准、行业标准、地方标准、团体标准以及企业标准的制定", "促进专利运用"]⟩
theorem rule_732d5ae21aba_21 (x : Record) :
    review check_732d5ae21aba_21 x = .missing ↔ gap check_732d5ae21aba_21 x :=
  missing_iff check_732d5ae21aba_21 x
example : tests check_732d5ae21aba_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b50bf9bf977e4
原文节选
第二十三条（节选）　旗县级以上人民政府应当鼓励金融机构开展专利权质押融资，支持金融机构开发和完善专利权质押融资产品；
并列两项任务
-/
def check_732d5ae21aba_23 : Rule := ⟨"旗县级以上人民政府", "鼓励金融机构开展专利权质押融资", "支持金融机构开发和完善专利权质押融资产品", []⟩
theorem rule_732d5ae21aba_23 (x : Record) :
    review check_732d5ae21aba_23 x = .missing ↔ gap check_732d5ae21aba_23 x :=
  missing_iff check_732d5ae21aba_23 x
example : tests check_732d5ae21aba_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区乌兰牧骑条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
原文节选
第十七条（节选）　具备条件的高等院校、职业院校和科研单位应当开展乌兰牧骑人才定向培养，建立乌兰牧骑培训基地，开展乌兰牧骑研究和学术交流。
并列三项任务
-/
def check_72351ed1f65a_17 : Rule := ⟨"具备条件的高等院校、职业院校和科研单位", "开展乌兰牧骑人才定向培养", "建立乌兰牧骑培训基地", ["开展乌兰牧骑研究和学术交流"]⟩
theorem rule_72351ed1f65a_17 (x : Record) :
    review check_72351ed1f65a_17 x = .missing ↔ gap check_72351ed1f65a_17 x :=
  missing_iff check_72351ed1f65a_17 x
example : tests check_72351ed1f65a_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第十四条（节选）　价格主管部门应当建立、健全价格社会监督机制，充分发挥群众的价格监督作用。
并列两项任务
-/
def check_b691a735d832_14 : Rule := ⟨"价格主管部门", "建立、健全价格社会监督机制", "充分发挥群众的价格监督作用", []⟩
theorem rule_b691a735d832_14 (x : Record) :
    review check_b691a735d832_14 x = .missing ↔ gap check_b691a735d832_14 x :=
  missing_iff check_b691a735d832_14 x
example : tests check_b691a735d832_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二十一条（节选）　国有独资公司、国有资本控股公司、国有资本参股公司应当建立以公司章程为基础的公司治理机制，明确股东会、董事会、监事会、高级管理人员的权责和议事规则。
并列两项任务
-/
def check_f2e590ff8ada_21 : Rule := ⟨"国有独资公司、国有资本控股公司、国有资本参股公司", "建立以公司章程为基础的公司治理机制", "明确股东会、董事会、监事会、高级管理人员的权责和议事规则", []⟩
theorem rule_f2e590ff8ada_21 (x : Record) :
    review check_f2e590ff8ada_21 x = .missing ↔ gap check_f2e590ff8ada_21 x :=
  missing_iff check_f2e590ff8ada_21 x
example : tests check_f2e590ff8ada_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第九条（节选）　社有企业应当完善现代企业制度，健全法人治理结构。
并列两项任务
-/
def check_a4a016223cd9_9 : Rule := ⟨"社有企业", "完善现代企业制度", "健全法人治理结构", []⟩
theorem rule_a4a016223cd9_9 (x : Record) :
    review check_a4a016223cd9_9 x = .missing ↔ gap check_a4a016223cd9_9 x :=
  missing_iff check_a4a016223cd9_9 x
example : tests check_a4a016223cd9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第二十六条（节选）　自治区人民政府应当推动沿边铁路建设，加快边境地区铁路既有线路扩能改造，完善口岸后方铁路集疏运系统，提升沿边路网质量。
并列四项任务
-/
def check_03e33d7493e5_26 : Rule := ⟨"自治区人民政府", "推动沿边铁路建设", "加快边境地区铁路既有线路扩能改造", ["完善口岸后方铁路集疏运系统", "提升沿边路网质量"]⟩
theorem rule_03e33d7493e5_26 (x : Record) :
    review check_03e33d7493e5_26 x = .missing ↔ gap check_03e33d7493e5_26 x :=
  missing_iff check_03e33d7493e5_26 x
example : tests check_03e33d7493e5_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第三十条（节选）　旗县级以上人民政府应当统筹产业振兴规划，整合相关专项资金集中投入；
并列两项任务
-/
def check_03e33d7493e5_30 : Rule := ⟨"旗县级以上人民政府", "统筹产业振兴规划", "整合相关专项资金集中投入", []⟩
theorem rule_03e33d7493e5_30 (x : Record) :
    review check_03e33d7493e5_30 x = .missing ↔ gap check_03e33d7493e5_30 x :=
  missing_iff check_03e33d7493e5_30 x
example : tests check_03e33d7493e5_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第四十四条（节选）　自治区人民政府及其有关部门应当加快开放合作平台和边境口岸建设，鼓励口岸腹地一体化发展地区先行先试，促进互联互通设施建设，提升投资贸易促进、园区及产业发展规划、信息化应用、人才培训等公共服务水平；
并列四项任务
-/
def check_03e33d7493e5_44 : Rule := ⟨"自治区人民政府及其有关部门", "加快开放合作平台和边境口岸建设", "鼓励口岸腹地一体化发展地区先行先试", ["促进互联互通设施建设", "提升投资贸易促进、园区及产业发展规划、信息化应用、人才培训等公共服务水平"]⟩
theorem rule_03e33d7493e5_44 (x : Record) :
    review check_03e33d7493e5_44 x = .missing ↔ gap check_03e33d7493e5_44 x :=
  missing_iff check_03e33d7493e5_44 x
example : tests check_03e33d7493e5_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第六十七条（节选）　旗县级以上人民政府应当巩固党政军警民合力强边固防局面，优化群防体系力量建设，提高边境防卫管控能力；
并列三项任务
-/
def check_03e33d7493e5_67 : Rule := ⟨"旗县级以上人民政府", "巩固党政军警民合力强边固防局面", "优化群防体系力量建设", ["提高边境防卫管控能力"]⟩
theorem rule_03e33d7493e5_67 (x : Record) :
    review check_03e33d7493e5_67 x = .missing ↔ gap check_03e33d7493e5_67 x :=
  missing_iff check_03e33d7493e5_67 x
example : tests check_03e33d7493e5_67 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十八条（节选）　技防系统的设计、施工、监理、检测、验收、维修、建设和使用单位应当妥善保管技防系统的设计图纸及相关资料，建立安全保密制度，加强对技防系统涉密人员的教育和管理。
并列三项任务
-/
def check_6747831494dc_18 : Rule := ⟨"技防系统的设计、施工、监理、检测、验收、维修、建设和使用单位", "妥善保管技防系统的设计图纸及相关资料", "建立安全保密制度", ["加强对技防系统涉密人员的教育和管理"]⟩
theorem rule_6747831494dc_18 (x : Record) :
    review check_6747831494dc_18 x = .missing ↔ gap check_6747831494dc_18 x :=
  missing_iff check_6747831494dc_18 x
example : tests check_6747831494dc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第六条（节选）　建设、勘察、设计、施工、监理、检验检测等从业单位应当建立公路工程质量保证体系，制定质量管理制度，强化质量管理措施。
并列三项任务
-/
def check_a1c634755d37_6 : Rule := ⟨"建设、勘察、设计、施工、监理、检验检测等从业单位", "建立公路工程质量保证体系", "制定质量管理制度", ["强化质量管理措施"]⟩
theorem rule_a1c634755d37_6 (x : Record) :
    review check_a1c634755d37_6 x = .missing ↔ gap check_a1c634755d37_6 x :=
  missing_iff check_a1c634755d37_6 x
example : tests check_a1c634755d37_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第六条（节选）　居民委员会、嘎查村民委员会应当发挥基层群众性自治组织功能和优势，协助做好养老服务工作。
并列两项任务
-/
def check_91f81fe3da07_6 : Rule := ⟨"居民委员会、嘎查村民委员会", "发挥基层群众性自治组织功能和优势", "协助做好养老服务工作", []⟩
theorem rule_91f81fe3da07_6 (x : Record) :
    review check_91f81fe3da07_6 x = .missing ↔ gap check_91f81fe3da07_6 x :=
  missing_iff check_91f81fe3da07_6 x
example : tests check_91f81fe3da07_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第二十条（节选）　旗县级以上人民政府卫生健康、民政、医疗保障部门应当推动医疗卫生服务向社区、家庭延伸，鼓励医疗机构上门为老年人提供康复、护理等服务。
并列两项任务
-/
def check_91f81fe3da07_20 : Rule := ⟨"旗县级以上人民政府卫生健康、民政、医疗保障部门", "推动医疗卫生服务向社区、家庭延伸", "鼓励医疗机构上门为老年人提供康复、护理等服务", []⟩
theorem rule_91f81fe3da07_20 (x : Record) :
    review check_91f81fe3da07_20 x = .missing ↔ gap check_91f81fe3da07_20 x :=
  missing_iff check_91f81fe3da07_20 x
example : tests check_91f81fe3da07_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第二十五条（节选）　居民委员会、嘎查村民委员会应当协助街道办事处和苏木乡镇人民政府调查、登记本辖区内老年人的基本信息，收集、反映养老服务需求及意见建议。
并列两项任务
-/
def check_91f81fe3da07_25 : Rule := ⟨"居民委员会、嘎查村民委员会", "协助街道办事处和苏木乡镇人民政府调查、登记本辖区内老年人的基本信息", "收集、反映养老服务需求及意见建议", []⟩
theorem rule_91f81fe3da07_25 (x : Record) :
    review check_91f81fe3da07_25 x = .missing ↔ gap check_91f81fe3da07_25 x :=
  missing_iff check_91f81fe3da07_25 x
example : tests check_91f81fe3da07_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十七条（节选）　旗县级以上人民政府卫生健康、医疗保障等部门应当支持在养老机构内设置医疗机构，指导符合规定条件的养老机构设置老年护理床位。
并列两项任务
-/
def check_91f81fe3da07_37 : Rule := ⟨"旗县级以上人民政府卫生健康、医疗保障等部门", "支持在养老机构内设置医疗机构", "指导符合规定条件的养老机构设置老年护理床位", []⟩
theorem rule_91f81fe3da07_37 (x : Record) :
    review check_91f81fe3da07_37 x = .missing ↔ gap check_91f81fe3da07_37 x :=
  missing_iff check_91f81fe3da07_37 x
example : tests check_91f81fe3da07_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十三条（节选）　旗县级以上人民政府水行政、农牧行政主管部门以及有关单位应当配备农业节水灌溉专业技术人员，做好农业节水灌溉工程设计、施工、管理和设备修理服务。
并列两项任务
-/
def check_39abc3102604_23 : Rule := ⟨"旗县级以上人民政府水行政、农牧行政主管部门以及有关单位", "配备农业节水灌溉专业技术人员", "做好农业节水灌溉工程设计、施工、管理和设备修理服务", []⟩
theorem rule_39abc3102604_23 (x : Record) :
    review check_39abc3102604_23 x = .missing ↔ gap check_39abc3102604_23 x :=
  missing_iff check_39abc3102604_23 x
example : tests check_39abc3102604_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第三十五条（节选）　旗县级以上人民政府应当加大对种业发展的支持，鼓励种子企业开展新品种选育的科学研究和技术创新，培育具有自主知识产权的种子科技成果；
并列三项任务
-/
def check_f5708e579131_35 : Rule := ⟨"旗县级以上人民政府", "加大对种业发展的支持", "鼓励种子企业开展新品种选育的科学研究和技术创新", ["培育具有自主知识产权的种子科技成果"]⟩
theorem rule_f5708e579131_35 (x : Record) :
    review check_f5708e579131_35 x = .missing ↔ gap check_f5708e579131_35 x :=
  missing_iff check_f5708e579131_35 x
example : tests check_f5708e579131_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十条（节选）　旗县级人民政府应当建立公安、交通运输、应急管理等有关部门参与的农村牧区公路客运安全监管机制，督促苏木乡镇人民政府落实安全监管责任；
并列两项任务
-/
def check_96b796410faf_50 : Rule := ⟨"旗县级人民政府", "建立公安、交通运输、应急管理等有关部门参与的农村牧区公路客运安全监管机制", "督促苏木乡镇人民政府落实安全监管责任", []⟩
theorem rule_96b796410faf_50 (x : Record) :
    review check_96b796410faf_50 x = .missing ↔ gap check_96b796410faf_50 x :=
  missing_iff check_96b796410faf_50 x
example : tests check_96b796410faf_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第二十一条（节选）　农牧、生态环境、市场监督管理、工业和信息化、公安、统计等部门应当强化工作衔接配合，加强信息化建设，建立常态化联合推进机制，落实农用薄膜全程监管责任。
并列四项任务
-/
def check_9d63519564a1_21 : Rule := ⟨"农牧、生态环境、市场监督管理、工业和信息化、公安、统计等部门", "强化工作衔接配合", "加强信息化建设", ["建立常态化联合推进机制", "落实农用薄膜全程监管责任"]⟩
theorem rule_9d63519564a1_21 (x : Record) :
    review check_9d63519564a1_21 x = .missing ↔ gap check_9d63519564a1_21 x :=
  missing_iff check_9d63519564a1_21 x
example : tests check_9d63519564a1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第二十条（节选）　旗县级以上人民政府应当建设标准化的妇幼保健机构，提高出生缺陷防治服务能力。
并列两项任务
-/
def check_196bc935b676_20 : Rule := ⟨"旗县级以上人民政府", "建设标准化的妇幼保健机构", "提高出生缺陷防治服务能力", []⟩
theorem rule_196bc935b676_20 (x : Record) :
    review check_196bc935b676_20 x = .missing ↔ gap check_196bc935b676_20 x :=
  missing_iff check_196bc935b676_20 x
example : tests check_196bc935b676_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第二十六条（节选）　旗县级以上人民政府卫生健康、教育等部门应当采取措施，加强出生缺陷防治专业人才培养，加强生殖健康、医学遗传、出生缺陷诊断治疗等知识和技能培训。
并列三项任务
-/
def check_196bc935b676_26 : Rule := ⟨"旗县级以上人民政府卫生健康、教育等部门", "采取措施", "加强出生缺陷防治专业人才培养", ["加强生殖健康、医学遗传、出生缺陷诊断治疗等知识和技能培训"]⟩
theorem rule_196bc935b676_26 (x : Record) :
    review check_196bc935b676_26 x = .missing ↔ gap check_196bc935b676_26 x :=
  missing_iff check_196bc935b676_26 x
example : tests check_196bc935b676_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第二十七条（节选）　提供出生缺陷防治服务的医疗机构应当明确出生缺陷防治工作职能部门，协调开展出生缺陷监测、筛查、诊疗、康复、救助等服务，加强妇幼保健专科建设。
并列三项任务
-/
def check_196bc935b676_27 : Rule := ⟨"提供出生缺陷防治服务的医疗机构", "明确出生缺陷防治工作职能部门", "协调开展出生缺陷监测、筛查、诊疗、康复、救助等服务", ["加强妇幼保健专科建设"]⟩
theorem rule_196bc935b676_27 (x : Record) :
    review check_196bc935b676_27 x = .missing ↔ gap check_196bc935b676_27 x :=
  missing_iff check_196bc935b676_27 x
example : tests check_196bc935b676_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十条（节选）　旗县级以上人民政府教育、卫生健康、民政等部门应当加强指导，督促落实家庭暴力强制报告制度。
并列两项任务
-/
def check_ac0b4c0a419e_20 : Rule := ⟨"旗县级以上人民政府教育、卫生健康、民政等部门", "加强指导", "督促落实家庭暴力强制报告制度", []⟩
theorem rule_ac0b4c0a419e_20 (x : Record) :
    review check_ac0b4c0a419e_20 x = .missing ↔ gap check_ac0b4c0a419e_20 x :=
  missing_iff check_ac0b4c0a419e_20 x
example : tests check_ac0b4c0a419e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五条（节选）　自治区人民政府和盟行政公署、设区的市人民政府应当加强对司法鉴定工作的组织领导，支持司法鉴定事业发展，保障司法鉴定管理工作经费。
并列三项任务
-/
def check_0db48b5bed72_5 : Rule := ⟨"自治区人民政府和盟行政公署、设区的市人民政府", "加强对司法鉴定工作的组织领导", "支持司法鉴定事业发展", ["保障司法鉴定管理工作经费"]⟩
theorem rule_0db48b5bed72_5 (x : Record) :
    review check_0db48b5bed72_5 x = .missing ↔ gap check_0db48b5bed72_5 x :=
  missing_iff check_0db48b5bed72_5 x
example : tests check_0db48b5bed72_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十一条（节选）　物业服务人应当加强对地下车库、停车场设备间、发电机等设施设备的使用和管理，采取措施防止噪声对居民生活造成影响。
并列两项任务
-/
def check_66d365ca3cf3_31 : Rule := ⟨"物业服务人", "加强对地下车库、停车场设备间、发电机等设施设备的使用和管理", "采取措施防止噪声对居民生活造成影响", []⟩
theorem rule_66d365ca3cf3_31 (x : Record) :
    review check_66d365ca3cf3_31 x = .missing ↔ gap check_66d365ca3cf3_31 x :=
  missing_iff check_66d365ca3cf3_31 x
example : tests check_66d365ca3cf3_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第六条（节选）　嘎查村民委员会、居民委员会应当协助有关部门落实地方病防治措施，组织群众开展地方病防治工作。
并列两项任务
-/
def check_d67b3554f5c8_6 : Rule := ⟨"嘎查村民委员会、居民委员会", "协助有关部门落实地方病防治措施", "组织群众开展地方病防治工作", []⟩
theorem rule_d67b3554f5c8_6 (x : Record) :
    review check_d67b3554f5c8_6 x = .missing ↔ gap check_d67b3554f5c8_6 x :=
  missing_iff check_d67b3554f5c8_6 x
example : tests check_d67b3554f5c8_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第十二条（节选）　地方金融组织应当完善法人治理结构，加强股权管理，规范股东持股行为。
并列三项任务
-/
def check_a9879d8c88d0_12 : Rule := ⟨"地方金融组织", "完善法人治理结构", "加强股权管理", ["规范股东持股行为"]⟩
theorem rule_a9879d8c88d0_12 (x : Record) :
    review check_a9879d8c88d0_12 x = .missing ↔ gap check_a9879d8c88d0_12 x :=
  missing_iff check_a9879d8c88d0_12 x
example : tests check_a9879d8c88d0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第三十六条（节选）　旗县级以上人民政府应当指导、帮助企业开展股份制改制和上市、挂牌，引导企业通过股权投资、股票债券发行等方式融资；
并列两项任务
-/
def check_a9879d8c88d0_36 : Rule := ⟨"旗县级以上人民政府", "指导、帮助企业开展股份制改制和上市、挂牌", "引导企业通过股权投资、股票债券发行等方式融资", []⟩
theorem rule_a9879d8c88d0_36 (x : Record) :
    review check_a9879d8c88d0_36 x = .missing ↔ gap check_a9879d8c88d0_36 x :=
  missing_iff check_a9879d8c88d0_36 x
example : tests check_a9879d8c88d0_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第九条（节选）　旗县级以上人民政府及其有关部门应当保障环卫工人劳动报酬和福利待遇，改善工作条件，保障作业安全，做好卫生保健和技术培训，维护其合法权益。
并列五项任务
-/
def check_e14b1fca1121_9 : Rule := ⟨"旗县级以上人民政府及其有关部门", "保障环卫工人劳动报酬和福利待遇", "改善工作条件", ["保障作业安全", "做好卫生保健和技术培训", "维护其合法权益"]⟩
theorem rule_e14b1fca1121_9 (x : Record) :
    review check_e14b1fca1121_9 x = .missing ↔ gap check_e14b1fca1121_9 x :=
  missing_iff check_e14b1fca1121_9 x
example : tests check_e14b1fca1121_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二十三条（节选）　保护区管理机构应当采取措施，加强对外来物种入侵的防范和应对，维护生态系统安全，提高生态系统质量。
并列四项任务
-/
def check_f312c8f03281_23 : Rule := ⟨"保护区管理机构", "采取措施", "加强对外来物种入侵的防范和应对", ["维护生态系统安全", "提高生态系统质量"]⟩
theorem rule_f312c8f03281_23 (x : Record) :
    review check_f312c8f03281_23 x = .missing ↔ gap check_f312c8f03281_23 x :=
  missing_iff check_f312c8f03281_23 x
example : tests check_f312c8f03281_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第十二条（节选）　旗县级以上人民政府林业和草原、农牧行政主管部门应当加强饲草种质资源保护和利用，支持饲草品种选育和良种繁育基地建设，支持苜蓿、饲用玉米、饲用燕麦等优良品种培育、推广。
并列三项任务
-/
def check_2c16d4a8301a_12 : Rule := ⟨"旗县级以上人民政府林业和草原、农牧行政主管部门", "加强饲草种质资源保护和利用", "支持饲草品种选育和良种繁育基地建设", ["支持苜蓿、饲用玉米、饲用燕麦等优良品种培育、推广"]⟩
theorem rule_2c16d4a8301a_12 (x : Record) :
    review check_2c16d4a8301a_12 x = .missing ↔ gap check_2c16d4a8301a_12 x :=
  missing_iff check_2c16d4a8301a_12 x
example : tests check_2c16d4a8301a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第四十五条（节选）　自治区人民政府市场监督管理部门应当加强反垄断监督管理工作，依法查处垄断行为；
并列两项任务
-/
def check_2c16d4a8301a_45 : Rule := ⟨"自治区人民政府市场监督管理部门", "加强反垄断监督管理工作", "依法查处垄断行为", []⟩
theorem rule_2c16d4a8301a_45 (x : Record) :
    review check_2c16d4a8301a_45 x = .missing ↔ gap check_2c16d4a8301a_45 x :=
  missing_iff check_2c16d4a8301a_45 x
example : tests check_2c16d4a8301a_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第六条（节选）　旗县级以上人民政府应当组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单，公开并接受社会监督。
并列两项任务
-/
def check_fafc701849f9_6 : Rule := ⟨"旗县级以上人民政府", "组织负有安全生产监督管理职责的部门依法编制安全生产权力和责任清单", "公开并接受社会监督", []⟩
theorem rule_fafc701849f9_6 (x : Record) :
    review check_fafc701849f9_6 x = .missing ↔ gap check_fafc701849f9_6 x :=
  missing_iff check_fafc701849f9_6 x
example : tests check_fafc701849f9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第十九条（节选）　旗县级以上人民政府教育、体育行政部门应当实施国家青少年体育活动促进计划和学生体质强健计划，推动体育与教育融合发展，促进青少年身心健康。
并列三项任务
-/
def check_35eaa63dfc74_19 : Rule := ⟨"旗县级以上人民政府教育、体育行政部门", "实施国家青少年体育活动促进计划和学生体质强健计划", "推动体育与教育融合发展", ["促进青少年身心健康"]⟩
theorem rule_35eaa63dfc74_19 (x : Record) :
    review check_35eaa63dfc74_19 x = .missing ↔ gap check_35eaa63dfc74_19 x :=
  missing_iff check_35eaa63dfc74_19 x
example : tests check_35eaa63dfc74_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第二十二条（节选）　旗县级以上人民政府教育行政部门应当支持学校建立体育兴趣小组、社团和俱乐部，开展常规训练和体育竞赛，推动社会体育组织进入校园提供体育技能培训和科学健身指导服务。
并列三项任务
-/
def check_35eaa63dfc74_22 : Rule := ⟨"旗县级以上人民政府教育行政部门", "支持学校建立体育兴趣小组、社团和俱乐部", "开展常规训练和体育竞赛", ["推动社会体育组织进入校园提供体育技能培训和科学健身指导服务"]⟩
theorem rule_35eaa63dfc74_22 (x : Record) :
    review check_35eaa63dfc74_22 x = .missing ↔ gap check_35eaa63dfc74_22 x :=
  missing_iff check_35eaa63dfc74_22 x
example : tests check_35eaa63dfc74_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十八条（节选）　各级单项体育协会应当接受体育行政部门的指导和监管，制定行业规范，加强行业自律和诚信建设，依法维护会员的合法权益。
并列四项任务
-/
def check_35eaa63dfc74_38 : Rule := ⟨"各级单项体育协会", "接受体育行政部门的指导和监管", "制定行业规范", ["加强行业自律和诚信建设", "依法维护会员的合法权益"]⟩
theorem rule_35eaa63dfc74_38 (x : Record) :
    review check_35eaa63dfc74_38 x = .missing ↔ gap check_35eaa63dfc74_38 x :=
  missing_iff check_35eaa63dfc74_38 x
example : tests check_35eaa63dfc74_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第四十七条（节选）　旗县级以上人民政府应当统筹公共体育场馆与应急避难场所的建设和功能设置，加强自然灾害、公共卫生等突发事件应对和避险避灾作用。
并列两项任务
-/
def check_35eaa63dfc74_47 : Rule := ⟨"旗县级以上人民政府", "统筹公共体育场馆与应急避难场所的建设和功能设置", "加强自然灾害、公共卫生等突发事件应对和避险避灾作用", []⟩
theorem rule_35eaa63dfc74_47 (x : Record) :
    review check_35eaa63dfc74_47 x = .missing ↔ gap check_35eaa63dfc74_47 x :=
  missing_iff check_35eaa63dfc74_47 x
example : tests check_35eaa63dfc74_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十二条（节选）　自治区各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
并列三项任务
-/
def check_527de15b9cc5_12 : Rule := ⟨"自治区各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系", "听取代表的意见和建议", ["加强和改进各方面工作"]⟩
theorem rule_527de15b9cc5_12 (x : Record) :
    review check_527de15b9cc5_12 x = .missing ↔ gap check_527de15b9cc5_12 x :=
  missing_iff check_527de15b9cc5_12 x
example : tests check_527de15b9cc5_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第六十六条（节选）　旗县级以上人民政府公安、民政、教育、卫生健康等部门应当加强指导，督促落实保护未成年人身心健康、防治拐卖妇女、预防和制止家庭暴力等妇女权益保障相关的强制报告制度。
并列两项任务
-/
def check_f4b089e6a679_66 : Rule := ⟨"旗县级以上人民政府公安、民政、教育、卫生健康等部门", "加强指导", "督促落实保护未成年人身心健康、防治拐卖妇女、预防和制止家庭暴力等妇女权益保障相关的强制报告制度", []⟩
theorem rule_f4b089e6a679_66 (x : Record) :
    review check_f4b089e6a679_66 x = .missing ↔ gap check_f4b089e6a679_66 x :=
  missing_iff check_f4b089e6a679_66 x
example : tests check_f4b089e6a679_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad8e80f715d2
原文节选
第四十六条（节选）　旗县级以上人民政府林业和草原、公安、自然资源、生态环境等部门应当依法履行森林资源保护监督检查职责，规范开展行政执法活动，建立健全执法协作机制，加强信息共享和执法联动。
并列四项任务
-/
def check_b5fc6387a56f_46 : Rule := ⟨"旗县级以上人民政府林业和草原、公安、自然资源、生态环境等部门", "依法履行森林资源保护监督检查职责", "规范开展行政执法活动", ["建立健全执法协作机制", "加强信息共享和执法联动"]⟩
theorem rule_b5fc6387a56f_46 (x : Record) :
    review check_b5fc6387a56f_46 x = .missing ↔ gap check_b5fc6387a56f_46 x :=
  missing_iff check_b5fc6387a56f_46 x
example : tests check_b5fc6387a56f_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第十一条（节选）　各级人民政府有关部门和残疾人组织应当建立和完善社会各界为残疾人捐助和服务的渠道，鼓励和支持发展残疾人慈善事业，开展志愿者助残等公益活动。
并列三项任务
-/
def check_19b0aed66228_11 : Rule := ⟨"各级人民政府有关部门和残疾人组织", "建立和完善社会各界为残疾人捐助和服务的渠道", "鼓励和支持发展残疾人慈善事业", ["开展志愿者助残等公益活动"]⟩
theorem rule_19b0aed66228_11 (x : Record) :
    review check_19b0aed66228_11 x = .missing ↔ gap check_19b0aed66228_11 x :=
  missing_iff check_19b0aed66228_11 x
example : tests check_19b0aed66228_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十六条（节选）　医疗保健机构应当加强产科建设，提高产科质量。
并列两项任务
-/
def check_1465f11e94df_16 : Rule := ⟨"医疗保健机构", "加强产科建设", "提高产科质量", []⟩
theorem rule_1465f11e94df_16 (x : Record) :
    review check_1465f11e94df_16 x = .missing ↔ gap check_1465f11e94df_16 x :=
  missing_iff check_1465f11e94df_16 x
example : tests check_1465f11e94df_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第四条（节选）　旗县级以上人民政府应当加大水利基础设施建设资金投入，加强防治水土流失和水资源保护，发展节水工业、农业和服务业，建立节水型社会。
并列四项任务
-/
def check_f3810f119ebd_4 : Rule := ⟨"旗县级以上人民政府", "加大水利基础设施建设资金投入", "加强防治水土流失和水资源保护", ["发展节水工业、农业和服务业", "建立节水型社会"]⟩
theorem rule_f3810f119ebd_4 (x : Record) :
    review check_f3810f119ebd_4 x = .missing ↔ gap check_f3810f119ebd_4 x :=
  missing_iff check_f3810f119ebd_4 x
example : tests check_f3810f119ebd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十二条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当加强法治宣传教育，提升家长及未成年人的法治意识。
并列两项任务
-/
def check_96cd3e3aa08c_32 : Rule := ⟨"公安机关、人民检察院、人民法院和司法行政部门", "加强法治宣传教育", "提升家长及未成年人的法治意识", []⟩
theorem rule_96cd3e3aa08c_32 (x : Record) :
    review check_96cd3e3aa08c_32 x = .missing ↔ gap check_96cd3e3aa08c_32 x :=
  missing_iff check_96cd3e3aa08c_32 x
example : tests check_96cd3e3aa08c_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十九条（节选）　自治区人民政府及发展改革、交通运输、商务、铁路、民航等部门和单位应当推进通畅、高效的综合运输大通道和物流大通道建设，优化通道沿线产业布局与分工合作体系，发展物流通道经济。
并列三项任务
-/
def check_2f8fc2b24433_19 : Rule := ⟨"自治区人民政府及发展改革、交通运输、商务、铁路、民航等部门和单位", "推进通畅、高效的综合运输大通道和物流大通道建设", "优化通道沿线产业布局与分工合作体系", ["发展物流通道经济"]⟩
theorem rule_2f8fc2b24433_19 (x : Record) :
    review check_2f8fc2b24433_19 x = .missing ↔ gap check_2f8fc2b24433_19 x :=
  missing_iff check_2f8fc2b24433_19 x
example : tests check_2f8fc2b24433_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十四条（节选）　旗县级以上人民政府及商务、发展改革、工业和信息化、能源、海关、出入境边防检查机关、铁路等部门和单位应当推动进口资源在口岸和腹地产业园区落地加工，推动经济通道向通道经济转变、过路经济向落地经济转型。
并列两项任务
-/
def check_2f8fc2b24433_24 : Rule := ⟨"旗县级以上人民政府及商务、发展改革、工业和信息化、能源、海关、出入境边防检查机关、铁路等部门和单位", "推动进口资源在口岸和腹地产业园区落地加工", "推动经济通道向通道经济转变、过路经济向落地经济转型", []⟩
theorem rule_2f8fc2b24433_24 (x : Record) :
    review check_2f8fc2b24433_24 x = .missing ↔ gap check_2f8fc2b24433_24 x :=
  missing_iff check_2f8fc2b24433_24 x
example : tests check_2f8fc2b24433_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十五条（节选）　自治区人民政府及商务、海关等部门和单位应当推进海关监管作业场所和海关监管场地及境外物流园区建设，建立新型对外贸易物流网络，提升通关便利化水平。
并列三项任务
-/
def check_2f8fc2b24433_25 : Rule := ⟨"自治区人民政府及商务、海关等部门和单位", "推进海关监管作业场所和海关监管场地及境外物流园区建设", "建立新型对外贸易物流网络", ["提升通关便利化水平"]⟩
theorem rule_2f8fc2b24433_25 (x : Record) :
    review check_2f8fc2b24433_25 x = .missing ↔ gap check_2f8fc2b24433_25 x :=
  missing_iff check_2f8fc2b24433_25 x
example : tests check_2f8fc2b24433_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十六条（节选）　自治区人民政府及商务、发展改革、海关、出入境边防检查机关等部门和单位应当推动国家重点开发开放试验区和边境经济合作区建设及发展，支持企业参与境外经贸合作区建设。
并列两项任务
-/
def check_2f8fc2b24433_26 : Rule := ⟨"自治区人民政府及商务、发展改革、海关、出入境边防检查机关等部门和单位", "推动国家重点开发开放试验区和边境经济合作区建设及发展", "支持企业参与境外经贸合作区建设", []⟩
theorem rule_2f8fc2b24433_26 (x : Record) :
    review check_2f8fc2b24433_26 x = .missing ↔ gap check_2f8fc2b24433_26 x :=
  missing_iff check_2f8fc2b24433_26 x
example : tests check_2f8fc2b24433_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第四十三条（节选）　商务、海关、税务等部门和单位应当指导企业用好跨境电商零售出口相关税收政策措施，推动跨境电商健康持续创新发展。
并列两项任务
-/
def check_2f8fc2b24433_43 : Rule := ⟨"商务、海关、税务等部门和单位", "指导企业用好跨境电商零售出口相关税收政策措施", "推动跨境电商健康持续创新发展", []⟩
theorem rule_2f8fc2b24433_43 (x : Record) :
    review check_2f8fc2b24433_43 x = .missing ↔ gap check_2f8fc2b24433_43 x :=
  missing_iff check_2f8fc2b24433_43 x
example : tests check_2f8fc2b24433_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第四十九条（节选）　旗县级以上人民政府及发展改革、商务、海关等部门和单位应当加大政府职能转变、投资贸易便利化等重点领域改革力度，推进国际贸易单一窗口建设，提高货物流转效率。
并列三项任务
-/
def check_2f8fc2b24433_49 : Rule := ⟨"旗县级以上人民政府及发展改革、商务、海关等部门和单位", "加大政府职能转变、投资贸易便利化等重点领域改革力度", "推进国际贸易单一窗口建设", ["提高货物流转效率"]⟩
theorem rule_2f8fc2b24433_49 (x : Record) :
    review check_2f8fc2b24433_49 x = .missing ↔ gap check_2f8fc2b24433_49 x :=
  missing_iff check_2f8fc2b24433_49 x
example : tests check_2f8fc2b24433_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五十条（节选）　旗县级以上人民政府及发展改革、商务、贸促会等部门和单位应当优化投资环境，健全外商投资促进和服务体系，推动投资项目审批便利化，依法保护外商投资企业合法权益。
并列四项任务
-/
def check_2f8fc2b24433_50 : Rule := ⟨"旗县级以上人民政府及发展改革、商务、贸促会等部门和单位", "优化投资环境", "健全外商投资促进和服务体系", ["推动投资项目审批便利化", "依法保护外商投资企业合法权益"]⟩
theorem rule_2f8fc2b24433_50 (x : Record) :
    review check_2f8fc2b24433_50 x = .missing ↔ gap check_2f8fc2b24433_50 x :=
  missing_iff check_2f8fc2b24433_50 x
example : tests check_2f8fc2b24433_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五十七条（节选）　旗县级以上人民政府及发展改革、工业和信息化、科学技术等部门应当加强开放创新，推进利用高新技术和先进适用性技术改造传统产业，加大可再生能源替代力度；
并列三项任务
-/
def check_2f8fc2b24433_57 : Rule := ⟨"旗县级以上人民政府及发展改革、工业和信息化、科学技术等部门", "加强开放创新", "推进利用高新技术和先进适用性技术改造传统产业", ["加大可再生能源替代力度"]⟩
theorem rule_2f8fc2b24433_57 (x : Record) :
    review check_2f8fc2b24433_57 x = .missing ↔ gap check_2f8fc2b24433_57 x :=
  missing_iff check_2f8fc2b24433_57 x
example : tests check_2f8fc2b24433_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第六十一条（节选）　旗县级以上人民政府及发展改革、商务、文化和旅游等部门应当构建优质高效的服务业新体系，推动现代服务业同先进制造业和现代农牧业深度融合。
并列两项任务
-/
def check_2f8fc2b24433_61 : Rule := ⟨"旗县级以上人民政府及发展改革、商务、文化和旅游等部门", "构建优质高效的服务业新体系", "推动现代服务业同先进制造业和现代农牧业深度融合", []⟩
theorem rule_2f8fc2b24433_61 (x : Record) :
    review check_2f8fc2b24433_61 x = .missing ↔ gap check_2f8fc2b24433_61 x :=
  missing_iff check_2f8fc2b24433_61 x
example : tests check_2f8fc2b24433_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十二条（节选）　旗县级以上人民政府及生态环境、林业和草原等部门应当加强生物多样性、自然保护区、湿地保护及荒漠化防治等生态环保领域国际合作，促进防沙治沙技术合作，开展跨界水体水质联合监测，推进濒危物种保护。
并列四项任务
-/
def check_2f8fc2b24433_72 : Rule := ⟨"旗县级以上人民政府及生态环境、林业和草原等部门", "加强生物多样性、自然保护区、湿地保护及荒漠化防治等生态环保领域国际合作", "促进防沙治沙技术合作", ["开展跨界水体水质联合监测", "推进濒危物种保护"]⟩
theorem rule_2f8fc2b24433_72 (x : Record) :
    review check_2f8fc2b24433_72 x = .missing ↔ gap check_2f8fc2b24433_72 x :=
  missing_iff check_2f8fc2b24433_72 x
example : tests check_2f8fc2b24433_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十七条（节选）　旗县级以上人民政府及市场监督管理、政务服务等部门应当深化简政放权、放管结合、优化服务改革，强化对市场主体从招商、落地、建设到投产全生命周期服务，提升政务服务标准化、规范化、便利化水平。
并列三项任务
-/
def check_2f8fc2b24433_77 : Rule := ⟨"旗县级以上人民政府及市场监督管理、政务服务等部门", "深化简政放权、放管结合、优化服务改革", "强化对市场主体从招商、落地、建设到投产全生命周期服务", ["提升政务服务标准化、规范化、便利化水平"]⟩
theorem rule_2f8fc2b24433_77 (x : Record) :
    review check_2f8fc2b24433_77 x = .missing ↔ gap check_2f8fc2b24433_77 x :=
  missing_iff check_2f8fc2b24433_77 x
example : tests check_2f8fc2b24433_77 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十九条（节选）　各地区、各部门和各单位应当强化责任意识，加强组织领导，强化制度机制建设，细化具体措施，统筹做好本地区、本系统、本领域建设国家向北开放重要桥头堡工作。
并列五项任务
-/
def check_2f8fc2b24433_79 : Rule := ⟨"各地区、各部门和各单位", "强化责任意识", "加强组织领导", ["强化制度机制建设", "细化具体措施", "统筹做好本地区、本系统、本领域建设国家向北开放重要桥头堡工作"]⟩
theorem rule_2f8fc2b24433_79 (x : Record) :
    review check_2f8fc2b24433_79 x = .missing ↔ gap check_2f8fc2b24433_79 x :=
  missing_iff check_2f8fc2b24433_79 x
example : tests check_2f8fc2b24433_79 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第四十六条（节选）　自治区人民政府科学技术、农牧、林业和草原等行政主管部门应当健全以企业为主体、产学研协同创新的体制机制，强化高等院校、科研院所、农牧业科技企业创新能力，加强乳业、草业等农牧业科技创新平台建设，引导建设农牧业现代化示范区和高新技术产业示范区，提高农牧业科技集约化、现代化水平。
并列五项任务
-/
def check_27724aaca072_46 : Rule := ⟨"自治区人民政府科学技术、农牧、林业和草原等行政主管部门", "健全以企业为主体、产学研协同创新的体制机制", "强化高等院校、科研院所、农牧业科技企业创新能力", ["加强乳业、草业等农牧业科技创新平台建设", "引导建设农牧业现代化示范区和高新技术产业示范区", "提高农牧业科技集约化、现代化水平"]⟩
theorem rule_27724aaca072_46 (x : Record) :
    review check_27724aaca072_46 x = .missing ↔ gap check_27724aaca072_46 x :=
  missing_iff check_27724aaca072_46 x
example : tests check_27724aaca072_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第五十一条（节选）　旗县级以上人民政府及其有关部门应当加强农村牧区土地、草牧场承包经营权流转管理和服务，引导支持土地、草牧场经营权依法有序流转，鼓励承包农牧户在自愿的前提下，发展多种形式适度规模经营；
并列四项任务
-/
def check_27724aaca072_51 : Rule := ⟨"旗县级以上人民政府及其有关部门", "加强农村牧区土地、草牧场承包经营权流转管理和服务", "引导支持土地、草牧场经营权依法有序流转", ["鼓励承包农牧户在自愿的前提下", "发展多种形式适度规模经营"]⟩
theorem rule_27724aaca072_51 (x : Record) :
    review check_27724aaca072_51 x = .missing ↔ gap check_27724aaca072_51 x :=
  missing_iff check_27724aaca072_51 x
example : tests check_27724aaca072_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十五条（节选）　旗县级人民政府应当落实主体责任，加强对本行政区域内草畜平衡和禁牧休牧制度落实情况以及退耕还草、退牧还草工程实施情况的督查检查。
并列两项任务
-/
def check_32c322bcd58d_15 : Rule := ⟨"旗县级人民政府", "落实主体责任", "加强对本行政区域内草畜平衡和禁牧休牧制度落实情况以及退耕还草、退牧还草工程实施情况的督查检查", []⟩
theorem rule_32c322bcd58d_15 (x : Record) :
    review check_32c322bcd58d_15 x = .missing ↔ gap check_32c322bcd58d_15 x :=
  missing_iff check_32c322bcd58d_15 x
example : tests check_32c322bcd58d_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第三十五条（节选）　旗县级以上人民政府应当加强区域联防联治，实行沙漠边缘和腹地、上风口和下风口、沙源区和路径区统筹谋划，构建点线面结合的生态防护网络。
并列三项任务
-/
def check_32c322bcd58d_35 : Rule := ⟨"旗县级以上人民政府", "加强区域联防联治", "实行沙漠边缘和腹地、上风口和下风口、沙源区和路径区统筹谋划", ["构建点线面结合的生态防护网络"]⟩
theorem rule_32c322bcd58d_35 (x : Record) :
    review check_32c322bcd58d_35 x = .missing ↔ gap check_32c322bcd58d_35 x :=
  missing_iff check_32c322bcd58d_35 x
example : tests check_32c322bcd58d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第八十九条（节选）　自治区人民政府应当加强教育科技人才基础性支撑体系建设，强化建设我国北方重要生态安全屏障技术研发与集成示范，促进科技成果转化应用；
并列三项任务
-/
def check_32c322bcd58d_89 : Rule := ⟨"自治区人民政府", "加强教育科技人才基础性支撑体系建设", "强化建设我国北方重要生态安全屏障技术研发与集成示范", ["促进科技成果转化应用"]⟩
theorem rule_32c322bcd58d_89 (x : Record) :
    review check_32c322bcd58d_89 x = .missing ↔ gap check_32c322bcd58d_89 x :=
  missing_iff check_32c322bcd58d_89 x
example : tests check_32c322bcd58d_89 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第四条（节选）　引绰济辽工程水源地、沿线区域、受水区旗县级以上人民政府应当加强本行政区域内引绰济辽工程管理和保护工作的领导，协调解决引绰济辽工程管理和保护等方面的重大问题。
并列两项任务
-/
def check_41255d3280e0_4 : Rule := ⟨"引绰济辽工程水源地、沿线区域、受水区旗县级以上人民政府", "加强本行政区域内引绰济辽工程管理和保护工作的领导", "协调解决引绰济辽工程管理和保护等方面的重大问题", []⟩
theorem rule_41255d3280e0_4 (x : Record) :
    review check_41255d3280e0_4 x = .missing ↔ gap check_41255d3280e0_4 x :=
  missing_iff check_41255d3280e0_4 x
example : tests check_41255d3280e0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第六条（节选）　嘎查村民委员会、居民委员会应当建立健全志愿服务工作机制，组织辖区农牧民、居民和单位参与志愿服务活动。
并列两项任务
-/
def check_14c79919037a_6 : Rule := ⟨"嘎查村民委员会、居民委员会", "建立健全志愿服务工作机制", "组织辖区农牧民、居民和单位参与志愿服务活动", []⟩
theorem rule_14c79919037a_6 (x : Record) :
    review check_14c79919037a_6 x = .missing ↔ gap check_14c79919037a_6 x :=
  missing_iff check_14c79919037a_6 x
example : tests check_14c79919037a_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第十七条（节选）　自治区人民政府及数据管理、发展改革、科技、工业和信息化、通信管理等有关部门应当统筹推进新技术基础设施建设，推动人工智能、云计算、区块链等技术的深度应用。
并列两项任务
-/
def check_dcd531c30732_17 : Rule := ⟨"自治区人民政府及数据管理、发展改革、科技、工业和信息化、通信管理等有关部门", "统筹推进新技术基础设施建设", "推动人工智能、云计算、区块链等技术的深度应用", []⟩
theorem rule_dcd531c30732_17 (x : Record) :
    review check_dcd531c30732_17 x = .missing ↔ gap check_dcd531c30732_17 x :=
  missing_iff check_dcd531c30732_17 x
example : tests check_dcd531c30732_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二十四条（节选）　自治区人民政府及有关部门应当促进各类数据深度融合，鼓励利用公共数据开展科学技术研究、咨询服务、产品开发、数据加工等活动；
并列两项任务
-/
def check_dcd531c30732_24 : Rule := ⟨"自治区人民政府及有关部门", "促进各类数据深度融合", "鼓励利用公共数据开展科学技术研究、咨询服务、产品开发、数据加工等活动", []⟩
theorem rule_dcd531c30732_24 (x : Record) :
    review check_dcd531c30732_24 x = .missing ↔ gap check_dcd531c30732_24 x :=
  missing_iff check_dcd531c30732_24 x
example : tests check_dcd531c30732_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三十一条（节选）　自治区人民政府及科技、工业和信息化、市场监督管理、数据管理等有关部门应当统筹规划软件产业发展，推进软件产品更新迭代、适配测试和产业化应用，构建安全可控、共建共享的软件产业生态。
并列三项任务
-/
def check_dcd531c30732_31 : Rule := ⟨"自治区人民政府及科技、工业和信息化、市场监督管理、数据管理等有关部门", "统筹规划软件产业发展", "推进软件产品更新迭代、适配测试和产业化应用", ["构建安全可控、共建共享的软件产业生态"]⟩
theorem rule_dcd531c30732_31 (x : Record) :
    review check_dcd531c30732_31 x = .missing ↔ gap check_dcd531c30732_31 x :=
  missing_iff check_dcd531c30732_31 x
example : tests check_dcd531c30732_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三十二条（节选）　旗县级以上人民政府及教育、科技等有关部门应当支持高等院校、科研机构与企业共建科技成果转移转化基地、院士专家工作站、博士后科研工作站等科技创新合作平台，加强科研力量优化配置和资源共享，促进关键共性技术研发、系统集成和工程化应用。
并列三项任务
-/
def check_dcd531c30732_32 : Rule := ⟨"旗县级以上人民政府及教育、科技等有关部门", "支持高等院校、科研机构与企业共建科技成果转移转化基地、院士专家工作站、博士后科研工作站等科技创新合作平台", "加强科研力量优化配置和资源共享", ["促进关键共性技术研发、系统集成和工程化应用"]⟩
theorem rule_dcd531c30732_32 (x : Record) :
    review check_dcd531c30732_32 x = .missing ↔ gap check_dcd531c30732_32 x :=
  missing_iff check_dcd531c30732_32 x
example : tests check_dcd531c30732_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三十三条（节选）　旗县级以上人民政府及发展改革、商务、市场监督管理、数据管理等有关部门应当培育互联网平台企业，支持利用互联网平台推进资源集成共享和优化配置。
并列两项任务
-/
def check_dcd531c30732_33 : Rule := ⟨"旗县级以上人民政府及发展改革、商务、市场监督管理、数据管理等有关部门", "培育互联网平台企业", "支持利用互联网平台推进资源集成共享和优化配置", []⟩
theorem rule_dcd531c30732_33 (x : Record) :
    review check_dcd531c30732_33 x = .missing ↔ gap check_dcd531c30732_33 x :=
  missing_iff check_dcd531c30732_33 x
example : tests check_dcd531c30732_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四十条（节选）　旗县级以上人民政府及工业和信息化、数据管理、通信管理等有关部门应当推广工业云建设，推动跨行业、跨领域以及特色型、专业型工业互联网平台建设，鼓励和支持企业上云用数赋智，建立工业互联网标识解析体系，健全工业互联网安全保障体系。
并列五项任务
-/
def check_dcd531c30732_40 : Rule := ⟨"旗县级以上人民政府及工业和信息化、数据管理、通信管理等有关部门", "推广工业云建设", "推动跨行业、跨领域以及特色型、专业型工业互联网平台建设", ["鼓励和支持企业上云用数赋智", "建立工业互联网标识解析体系", "健全工业互联网安全保障体系"]⟩
theorem rule_dcd531c30732_40 (x : Record) :
    review check_dcd531c30732_40 x = .missing ↔ gap check_dcd531c30732_40 x :=
  missing_iff check_dcd531c30732_40 x
example : tests check_dcd531c30732_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四十一条（节选）　旗县级以上人民政府及发展改革、工业和信息化等有关部门应当支持工业企业实施数字化、智能化改造，建设智能工厂和数字化车间，推动个性化定制、网络化协同、智能化制造、服务化延伸、数字化管理等制造业新模式。
并列三项任务
-/
def check_dcd531c30732_41 : Rule := ⟨"旗县级以上人民政府及发展改革、工业和信息化等有关部门", "支持工业企业实施数字化、智能化改造", "建设智能工厂和数字化车间", ["推动个性化定制、网络化协同、智能化制造、服务化延伸、数字化管理等制造业新模式"]⟩
theorem rule_dcd531c30732_41 (x : Record) :
    review check_dcd531c30732_41 x = .missing ↔ gap check_dcd531c30732_41 x :=
  missing_iff check_dcd531c30732_41 x
example : tests check_dcd531c30732_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四十五条（节选）　旗县级以上人民政府及发展改革、交通运输、商务、数据管理、邮政管理等有关部门应当支持智能化物流基础设施建设，推动发展智慧物流，推进货物、运输工具、场站等物流要素数字化，支持物流园区、大型仓储设施、货运车辆等普及应用数字化技术和智能终端设备，提升物流智能化水平。
并列五项任务
-/
def check_dcd531c30732_45 : Rule := ⟨"旗县级以上人民政府及发展改革、交通运输、商务、数据管理、邮政管理等有关部门", "支持智能化物流基础设施建设", "推动发展智慧物流", ["推进货物、运输工具、场站等物流要素数字化", "支持物流园区、大型仓储设施、货运车辆等普及应用数字化技术和智能终端设备", "提升物流智能化水平"]⟩
theorem rule_dcd531c30732_45 (x : Record) :
    review check_dcd531c30732_45 x = .missing ↔ gap check_dcd531c30732_45 x :=
  missing_iff check_dcd531c30732_45 x
example : tests check_dcd531c30732_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四十八条（节选）　旗县级以上人民政府及卫生健康部门应当推动发展智慧医疗，推进数字技术在医学影像辅助诊断、临床辅助决策、智能化医学设备、公共卫生事件防控等领域的应用，加快推广完善网上预约、咨询、挂号、分诊、问诊、结算以及药品配送、检查检验报告推送、医学检查结果互认、电子病历数据库等网络医疗服务，规范互联网诊疗和互联网医院发展，拓展医疗卫生机构服务空间和内容。
并列五项任务
-/
def check_dcd531c30732_48 : Rule := ⟨"旗县级以上人民政府及卫生健康部门", "推动发展智慧医疗", "推进数字技术在医学影像辅助诊断、临床辅助决策、智能化医学设备、公共卫生事件防控等领域的应用", ["加快推广完善网上预约、咨询、挂号、分诊、问诊、结算以及药品配送、检查检验报告推送、医学检查结果互认、电子病历数据库等网络医疗服务", "规范互联网诊疗和互联网医院发展", "拓展医疗卫生机构服务空间和内容"]⟩
theorem rule_dcd531c30732_48 (x : Record) :
    review check_dcd531c30732_48 x = .missing ↔ gap check_dcd531c30732_48 x :=
  missing_iff check_dcd531c30732_48 x
example : tests check_dcd531c30732_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第八条（节选）　居民委员会、嘎查村民委员会应当加强文明行为的宣传、教育和引导，做好文明行为促进相关工作。
并列两项任务
-/
def check_65c2a0754ffb_8 : Rule := ⟨"居民委员会、嘎查村民委员会", "加强文明行为的宣传、教育和引导", "做好文明行为促进相关工作", []⟩
theorem rule_65c2a0754ffb_8 (x : Record) :
    review check_65c2a0754ffb_8 x = .missing ↔ gap check_65c2a0754ffb_8 x :=
  missing_iff check_65c2a0754ffb_8 x
example : tests check_65c2a0754ffb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第二十九条（节选）　旗县级以上精神文明建设委员会及其工作机构、人民政府及其有关部门应当完善文明行为促进的相关工作制度和机制，配备相应工作力量，组织开展文明实践活动，提升全社会的文明意识，促进全社会文明行为习惯的养成。
并列五项任务
-/
def check_65c2a0754ffb_29 : Rule := ⟨"旗县级以上精神文明建设委员会及其工作机构、人民政府及其有关部门", "完善文明行为促进的相关工作制度和机制", "配备相应工作力量", ["组织开展文明实践活动", "提升全社会的文明意识", "促进全社会文明行为习惯的养成"]⟩
theorem rule_65c2a0754ffb_29 (x : Record) :
    review check_65c2a0754ffb_29 x = .missing ↔ gap check_65c2a0754ffb_29 x :=
  missing_iff check_65c2a0754ffb_29 x
example : tests check_65c2a0754ffb_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第三十九条（节选）　景区经营者应当配合有关主管部门对景区范围内的旅游设施建设和商品销售、餐饮、住宿、演艺等经营活动进行管理，维护景区内的公共秩序。
并列两项任务
-/
def check_0a3696357db0_39 : Rule := ⟨"景区经营者", "配合有关主管部门对景区范围内的旅游设施建设和商品销售、餐饮、住宿、演艺等经营活动进行管理", "维护景区内的公共秩序", []⟩
theorem rule_0a3696357db0_39 (x : Record) :
    review check_0a3696357db0_39 x = .missing ↔ gap check_0a3696357db0_39 x :=
  missing_iff check_0a3696357db0_39 x
example : tests check_0a3696357db0_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第五十六条（节选）　旗县级以上人民政府旅游、安全生产、卫生、食品药品、交通运输、公安、工商、质监、文化、体育等部门应当依法履行旅游安全监管职责，开展安全检查。
并列两项任务
-/
def check_0a3696357db0_56 : Rule := ⟨"旗县级以上人民政府旅游、安全生产、卫生、食品药品、交通运输、公安、工商、质监、文化、体育等部门", "依法履行旅游安全监管职责", "开展安全检查", []⟩
theorem rule_0a3696357db0_56 (x : Record) :
    review check_0a3696357db0_56 x = .missing ↔ gap check_0a3696357db0_56 x :=
  missing_iff check_0a3696357db0_56 x
example : tests check_0a3696357db0_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十八条（节选）　规划行政主管部门应当统筹兼顾，保护已建无线电台（站）、微波通道和无线电监测设施必要的工作环境。
并列两项任务
-/
def check_d214ececace4_18 : Rule := ⟨"规划行政主管部门", "统筹兼顾", "保护已建无线电台（站）、微波通道和无线电监测设施必要的工作环境", []⟩
theorem rule_d214ececace4_18 (x : Record) :
    review check_d214ececace4_18 x = .missing ↔ gap check_d214ececace4_18 x :=
  missing_iff check_d214ececace4_18 x
example : tests check_d214ececace4_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第三十四条（节选）　教育、人力资源和社会保障、住房和城乡建设等有关部门应当加强无障碍环境建设相关领域人才队伍建设，推动无障碍环境建设相关专业学科建设。
并列两项任务
-/
def check_98fb0441b9e6_34 : Rule := ⟨"教育、人力资源和社会保障、住房和城乡建设等有关部门", "加强无障碍环境建设相关领域人才队伍建设", "推动无障碍环境建设相关专业学科建设", []⟩
theorem rule_98fb0441b9e6_34 (x : Record) :
    review check_98fb0441b9e6_34 x = .missing ↔ gap check_98fb0441b9e6_34 x :=
  missing_iff check_98fb0441b9e6_34 x
example : tests check_98fb0441b9e6_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第五十七条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当健全保护未成年人工作联动机制，深化与民政、教育等部门以及共产主义青年团、妇女联合会等其他人民团体、有关社会组织的联系和协作，加强司法保护与法律援助、家庭教育指导等制度机制的衔接；
并列三项任务
-/
def check_061993441a02_57 : Rule := ⟨"公安机关、人民检察院、人民法院和司法行政部门", "健全保护未成年人工作联动机制", "深化与民政、教育等部门以及共产主义青年团、妇女联合会等其他人民团体、有关社会组织的联系和协作", ["加强司法保护与法律援助、家庭教育指导等制度机制的衔接"]⟩
theorem rule_061993441a02_57 (x : Record) :
    review check_061993441a02_57 x = .missing ↔ gap check_061993441a02_57 x :=
  missing_iff check_061993441a02_57 x
example : tests check_061993441a02_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第三条（节选）　公安等有关部门应当配合市场监督管理部门，查处生产、销售假冒伪劣商品行为。
并列两项任务
-/
def check_2593753e4812_3 : Rule := ⟨"公安等有关部门", "配合市场监督管理部门", "查处生产、销售假冒伪劣商品行为", []⟩
theorem rule_2593753e4812_3 (x : Record) :
    review check_2593753e4812_3 x = .missing ↔ gap check_2593753e4812_3 x :=
  missing_iff check_2593753e4812_3 x
example : tests check_2593753e4812_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第六条（节选）　旗县级以上人民政府应当建立健全标准化管理制度，加快发展标准化服务业，培育标准化服务机构；
并列三项任务
-/
def check_b8d13eb8ca14_6 : Rule := ⟨"旗县级以上人民政府", "建立健全标准化管理制度", "加快发展标准化服务业", ["培育标准化服务机构"]⟩
theorem rule_b8d13eb8ca14_6 (x : Record) :
    review check_b8d13eb8ca14_6 x = .missing ↔ gap check_b8d13eb8ca14_6 x :=
  missing_iff check_b8d13eb8ca14_6 x
example : tests check_b8d13eb8ca14_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二十八条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立健全档案安全工作机制，加强档案安全风险管理，提高档案安全应急处置能力。
并列三项任务
-/
def check_83290b3f8b79_28 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立健全档案安全工作机制", "加强档案安全风险管理", ["提高档案安全应急处置能力"]⟩
theorem rule_83290b3f8b79_28 (x : Record) :
    review check_83290b3f8b79_28 x = .missing ↔ gap check_83290b3f8b79_28 x :=
  missing_iff check_83290b3f8b79_28 x
example : tests check_83290b3f8b79_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第四十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当加强档案信息化建设，健全档案信息化管理制度，完善档案信息化基础设施建设。
并列三项任务
-/
def check_83290b3f8b79_42 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "加强档案信息化建设", "健全档案信息化管理制度", ["完善档案信息化基础设施建设"]⟩
theorem rule_83290b3f8b79_42 (x : Record) :
    review check_83290b3f8b79_42 x = .missing ↔ gap check_83290b3f8b79_42 x :=
  missing_iff check_83290b3f8b79_42 x
example : tests check_83290b3f8b79_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第五条（节选）　旗县级以上i人民政府应当推动民用建筑节能技术的开发应用，发展绿色建筑和装配式建筑，改进建筑建造方式，推广可再生能源在建筑中的应用，推进既有民用建筑节能改造。
并列五项任务
-/
def check_10b765ff0dd5_5 : Rule := ⟨"旗县级以上i人民政府", "推动民用建筑节能技术的开发应用", "发展绿色建筑和装配式建筑", ["改进建筑建造方式", "推广可再生能源在建筑中的应用", "推进既有民用建筑节能改造"]⟩
theorem rule_10b765ff0dd5_5 (x : Record) :
    review check_10b765ff0dd5_5 x = .missing ↔ gap check_10b765ff0dd5_5 x :=
  missing_iff check_10b765ff0dd5_5 x
example : tests check_10b765ff0dd5_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第十八条（节选）　旗县级以上人民政府应当推动农村牧区的建筑节能工作，加强城乡结合部既有建筑节能改造和新建建筑能效提升。
并列两项任务
-/
def check_10b765ff0dd5_18 : Rule := ⟨"旗县级以上人民政府", "推动农村牧区的建筑节能工作", "加强城乡结合部既有建筑节能改造和新建建筑能效提升", []⟩
theorem rule_10b765ff0dd5_18 (x : Record) :
    review check_10b765ff0dd5_18 x = .missing ↔ gap check_10b765ff0dd5_18 x :=
  missing_iff check_10b765ff0dd5_18 x
example : tests check_10b765ff0dd5_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第五条（节选）　旗县级以上人民政府应当统筹生态保护红线、环境质量底线、资源利用上线的分区管控，落实生态环境准入清单；
并列两项任务
-/
def check_1e405dbf05f4_5 : Rule := ⟨"旗县级以上人民政府", "统筹生态保护红线、环境质量底线、资源利用上线的分区管控", "落实生态环境准入清单", []⟩
theorem rule_1e405dbf05f4_5 (x : Record) :
    review check_1e405dbf05f4_5 x = .missing ↔ gap check_1e405dbf05f4_5 x :=
  missing_iff check_1e405dbf05f4_5 x
example : tests check_1e405dbf05f4_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当建立健全爱国卫生相关管理制度，组织开展本系统、本单位的爱国卫生工作。
并列两项任务
-/
def check_4cac192cc90b_8 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", "建立健全爱国卫生相关管理制度", "组织开展本系统、本单位的爱国卫生工作", []⟩
theorem rule_4cac192cc90b_8 (x : Record) :
    review check_4cac192cc90b_8 x = .missing ↔ gap check_4cac192cc90b_8 x :=
  missing_iff check_4cac192cc90b_8 x
example : tests check_4cac192cc90b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第十四条（节选）　各级人民政府应当加强城市公共厕所标准化建设和维护管理，设置数量充足、布局合理、厕位比例适当、指引清晰、标识规范的公共厕所；
并列两项任务
-/
def check_4cac192cc90b_14 : Rule := ⟨"各级人民政府", "加强城市公共厕所标准化建设和维护管理", "设置数量充足、布局合理、厕位比例适当、指引清晰、标识规范的公共厕所", []⟩
theorem rule_4cac192cc90b_14 (x : Record) :
    review check_4cac192cc90b_14 x = .missing ↔ gap check_4cac192cc90b_14 x :=
  missing_iff check_4cac192cc90b_14 x
example : tests check_4cac192cc90b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第二十七条（节选）　旗县级以上人民政府应当建立促进绿色低碳发展的激励机制，引导支持社会资本参与投资绿色低碳相关领域；
并列两项任务
-/
def check_9dc84a2dd00b_27 : Rule := ⟨"旗县级以上人民政府", "建立促进绿色低碳发展的激励机制", "引导支持社会资本参与投资绿色低碳相关领域", []⟩
theorem rule_9dc84a2dd00b_27 (x : Record) :
    review check_9dc84a2dd00b_27 x = .missing ↔ gap check_9dc84a2dd00b_27 x :=
  missing_iff check_9dc84a2dd00b_27 x
example : tests check_9dc84a2dd00b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五十九条（节选）　生态环境主管部门、公安机关、检察机关、审判机关应当建立健全多部门分工负责、通力合作的生态环境行政执法与刑事司法衔接工作长效机制，建立完善案件移送、信息通报共享等工作制度。
并列两项任务
-/
def check_9dc84a2dd00b_59 : Rule := ⟨"生态环境主管部门、公安机关、检察机关、审判机关", "建立健全多部门分工负责、通力合作的生态环境行政执法与刑事司法衔接工作长效机制", "建立完善案件移送、信息通报共享等工作制度", []⟩
theorem rule_9dc84a2dd00b_59 (x : Record) :
    review check_9dc84a2dd00b_59 x = .missing ↔ gap check_9dc84a2dd00b_59 x :=
  missing_iff check_9dc84a2dd00b_59 x
example : tests check_9dc84a2dd00b_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第三十三条（节选）　旗县级以上人民政府农牧、市场监督管理部门应当建立畜禽屠宰质量安全追溯协作机制，建立健全联合检查、信息共享等工作机制，加强对畜禽屠宰违法行为的行政执法，强化行政执法和刑事司法双向衔接机制。
并列四项任务
-/
def check_d307f81e550e_33 : Rule := ⟨"旗县级以上人民政府农牧、市场监督管理部门", "建立畜禽屠宰质量安全追溯协作机制", "建立健全联合检查、信息共享等工作机制", ["加强对畜禽屠宰违法行为的行政执法", "强化行政执法和刑事司法双向衔接机制"]⟩
theorem rule_d307f81e550e_33 (x : Record) :
    review check_d307f81e550e_33 x = .missing ↔ gap check_d307f81e550e_33 x :=
  missing_iff check_d307f81e550e_33 x
example : tests check_d307f81e550e_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十二条（节选）　人民检察院应当依法履行法律监督职责，健全参与矛盾纠纷多元化解的工作机制，加强与人民法院、公安机关和有关部门联动配合，强化刑事检察、民事检察、行政检察、公益诉讼检察等工作中的检调对接、检察听证。
并列四项任务
-/
def check_e2f459ca545e_12 : Rule := ⟨"人民检察院", "依法履行法律监督职责", "健全参与矛盾纠纷多元化解的工作机制", ["加强与人民法院、公安机关和有关部门联动配合", "强化刑事检察、民事检察、行政检察、公益诉讼检察等工作中的检调对接、检察听证"]⟩
theorem rule_e2f459ca545e_12 (x : Record) :
    review check_e2f459ca545e_12 x = .missing ↔ gap check_e2f459ca545e_12 x :=
  missing_iff check_e2f459ca545e_12 x
example : tests check_e2f459ca545e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十五条（节选）　嘎查村（居）民委员会应当建立健全人民调解委员会，组织人民调解员、社区工作者、法律顾问、志愿者等及时就地排查、化解矛盾纠纷。
并列两项任务
-/
def check_e2f459ca545e_15 : Rule := ⟨"嘎查村（居）民委员会", "建立健全人民调解委员会", "组织人民调解员、社区工作者、法律顾问、志愿者等及时就地排查、化解矛盾纠纷", []⟩
theorem rule_e2f459ca545e_15 (x : Record) :
    review check_e2f459ca545e_15 x = .missing ↔ gap check_e2f459ca545e_15 x :=
  missing_iff check_e2f459ca545e_15 x
example : tests check_e2f459ca545e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第三十五条（节选）　人民法院应当规范邀请人民调解、律师调解、行业调解等资源入驻人民法院诉讼服务中心，积极参与成诉案件化解工作。
并列两项任务
-/
def check_e2f459ca545e_35 : Rule := ⟨"人民法院", "规范邀请人民调解、律师调解、行业调解等资源入驻人民法院诉讼服务中心", "积极参与成诉案件化解工作", []⟩
theorem rule_e2f459ca545e_35 (x : Record) :
    review check_e2f459ca545e_35 x = .missing ↔ gap check_e2f459ca545e_35 x :=
  missing_iff check_e2f459ca545e_35 x
example : tests check_e2f459ca545e_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第十七条（节选）　旗县级以上人民政府应当推动建立个人诚信记录机制，引导社会成员树立守信意识。
并列两项任务
-/
def check_e5e4a3629762_17 : Rule := ⟨"旗县级以上人民政府", "推动建立个人诚信记录机制", "引导社会成员树立守信意识", []⟩
theorem rule_e5e4a3629762_17 (x : Record) :
    review check_e5e4a3629762_17 x = .missing ↔ gap check_e5e4a3629762_17 x :=
  missing_iff check_e5e4a3629762_17 x
example : tests check_e5e4a3629762_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第五十一条（节选）　旗县级以上人民政府及其公安机关、司法行政、卫生健康、人力资源和社会保障等部门应当加强对禁毒工作人员的职业保护，防范和减少禁毒工作职业风险。
并列两项任务
-/
def check_ebdd3694c9a4_51 : Rule := ⟨"旗县级以上人民政府及其公安机关、司法行政、卫生健康、人力资源和社会保障等部门", "加强对禁毒工作人员的职业保护", "防范和减少禁毒工作职业风险", []⟩
theorem rule_ebdd3694c9a4_51 (x : Record) :
    review check_ebdd3694c9a4_51 x = .missing ↔ gap check_ebdd3694c9a4_51 x :=
  missing_iff check_ebdd3694c9a4_51 x
example : tests check_ebdd3694c9a4_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二十六条（节选）　自治区人民政府发展改革、科学技术、教育等有关部门应当建立健全重大科技基础设施和大型科研仪器设备开放共享机制，支持科技文献、科技数据等共享平台建设，促进科技资源有效利用。
并列三项任务
-/
def check_455e1f8db19a_26 : Rule := ⟨"自治区人民政府发展改革、科学技术、教育等有关部门", "建立健全重大科技基础设施和大型科研仪器设备开放共享机制", "支持科技文献、科技数据等共享平台建设", ["促进科技资源有效利用"]⟩
theorem rule_455e1f8db19a_26 (x : Record) :
    review check_455e1f8db19a_26 x = .missing ↔ gap check_455e1f8db19a_26 x :=
  missing_iff check_455e1f8db19a_26 x
example : tests check_455e1f8db19a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第三十六条（节选）　企业应当加强研究开发、生产经营和成果转化活动中的知识产权事务管理，提升高质量知识产权创造能力，提高企业市场竞争能力。
并列三项任务
-/
def check_455e1f8db19a_36 : Rule := ⟨"企业", "加强研究开发、生产经营和成果转化活动中的知识产权事务管理", "提升高质量知识产权创造能力", ["提高企业市场竞争能力"]⟩
theorem rule_455e1f8db19a_36 (x : Record) :
    review check_455e1f8db19a_36 x = .missing ↔ gap check_455e1f8db19a_36 x :=
  missing_iff check_455e1f8db19a_36 x
example : tests check_455e1f8db19a_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第四十六条（节选）　自治区人民政府和盟行政公署、设区的市人民政府应当建立健全科学技术人才和团队引育制度，拓宽柔性引才路径，支持引育高层次人才和急需紧缺人才。
并列三项任务
-/
def check_455e1f8db19a_46 : Rule := ⟨"自治区人民政府和盟行政公署、设区的市人民政府", "建立健全科学技术人才和团队引育制度", "拓宽柔性引才路径", ["支持引育高层次人才和急需紧缺人才"]⟩
theorem rule_455e1f8db19a_46 (x : Record) :
    review check_455e1f8db19a_46 x = .missing ↔ gap check_455e1f8db19a_46 x :=
  missing_iff check_455e1f8db19a_46 x
example : tests check_455e1f8db19a_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第七十二条（节选）　旗县级以上人民政府财政、审计、科学技术等部门应当加强财会监督、审计监督与日常监督的贯通协调，实行监督检查信息共享、结果互认。
并列两项任务
-/
def check_455e1f8db19a_72 : Rule := ⟨"旗县级以上人民政府财政、审计、科学技术等部门", "加强财会监督、审计监督与日常监督的贯通协调", "实行监督检查信息共享、结果互认", []⟩
theorem rule_455e1f8db19a_72 (x : Record) :
    review check_455e1f8db19a_72 x = .missing ↔ gap check_455e1f8db19a_72 x :=
  missing_iff check_455e1f8db19a_72 x
example : tests check_455e1f8db19a_72 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十四条（节选）　苏木乡镇人民政府、街道办事处、嘎查村民委员会、居民委员会应当开展精神文明建设活动，推进宪法、法律法规和政策的学习宣传，倡导移风易俗，推动形成文明乡风、良好家风、淳朴民风。
并列四项任务
-/
def check_18b607b76238_44 : Rule := ⟨"苏木乡镇人民政府、街道办事处、嘎查村民委员会、居民委员会", "开展精神文明建设活动", "推进宪法、法律法规和政策的学习宣传", ["倡导移风易俗", "推动形成文明乡风、良好家风、淳朴民风"]⟩
theorem rule_18b607b76238_44 (x : Record) :
    review check_18b607b76238_44 x = .missing ↔ gap check_18b607b76238_44 x :=
  missing_iff check_18b607b76238_44 x
example : tests check_18b607b76238_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第二十二条（节选）　旗县级以上人民政府应当鼓励农业信息化建设，提高粮食生产信息化、智能化水平，推进智慧农业发展。
并列三项任务
-/
def check_feef28811da8_22 : Rule := ⟨"旗县级以上人民政府", "鼓励农业信息化建设", "提高粮食生产信息化、智能化水平", ["推进智慧农业发展"]⟩
theorem rule_feef28811da8_22 (x : Record) :
    review check_feef28811da8_22 x = .missing ↔ gap check_feef28811da8_22 x :=
  missing_iff check_feef28811da8_22 x
example : tests check_feef28811da8_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第二十七条（节选）　旗县级以上人民政府应当落实政策性农业保险制度，规范保费补贴管理；
并列两项任务
-/
def check_feef28811da8_27 : Rule := ⟨"旗县级以上人民政府", "落实政策性农业保险制度", "规范保费补贴管理", []⟩
theorem rule_feef28811da8_27 (x : Record) :
    review check_feef28811da8_27 x = .missing ↔ gap check_feef28811da8_27 x :=
  missing_iff check_feef28811da8_27 x
example : tests check_feef28811da8_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第八条（节选）　精神障碍患者的监护人应当履行监护职责，维护精神障碍患者的合法权益。
并列两项任务
-/
def check_b498fa8ea938_8 : Rule := ⟨"精神障碍患者的监护人", "履行监护职责", "维护精神障碍患者的合法权益", []⟩
theorem rule_b498fa8ea938_8 (x : Record) :
    review check_b498fa8ea938_8 x = .missing ↔ gap check_b498fa8ea938_8 x :=
  missing_iff check_b498fa8ea938_8 x
example : tests check_b498fa8ea938_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第十八条（节选）　旗县级以上人民政府应当支持红十字会开展遗体和人体器官捐献工作，保障相关工作经费。
并列两项任务
-/
def check_6d56e5c5938b_18 : Rule := ⟨"旗县级以上人民政府", "支持红十字会开展遗体和人体器官捐献工作", "保障相关工作经费", []⟩
theorem rule_6d56e5c5938b_18 (x : Record) :
    review check_6d56e5c5938b_18 x = .missing ↔ gap check_6d56e5c5938b_18 x :=
  missing_iff check_6d56e5c5938b_18 x
example : tests check_6d56e5c5938b_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第十七条（节选）　旗县级以上人民政府林业和草原、农牧等部门应当加强饲草流通、配送体系建设，构建饲草产业产销对接信息平台，提高饲草生产经营全过程信息化水平。
并列三项任务
-/
def check_8c196b277867_17 : Rule := ⟨"旗县级以上人民政府林业和草原、农牧等部门", "加强饲草流通、配送体系建设", "构建饲草产业产销对接信息平台", ["提高饲草生产经营全过程信息化水平"]⟩
theorem rule_8c196b277867_17 (x : Record) :
    review check_8c196b277867_17 x = .missing ↔ gap check_8c196b277867_17 x :=
  missing_iff check_8c196b277867_17 x
example : tests check_8c196b277867_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十二条（节选）　旗县级以上人民政府农牧、生态环境、市场监督管理等部门应当建立肉类产品标准化管理体系，推动畜禽饲养管理、屠宰质量管理、动物疫病强制免疫、粪污资源化利用等方面技术规范的实施，促进畜禽繁育、养殖、屠宰、加工、配送、销售全流程标准化。
并列三项任务
-/
def check_8c196b277867_32 : Rule := ⟨"旗县级以上人民政府农牧、生态环境、市场监督管理等部门", "建立肉类产品标准化管理体系", "推动畜禽饲养管理、屠宰质量管理、动物疫病强制免疫、粪污资源化利用等方面技术规范的实施", ["促进畜禽繁育、养殖、屠宰、加工、配送、销售全流程标准化"]⟩
theorem rule_8c196b277867_32 (x : Record) :
    review check_8c196b277867_32 x = .missing ↔ gap check_8c196b277867_32 x :=
  missing_iff check_8c196b277867_32 x
example : tests check_8c196b277867_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十四条（节选）　旗县级以上人民政府及相关部门应当优化涉企服务，健全并完善内蒙古农牧业企业服务平台，推动企业上市；
并列三项任务
-/
def check_8c196b277867_34 : Rule := ⟨"旗县级以上人民政府及相关部门", "优化涉企服务", "健全并完善内蒙古农牧业企业服务平台", ["推动企业上市"]⟩
theorem rule_8c196b277867_34 (x : Record) :
    review check_8c196b277867_34 x = .missing ↔ gap check_8c196b277867_34 x :=
  missing_iff check_8c196b277867_34 x
example : tests check_8c196b277867_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十六条（节选）　肉业行业协会的登记管理机关、行业管理部门、相关职能部门应当建立综合监管机制，加强对行业协会的监管和指导，促进肉业行业协会健康有序发展。
并列三项任务
-/
def check_8c196b277867_36 : Rule := ⟨"肉业行业协会的登记管理机关、行业管理部门、相关职能部门", "建立综合监管机制", "加强对行业协会的监管和指导", ["促进肉业行业协会健康有序发展"]⟩
theorem rule_8c196b277867_36 (x : Record) :
    review check_8c196b277867_36 x = .missing ↔ gap check_8c196b277867_36 x :=
  missing_iff check_8c196b277867_36 x
example : tests check_8c196b277867_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十九条（节选）　旗县级以上人民政府及农牧、发展改革、工业和信息化、商务、市场监督管理等部门应当开展养殖、屠宰、加工、疫病防控、生态环保、流通及质量安全等监测预警，实施动态监测数据共享。
并列两项任务
-/
def check_8c196b277867_39 : Rule := ⟨"旗县级以上人民政府及农牧、发展改革、工业和信息化、商务、市场监督管理等部门", "开展养殖、屠宰、加工、疫病防控、生态环保、流通及质量安全等监测预警", "实施动态监测数据共享", []⟩
theorem rule_8c196b277867_39 (x : Record) :
    review check_8c196b277867_39 x = .missing ↔ gap check_8c196b277867_39 x :=
  missing_iff check_8c196b277867_39 x
example : tests check_8c196b277867_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十四条（节选）　地震灾区的各级人民政府应当支持、配合、协助地震灾害损失调查评估工作，提供真实可靠的资料和必要的生活、交通条件保障。
并列两项任务
-/
def check_92768b507d8b_44 : Rule := ⟨"地震灾区的各级人民政府", "支持、配合、协助地震灾害损失调查评估工作", "提供真实可靠的资料和必要的生活、交通条件保障", []⟩
theorem rule_92768b507d8b_44 (x : Record) :
    review check_92768b507d8b_44 x = .missing ↔ gap check_92768b507d8b_44 x :=
  missing_iff check_92768b507d8b_44 x
example : tests check_92768b507d8b_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第四条（节选）　各级人民代表大会、旗县级以上人民代表大会常务委员会应当依法履行预算审查监督职责，建立健全预算审查监督制度，加强预算审查监督机构和队伍建设。
并列三项任务
-/
def check_2d1d29bf5950_4 : Rule := ⟨"各级人民代表大会、旗县级以上人民代表大会常务委员会", "依法履行预算审查监督职责", "建立健全预算审查监督制度", ["加强预算审查监督机构和队伍建设"]⟩
theorem rule_2d1d29bf5950_4 (x : Record) :
    review check_2d1d29bf5950_4 x = .missing ↔ gap check_2d1d29bf5950_4 x :=
  missing_iff check_2d1d29bf5950_4 x
example : tests check_2d1d29bf5950_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第二十九条（节选）　各级人民政府、各部门、各单位应当建立健全绩效管理结果反馈、问题整改、通报、报告等机制，加强绩效管理结果应用。
并列两项任务
-/
def check_dab818efd14d_29 : Rule := ⟨"各级人民政府、各部门、各单位", "建立健全绩效管理结果反馈、问题整改、通报、报告等机制", "加强绩效管理结果应用", []⟩
theorem rule_dab818efd14d_29 (x : Record) :
    review check_dab818efd14d_29 x = .missing ↔ gap check_dab818efd14d_29 x :=
  missing_iff check_dab818efd14d_29 x
example : tests check_dab818efd14d_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第三十四条（节选）　各级人民政府、各部门、各单位应当依法履行财会监督职责，加强预算管理监督，推进全面实施预算绩效管理。
并列三项任务
-/
def check_dab818efd14d_34 : Rule := ⟨"各级人民政府、各部门、各单位", "依法履行财会监督职责", "加强预算管理监督", ["推进全面实施预算绩效管理"]⟩
theorem rule_dab818efd14d_34 (x : Record) :
    review check_dab818efd14d_34 x = .missing ↔ gap check_dab818efd14d_34 x :=
  missing_iff check_dab818efd14d_34 x
example : tests check_dab818efd14d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第七条（节选）　交通运输主管部门、高速公路经营者应当公布投诉举报电话，接受社会监督。
并列两项任务
-/
def check_3e52f676acb8_7 : Rule := ⟨"交通运输主管部门、高速公路经营者", "公布投诉举报电话", "接受社会监督", []⟩
theorem rule_3e52f676acb8_7 (x : Record) :
    review check_3e52f676acb8_7 x = .missing ↔ gap check_3e52f676acb8_7 x :=
  missing_iff check_3e52f676acb8_7 x
example : tests check_3e52f676acb8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第五条（节选）　旗县级以上人民政府应当建立黑土地保护协调机制，加强协调指导，明确工作责任，推动黑土地保护工作落实。
并列四项任务
-/
def check_25dcaf5699e7_5 : Rule := ⟨"旗县级以上人民政府", "建立黑土地保护协调机制", "加强协调指导", ["明确工作责任", "推动黑土地保护工作落实"]⟩
theorem rule_25dcaf5699e7_5 (x : Record) :
    review check_25dcaf5699e7_5 x = .missing ↔ gap check_25dcaf5699e7_5 x :=
  missing_iff check_25dcaf5699e7_5 x
example : tests check_25dcaf5699e7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
