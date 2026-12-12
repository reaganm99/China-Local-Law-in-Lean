import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十三条（节选）　人力资源和社会保障部门应当加强对人力资源市场的管理，规范人力资源服务活动，建立公平公正、规范有序的人力资源市场环境；
并列三项任务
-/
def check_b18b82cdcd80_13 : Rule := ⟨"人力资源和社会保障部门", "加强对人力资源市场的管理", "规范人力资源服务活动", ["建立公平公正、规范有序的人力资源市场环境"]⟩
theorem rule_b18b82cdcd80_13 (x : Record) :
    review check_b18b82cdcd80_13 x = .missing ↔ gap check_b18b82cdcd80_13 x :=
  missing_iff check_b18b82cdcd80_13 x
example : tests check_b18b82cdcd80_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十三条（节选）　市、县级市（区）人民政府及其有关部门应当创新政务服务方式，加强业务协同办理，优化政务服务流程，推动线上和线下融合办理，提升政务服务标准化、规范化、便利化水平。
并列五项任务
-/
def check_b18b82cdcd80_23 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "创新政务服务方式", "加强业务协同办理", ["优化政务服务流程", "推动线上和线下融合办理", "提升政务服务标准化、规范化、便利化水平"]⟩
theorem rule_b18b82cdcd80_23 (x : Record) :
    review check_b18b82cdcd80_23 x = .missing ↔ gap check_b18b82cdcd80_23 x :=
  missing_iff check_b18b82cdcd80_23 x
example : tests check_b18b82cdcd80_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当建立帮办代办服务专班，健全帮办代办与综合受理工作联动机制。
并列两项任务
-/
def check_b18b82cdcd80_29 : Rule := ⟨"市、县级市（区）人民政府", "建立帮办代办服务专班", "健全帮办代办与综合受理工作联动机制", []⟩
theorem rule_b18b82cdcd80_29 (x : Record) :
    review check_b18b82cdcd80_29 x = .missing ↔ gap check_b18b82cdcd80_29 x :=
  missing_iff check_b18b82cdcd80_29 x
example : tests check_b18b82cdcd80_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十二条（节选）　市、县级市（区）人民政府应当健全住房市场体系和住房保障体系，统筹考虑公共配套，改善居住条件。
并列三项任务
-/
def check_b18b82cdcd80_42 : Rule := ⟨"市、县级市（区）人民政府", "健全住房市场体系和住房保障体系", "统筹考虑公共配套", ["改善居住条件"]⟩
theorem rule_b18b82cdcd80_42 (x : Record) :
    review check_b18b82cdcd80_42 x = .missing ↔ gap check_b18b82cdcd80_42 x :=
  missing_iff check_b18b82cdcd80_42 x
example : tests check_b18b82cdcd80_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十四条（节选）　企业应当加强对职工的人文关怀，定期组织开展多种形式的文体活动。
并列两项任务
-/
def check_b18b82cdcd80_44 : Rule := ⟨"企业", "加强对职工的人文关怀", "定期组织开展多种形式的文体活动", []⟩
theorem rule_b18b82cdcd80_44 (x : Record) :
    review check_b18b82cdcd80_44 x = .missing ↔ gap check_b18b82cdcd80_44 x :=
  missing_iff check_b18b82cdcd80_44 x
example : tests check_b18b82cdcd80_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第四十六条（节选）　市有关部门应当依法制定本行业、本领域行政检查单，明确检查内容、检查方式和检查标准等。
并列两项任务
-/
def check_b18b82cdcd80_46 : Rule := ⟨"市有关部门", "依法制定本行业、本领域行政检查单", "明确检查内容、检查方式和检查标准等", []⟩
theorem rule_b18b82cdcd80_46 (x : Record) :
    review check_b18b82cdcd80_46 x = .missing ↔ gap check_b18b82cdcd80_46 x :=
  missing_iff check_b18b82cdcd80_46 x
example : tests check_b18b82cdcd80_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十条（节选）　有关部门应当加强对本部门行政执法人员的业务培训和指导，提升行政执法能力。
并列两项任务
-/
def check_b18b82cdcd80_50 : Rule := ⟨"有关部门", "加强对本部门行政执法人员的业务培训和指导", "提升行政执法能力", []⟩
theorem rule_b18b82cdcd80_50 (x : Record) :
    review check_b18b82cdcd80_50 x = .missing ↔ gap check_b18b82cdcd80_50 x :=
  missing_iff check_b18b82cdcd80_50 x
example : tests check_b18b82cdcd80_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十二条（节选）　市、县级市（区）人民政府及其有关部门应当优化律师、公证、司法鉴定、调解、仲裁等法律服务资源配置，保障公共法律服务供给，加快建设覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系。
并列三项任务
-/
def check_b18b82cdcd80_52 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "优化律师、公证、司法鉴定、调解、仲裁等法律服务资源配置", "保障公共法律服务供给", ["加快建设覆盖城乡、便捷高效、均等普惠的现代公共法律服务体系"]⟩
theorem rule_b18b82cdcd80_52 (x : Record) :
    review check_b18b82cdcd80_52 x = .missing ↔ gap check_b18b82cdcd80_52 x :=
  missing_iff check_b18b82cdcd80_52 x
example : tests check_b18b82cdcd80_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十三条（节选）　公安机关、人民检察院、人民法院应当加强沟通协作，建立健全联动打击拒不执行判决、裁定违法犯罪工作机制。
并列两项任务
-/
def check_b18b82cdcd80_53 : Rule := ⟨"公安机关、人民检察院、人民法院", "加强沟通协作", "建立健全联动打击拒不执行判决、裁定违法犯罪工作机制", []⟩
theorem rule_b18b82cdcd80_53 (x : Record) :
    review check_b18b82cdcd80_53 x = .missing ↔ gap check_b18b82cdcd80_53 x :=
  missing_iff check_b18b82cdcd80_53 x
example : tests check_b18b82cdcd80_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第五十四条（节选）　人民法院应当加强破产审判专业化建设，健全执行案件移送破产审查工作机制，推进预重整和个人债务清理，完善市场主体救治和退出机制。
并列四项任务
-/
def check_b18b82cdcd80_54 : Rule := ⟨"人民法院", "加强破产审判专业化建设", "健全执行案件移送破产审查工作机制", ["推进预重整和个人债务清理", "完善市场主体救治和退出机制"]⟩
theorem rule_b18b82cdcd80_54 (x : Record) :
    review check_b18b82cdcd80_54 x = .missing ↔ gap check_b18b82cdcd80_54 x :=
  missing_iff check_b18b82cdcd80_54 x
example : tests check_b18b82cdcd80_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第七条（节选）　物业服务行业协会应当加强行业自律管理，规范从业行为，引导诚信经营，维护物业服务企业的合法权益；
并列四项任务
-/
def check_c919c7221288_7 : Rule := ⟨"物业服务行业协会", "加强行业自律管理", "规范从业行为", ["引导诚信经营", "维护物业服务企业的合法权益"]⟩
theorem rule_c919c7221288_7 (x : Record) :
    review check_c919c7221288_7 x = .missing ↔ gap check_c919c7221288_7 x :=
  missing_iff check_c919c7221288_7 x
example : tests check_c919c7221288_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第十五条（节选）　县级市（区）住宅物业管理主管部门应当加强对业主委员会的指导，组织业主委员会成员进行培训，提高住宅物业管理水平。
并列三项任务
-/
def check_c919c7221288_15 : Rule := ⟨"县级市（区）住宅物业管理主管部门", "加强对业主委员会的指导", "组织业主委员会成员进行培训", ["提高住宅物业管理水平"]⟩
theorem rule_c919c7221288_15 (x : Record) :
    review check_c919c7221288_15 x = .missing ↔ gap check_c919c7221288_15 x :=
  missing_iff check_c919c7221288_15 x
example : tests check_c919c7221288_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第八条（节选）　市、县级市（区）人民政府、体育主管部门和其他有关部门应当加强全民健身教育宣传，推广科学健身方法，倡导健康理念。
并列三项任务
-/
def check_213cdfb1590b_8 : Rule := ⟨"市、县级市（区）人民政府、体育主管部门和其他有关部门", "加强全民健身教育宣传", "推广科学健身方法", ["倡导健康理念"]⟩
theorem rule_213cdfb1590b_8 (x : Record) :
    review check_213cdfb1590b_8 x = .missing ↔ gap check_213cdfb1590b_8 x :=
  missing_iff check_213cdfb1590b_8 x
example : tests check_213cdfb1590b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十一条（节选）　市、县级市（区）人民政府应当加强全民健身场地设施的规划、建设、管理，发挥全民健身场地设施功能。
并列两项任务
-/
def check_213cdfb1590b_11 : Rule := ⟨"市、县级市（区）人民政府", "加强全民健身场地设施的规划、建设、管理", "发挥全民健身场地设施功能", []⟩
theorem rule_213cdfb1590b_11 (x : Record) :
    review check_213cdfb1590b_11 x = .missing ↔ gap check_213cdfb1590b_11 x :=
  missing_iff check_213cdfb1590b_11 x
example : tests check_213cdfb1590b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三十三条（节选）　体育主管部门、民政部门应当规范体育社会组织的运行、管理、监督和评估，支持其举办体育赛事活动、开展技能培训、科学健身指导、志愿服务等，提升体育社会组织的公共服务能力。
并列三项任务
-/
def check_213cdfb1590b_33 : Rule := ⟨"体育主管部门、民政部门", "规范体育社会组织的运行、管理、监督和评估", "支持其举办体育赛事活动、开展技能培训、科学健身指导、志愿服务等", ["提升体育社会组织的公共服务能力"]⟩
theorem rule_213cdfb1590b_33 (x : Record) :
    review check_213cdfb1590b_33 x = .missing ↔ gap check_213cdfb1590b_33 x :=
  missing_iff check_213cdfb1590b_33 x
example : tests check_213cdfb1590b_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三十五条（节选）　体育主管部门应当加强对社会体育指导员的管理、指导、监督，优化社会体育指导员等级制度，建立健全社会体育指导员注册、培训、退出和激励评价机制；
并列三项任务
-/
def check_213cdfb1590b_35 : Rule := ⟨"体育主管部门", "加强对社会体育指导员的管理、指导、监督", "优化社会体育指导员等级制度", ["建立健全社会体育指导员注册、培训、退出和激励评价机制"]⟩
theorem rule_213cdfb1590b_35 (x : Record) :
    review check_213cdfb1590b_35 x = .missing ↔ gap check_213cdfb1590b_35 x :=
  missing_iff check_213cdfb1590b_35 x
example : tests check_213cdfb1590b_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四十一条（节选）　市、县级市（区）人民政府应当采取措施，推动建设兼顾老年人需求的智慧社会。
并列两项任务
-/
def check_7ba8c41acfe3_41 : Rule := ⟨"市、县级市（区）人民政府", "采取措施", "推动建设兼顾老年人需求的智慧社会", []⟩
theorem rule_7ba8c41acfe3_41 (x : Record) :
    review check_7ba8c41acfe3_41 x = .missing ↔ gap check_7ba8c41acfe3_41 x :=
  missing_iff check_7ba8c41acfe3_41 x
example : tests check_7ba8c41acfe3_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四十二条（节选）　市人民政府应当建立全市统一的智慧养老服务管理平台，整合养老服务信息与户籍、医疗、社会保险、社会救助、老年人健康数据等信息，推动跨部门信息共享和工作协同；
并列三项任务
-/
def check_7ba8c41acfe3_42 : Rule := ⟨"市人民政府", "建立全市统一的智慧养老服务管理平台", "整合养老服务信息与户籍、医疗、社会保险、社会救助、老年人健康数据等信息", ["推动跨部门信息共享和工作协同"]⟩
theorem rule_7ba8c41acfe3_42 (x : Record) :
    review check_7ba8c41acfe3_42 x = .missing ↔ gap check_7ba8c41acfe3_42 x :=
  missing_iff check_7ba8c41acfe3_42 x
example : tests check_7ba8c41acfe3_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四十五条（节选）　市、县级市（区）人民政府应当加强对老年人的法治宣传教育，提高老年人对传销、诈骗、非法集资等违法犯罪行为的识别和防范能力。
并列两项任务
-/
def check_7ba8c41acfe3_45 : Rule := ⟨"市、县级市（区）人民政府", "加强对老年人的法治宣传教育", "提高老年人对传销、诈骗、非法集资等违法犯罪行为的识别和防范能力", []⟩
theorem rule_7ba8c41acfe3_45 (x : Record) :
    review check_7ba8c41acfe3_45 x = .missing ↔ gap check_7ba8c41acfe3_45 x :=
  missing_iff check_7ba8c41acfe3_45 x
example : tests check_7ba8c41acfe3_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第五条（节选）　村民委员会、涉农居民委员会应当协助做好农业面源污染防治相关工作，推动将农业面源污染防治要求纳入村规民约、居民公约。
并列两项任务
-/
def check_ffefa8f52340_5 : Rule := ⟨"村民委员会、涉农居民委员会", "协助做好农业面源污染防治相关工作", "推动将农业面源污染防治要求纳入村规民约、居民公约", []⟩
theorem rule_ffefa8f52340_5 (x : Record) :
    review check_ffefa8f52340_5 x = .missing ↔ gap check_ffefa8f52340_5 x :=
  missing_iff check_ffefa8f52340_5 x
example : tests check_ffefa8f52340_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十一条（节选）　市、县级市（区）人民政府应当采取农业废弃物回收、资源化利用、无害化处理等措施，提高农业废弃物再利用和资源化水平。
并列两项任务
-/
def check_ffefa8f52340_21 : Rule := ⟨"市、县级市（区）人民政府", "采取农业废弃物回收、资源化利用、无害化处理等措施", "提高农业废弃物再利用和资源化水平", []⟩
theorem rule_ffefa8f52340_21 (x : Record) :
    review check_ffefa8f52340_21 x = .missing ↔ gap check_ffefa8f52340_21 x :=
  missing_iff check_ffefa8f52340_21 x
example : tests check_ffefa8f52340_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十二条（节选）　市、县级市（区）人民政府应当建立完善农作物秸秆综合利用体系，推进农作物秸秆肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用。
并列两项任务
-/
def check_ffefa8f52340_22 : Rule := ⟨"市、县级市（区）人民政府", "建立完善农作物秸秆综合利用体系", "推进农作物秸秆肥料化、饲料化、能源化、工业原料化、食用菌基料化等综合利用", []⟩
theorem rule_ffefa8f52340_22 (x : Record) :
    review check_ffefa8f52340_22 x = .missing ↔ gap check_ffefa8f52340_22 x :=
  missing_iff check_ffefa8f52340_22 x
example : tests check_ffefa8f52340_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十一条（节选）　市、县级市（区）人民政府应当采取财政支持和金融、科技、人才扶持等措施，引导农业生产经营者参与农业面源污染防治工作。
并列两项任务
-/
def check_ffefa8f52340_31 : Rule := ⟨"市、县级市（区）人民政府", "采取财政支持和金融、科技、人才扶持等措施", "引导农业生产经营者参与农业面源污染防治工作", []⟩
theorem rule_ffefa8f52340_31 (x : Record) :
    review check_ffefa8f52340_31 x = .missing ↔ gap check_ffefa8f52340_31 x :=
  missing_iff check_ffefa8f52340_31 x
example : tests check_ffefa8f52340_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当加强农业面源污染防治和农业清洁生产专业技术人才队伍建设，促进技术研究和成果转化、推广。
并列两项任务
-/
def check_ffefa8f52340_33 : Rule := ⟨"市、县级市（区）人民政府", "加强农业面源污染防治和农业清洁生产专业技术人才队伍建设", "促进技术研究和成果转化、推广", []⟩
theorem rule_ffefa8f52340_33 (x : Record) :
    review check_ffefa8f52340_33 x = .missing ↔ gap check_ffefa8f52340_33 x :=
  missing_iff check_ffefa8f52340_33 x
example : tests check_ffefa8f52340_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第七条（节选）　市、县级市（区）人民政府应当安排历史文化名城名镇专项保护经费，保障历史文化名城名镇保护的普查、抢险、规划编制、修缮补助、学术研究、奖励等工作。
并列两项任务
-/
def check_906544868dc1_7 : Rule := ⟨"市、县级市（区）人民政府", "安排历史文化名城名镇专项保护经费", "保障历史文化名城名镇保护的普查、抢险、规划编制、修缮补助、学术研究、奖励等工作", []⟩
theorem rule_906544868dc1_7 (x : Record) :
    review check_906544868dc1_7 x = .missing ↔ gap check_906544868dc1_7 x :=
  missing_iff check_906544868dc1_7 x
example : tests check_906544868dc1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四十五条（节选）　市、县级市（区）、镇人民政府应当组织开展多种形式的宣传，普及历史文化名城名镇保护的相关知识，引导公众参与历史文化名城名镇保护工作。
并列三项任务
-/
def check_906544868dc1_45 : Rule := ⟨"市、县级市（区）、镇人民政府", "组织开展多种形式的宣传", "普及历史文化名城名镇保护的相关知识", ["引导公众参与历史文化名城名镇保护工作"]⟩
theorem rule_906544868dc1_45 (x : Record) :
    review check_906544868dc1_45 x = .missing ↔ gap check_906544868dc1_45 x :=
  missing_iff check_906544868dc1_45 x
example : tests check_906544868dc1_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十三条（节选）　市和兴化市、海陵区、姜堰区人民政府应当加强垛田传统农业文化的保护和传承，组织开展与垛田有关的传统农耕技术、生产工具、地方民俗、民间典故等历史文化遗产的收集、整理、挖掘和研究等工作。
并列两项任务
-/
def check_3da8cfe813da_23 : Rule := ⟨"市和兴化市、海陵区、姜堰区人民政府", "加强垛田传统农业文化的保护和传承", "组织开展与垛田有关的传统农耕技术、生产工具、地方民俗、民间典故等历史文化遗产的收集、整理、挖掘和研究等工作", []⟩
theorem rule_3da8cfe813da_23 (x : Record) :
    review check_3da8cfe813da_23 x = .missing ↔ gap check_3da8cfe813da_23 x :=
  missing_iff check_3da8cfe813da_23 x
example : tests check_3da8cfe813da_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十五条（节选）　市和兴化市、海陵区、姜堰区教育部门应当组织中小学校开展与垛田相关的教学和劳动实践活动，提高青少年对垛田及其传统农业文化的认知水平。
并列两项任务
-/
def check_3da8cfe813da_25 : Rule := ⟨"市和兴化市、海陵区、姜堰区教育部门", "组织中小学校开展与垛田相关的教学和劳动实践活动", "提高青少年对垛田及其传统农业文化的认知水平", []⟩
theorem rule_3da8cfe813da_25 (x : Record) :
    review check_3da8cfe813da_25 x = .missing ↔ gap check_3da8cfe813da_25 x :=
  missing_iff check_3da8cfe813da_25 x
example : tests check_3da8cfe813da_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第四条（节选）　市、区人民政府应当加强对烟花爆竹燃放管理工作的组织领导，协调解决烟花爆竹燃放管理工作中的重大事项，保障烟花爆竹燃放管理工作经费。
并列三项任务
-/
def check_2141999e58a5_4 : Rule := ⟨"市、区人民政府", "加强对烟花爆竹燃放管理工作的组织领导", "协调解决烟花爆竹燃放管理工作中的重大事项", ["保障烟花爆竹燃放管理工作经费"]⟩
theorem rule_2141999e58a5_4 (x : Record) :
    review check_2141999e58a5_4 x = .missing ↔ gap check_2141999e58a5_4 x :=
  missing_iff check_2141999e58a5_4 x
example : tests check_2141999e58a5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第六条（节选）　村民委员会、居民委员会、物业服务人应当加强烟花爆竹燃放管理的宣传，引导村民、居民、业主自觉遵守烟花爆竹燃放管理有关规定。
并列两项任务
-/
def check_2141999e58a5_6 : Rule := ⟨"村民委员会、居民委员会、物业服务人", "加强烟花爆竹燃放管理的宣传", "引导村民、居民、业主自觉遵守烟花爆竹燃放管理有关规定", []⟩
theorem rule_2141999e58a5_6 (x : Record) :
    review check_2141999e58a5_6 x = .missing ↔ gap check_2141999e58a5_6 x :=
  missing_iff check_2141999e58a5_6 x
example : tests check_2141999e58a5_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对本行政区域内房屋安全管理工作的领导，建立健全房屋安全管理工作体系和机制，建立房屋安全管理联席会议制度，协调解决房屋安全管理工作中的重要问题。
并列四项任务
-/
def check_37e02e8eeca7_4 : Rule := ⟨"市、县级市（区）人民政府", "加强对本行政区域内房屋安全管理工作的领导", "建立健全房屋安全管理工作体系和机制", ["建立房屋安全管理联席会议制度", "协调解决房屋安全管理工作中的重要问题"]⟩
theorem rule_37e02e8eeca7_4 (x : Record) :
    review check_37e02e8eeca7_4 x = .missing ↔ gap check_37e02e8eeca7_4 x :=
  missing_iff check_37e02e8eeca7_4 x
example : tests check_37e02e8eeca7_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第三十条（节选）　市、县级市（区）人民政府应当编制房屋安全应急预案，定期组织应急处置培训和演练。
并列两项任务
-/
def check_37e02e8eeca7_30 : Rule := ⟨"市、县级市（区）人民政府", "编制房屋安全应急预案", "定期组织应急处置培训和演练", []⟩
theorem rule_37e02e8eeca7_30 (x : Record) :
    review check_37e02e8eeca7_30 x = .missing ↔ gap check_37e02e8eeca7_30 x :=
  missing_iff check_37e02e8eeca7_30 x
example : tests check_37e02e8eeca7_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位、社会组织应当加强文明行为宣传和教育，提高公民文明素养。
并列两项任务
-/
def check_d81e3b84bb66_6 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织", "加强文明行为宣传和教育", "提高公民文明素养", []⟩
theorem rule_d81e3b84bb66_6 (x : Record) :
    review check_d81e3b84bb66_6 x = .missing ↔ gap check_d81e3b84bb66_6 x :=
  missing_iff check_d81e3b84bb66_6 x
example : tests check_d81e3b84bb66_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十一条（节选）　标准化行政主管部门和有关行政主管部门应当组织开展标准化试点示范，促进标准实施；
并列两项任务
-/
def check_8b345bf64c37_21 : Rule := ⟨"标准化行政主管部门和有关行政主管部门", "组织开展标准化试点示范", "促进标准实施", []⟩
theorem rule_8b345bf64c37_21 (x : Record) :
    review check_8b345bf64c37_21 x = .missing ↔ gap check_8b345bf64c37_21 x :=
  missing_iff check_8b345bf64c37_21 x
example : tests check_8b345bf64c37_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十三条（节选）　市、县级市（区）人民政府应当推动实施标准化战略，提升经济社会各领域的标准化水平。
并列两项任务
-/
def check_8b345bf64c37_23 : Rule := ⟨"市、县级市（区）人民政府", "推动实施标准化战略", "提升经济社会各领域的标准化水平", []⟩
theorem rule_8b345bf64c37_23 (x : Record) :
    review check_8b345bf64c37_23 x = .missing ↔ gap check_8b345bf64c37_23 x :=
  missing_iff check_8b345bf64c37_23 x
example : tests check_8b345bf64c37_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十一条（节选）　标准化行政主管部门应当组织企业、社会团体等开展标准化培训与交流，提升企业、社会团体标准化水平。
并列两项任务
-/
def check_8b345bf64c37_31 : Rule := ⟨"标准化行政主管部门", "组织企业、社会团体等开展标准化培训与交流", "提升企业、社会团体标准化水平", []⟩
theorem rule_8b345bf64c37_31 (x : Record) :
    review check_8b345bf64c37_31 x = .missing ↔ gap check_8b345bf64c37_31 x :=
  missing_iff check_8b345bf64c37_31 x
example : tests check_8b345bf64c37_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十三条（节选）　市、县级市（区）人民政府应当制定促进节约用水的政策措施，推广节水技术、工艺、设备和产品，鼓励和支持开发利用再生水、雨水等非常规水资源，提高用水效率。
并列四项任务
-/
def check_91529792f64c_23 : Rule := ⟨"市、县级市（区）人民政府", "制定促进节约用水的政策措施", "推广节水技术、工艺、设备和产品", ["鼓励和支持开发利用再生水、雨水等非常规水资源", "提高用水效率"]⟩
theorem rule_91529792f64c_23 (x : Record) :
    review check_91529792f64c_23 x = .missing ↔ gap check_91529792f64c_23 x :=
  missing_iff check_91529792f64c_23 x
example : tests check_91529792f64c_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第六条（节选）　市、县级市（区）、乡镇人民政府和街道办事处以及有关部门应当加强河长制工作和河湖治理管护方面的宣传教育，提高全社会对河湖治理管护的责任意识和参与意识。
并列两项任务
-/
def check_4aee7ae41467_6 : Rule := ⟨"市、县级市（区）、乡镇人民政府和街道办事处以及有关部门", "加强河长制工作和河湖治理管护方面的宣传教育", "提高全社会对河湖治理管护的责任意识和参与意识", []⟩
theorem rule_4aee7ae41467_6 (x : Record) :
    review check_4aee7ae41467_6 x = .missing ↔ gap check_4aee7ae41467_6 x :=
  missing_iff check_4aee7ae41467_6 x
example : tests check_4aee7ae41467_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第十八条（节选）　市、县级市（区）河长制工作机构应当组织召开河长制工作责任单位联席会议，研究、通报河长制工作。
并列两项任务
-/
def check_4aee7ae41467_18 : Rule := ⟨"市、县级市（区）河长制工作机构", "组织召开河长制工作责任单位联席会议", "研究、通报河长制工作", []⟩
theorem rule_4aee7ae41467_18 (x : Record) :
    review check_4aee7ae41467_18 x = .missing ↔ gap check_4aee7ae41467_18 x :=
  missing_iff check_4aee7ae41467_18 x
example : tests check_4aee7ae41467_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十二条（节选）　河长制工作机构和有关河长制工作责任单位应当建立完善投诉举报机制，公布受理方式。
并列两项任务
-/
def check_4aee7ae41467_22 : Rule := ⟨"河长制工作机构和有关河长制工作责任单位", "建立完善投诉举报机制", "公布受理方式", []⟩
theorem rule_4aee7ae41467_22 (x : Record) :
    review check_4aee7ae41467_22 x = .missing ↔ gap check_4aee7ae41467_22 x :=
  missing_iff check_4aee7ae41467_22 x
example : tests check_4aee7ae41467_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第二十四条（节选）　市、县级市（区）人民政府应当组织河长制工作责任单位通过联动协作机制，推动综合执法和执法协作，落实行政执法与刑事司法衔接机制。
并列三项任务
-/
def check_4aee7ae41467_24 : Rule := ⟨"市、县级市（区）人民政府", "组织河长制工作责任单位通过联动协作机制", "推动综合执法和执法协作", ["落实行政执法与刑事司法衔接机制"]⟩
theorem rule_4aee7ae41467_24 (x : Record) :
    review check_4aee7ae41467_24 x = .missing ↔ gap check_4aee7ae41467_24 x :=
  missing_iff check_4aee7ae41467_24 x
example : tests check_4aee7ae41467_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第十条（节选）　市、县级市（区）人民政府应当制定年度献血宣传计划，组织、协调、指导有关部门和单位开展献血宣传工作。
并列两项任务
-/
def check_75d69d44958f_10 : Rule := ⟨"市、县级市（区）人民政府", "制定年度献血宣传计划", "组织、协调、指导有关部门和单位开展献血宣传工作", []⟩
theorem rule_75d69d44958f_10 (x : Record) :
    review check_75d69d44958f_10 x = .missing ↔ gap check_75d69d44958f_10 x :=
  missing_iff check_75d69d44958f_10 x
example : tests check_75d69d44958f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对电力保护工作的领导，研究部署电力保护工作，协调解决电力保护工作中的重大问题，并加强电力行政执法能力建设。
并列四项任务
-/
def check_60f694c8ea35_4 : Rule := ⟨"市、县级市（区）人民政府", "加强对电力保护工作的领导", "研究部署电力保护工作", ["协调解决电力保护工作中的重大问题", "并加强电力行政执法能力建设"]⟩
theorem rule_60f694c8ea35_4 (x : Record) :
    review check_60f694c8ea35_4 x = .missing ↔ gap check_60f694c8ea35_4 x :=
  missing_iff check_60f694c8ea35_4 x
example : tests check_60f694c8ea35_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第七条（节选）　市、县级市（区）人民政府应当鼓励和支持利用可再生能源和清洁能源发电，优化电力能源结构；
并列两项任务
-/
def check_60f694c8ea35_7 : Rule := ⟨"市、县级市（区）人民政府", "鼓励和支持利用可再生能源和清洁能源发电", "优化电力能源结构", []⟩
theorem rule_60f694c8ea35_7 (x : Record) :
    review check_60f694c8ea35_7 x = .missing ↔ gap check_60f694c8ea35_7 x :=
  missing_iff check_60f694c8ea35_7 x
example : tests check_60f694c8ea35_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第三十二条（节选）　电力行政管理部门、供电企业应当鼓励、支持和引导用户参与电力需求响应，促进电力供需平衡，保障电力系统稳定运行。
并列三项任务
-/
def check_60f694c8ea35_32 : Rule := ⟨"电力行政管理部门、供电企业", "鼓励、支持和引导用户参与电力需求响应", "促进电力供需平衡", ["保障电力系统稳定运行"]⟩
theorem rule_60f694c8ea35_32 (x : Record) :
    review check_60f694c8ea35_32 x = .missing ↔ gap check_60f694c8ea35_32 x :=
  missing_iff check_60f694c8ea35_32 x
example : tests check_60f694c8ea35_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当制定和完善大面积停电事件应急预案，建立应急救援组织，统筹协调应急处置工作。
并列三项任务
-/
def check_60f694c8ea35_33 : Rule := ⟨"市、县级市（区）人民政府", "制定和完善大面积停电事件应急预案", "建立应急救援组织", ["统筹协调应急处置工作"]⟩
theorem rule_60f694c8ea35_33 (x : Record) :
    review check_60f694c8ea35_33 x = .missing ↔ gap check_60f694c8ea35_33 x :=
  missing_iff check_60f694c8ea35_33 x
example : tests check_60f694c8ea35_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第七条（节选）　电梯相关行业协会应当加强行业自律，推进行业诚信体系建设，促进行业规范经营和有序竞争；
并列三项任务
-/
def check_1fbe2c8d7213_7 : Rule := ⟨"电梯相关行业协会", "加强行业自律", "推进行业诚信体系建设", ["促进行业规范经营和有序竞争"]⟩
theorem rule_1fbe2c8d7213_7 (x : Record) :
    review check_1fbe2c8d7213_7 x = .missing ↔ gap check_1fbe2c8d7213_7 x :=
  missing_iff check_1fbe2c8d7213_7 x
example : tests check_1fbe2c8d7213_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十七条（节选）　市、县级市（区）人民政府应当推进知识产权归属和权益分配改革，推动建立以增加知识价值为导向的分配和激励机制。
并列两项任务
-/
def check_d96ca45a26fa_17 : Rule := ⟨"市、县级市（区）人民政府", "推进知识产权归属和权益分配改革", "推动建立以增加知识价值为导向的分配和激励机制", []⟩
theorem rule_d96ca45a26fa_17 (x : Record) :
    review check_d96ca45a26fa_17 x = .missing ↔ gap check_d96ca45a26fa_17 x :=
  missing_iff check_d96ca45a26fa_17 x
example : tests check_d96ca45a26fa_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十八条（节选）　市、县级市（区）人民政府应当建立健全知识产权融资风险分担和补偿机制，引导各类资本参与知识产权创造、转化运用项目的投资、融资等活动。
并列两项任务
-/
def check_d96ca45a26fa_18 : Rule := ⟨"市、县级市（区）人民政府", "建立健全知识产权融资风险分担和补偿机制", "引导各类资本参与知识产权创造、转化运用项目的投资、融资等活动", []⟩
theorem rule_d96ca45a26fa_18 (x : Record) :
    review check_d96ca45a26fa_18 x = .missing ↔ gap check_d96ca45a26fa_18 x :=
  missing_iff check_d96ca45a26fa_18 x
example : tests check_d96ca45a26fa_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十九条（节选）　市、县级市（区）人民政府应当推动建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系，构建知识产权严保护、大保护、快保护、同保护的工作格局。
并列两项任务
-/
def check_d96ca45a26fa_19 : Rule := ⟨"市、县级市（区）人民政府", "推动建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系", "构建知识产权严保护、大保护、快保护、同保护的工作格局", []⟩
theorem rule_d96ca45a26fa_19 (x : Record) :
    review check_d96ca45a26fa_19 x = .missing ↔ gap check_d96ca45a26fa_19 x :=
  missing_iff check_d96ca45a26fa_19 x
example : tests check_d96ca45a26fa_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第三十一条（节选）　市、县级市（区）人民政府及其有关部门应当建立健全知识产权公共服务体系，优化公共服务网点布局，发布公共服务清单、流程，推动知识产权公共服务平台与行业、产业信息服务平台互联互通。
并列四项任务
-/
def check_d96ca45a26fa_31 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", "建立健全知识产权公共服务体系", "优化公共服务网点布局", ["发布公共服务清单、流程", "推动知识产权公共服务平台与行业、产业信息服务平台互联互通"]⟩
theorem rule_d96ca45a26fa_31 (x : Record) :
    review check_d96ca45a26fa_31 x = .missing ↔ gap check_d96ca45a26fa_31 x :=
  missing_iff check_d96ca45a26fa_31 x
example : tests check_d96ca45a26fa_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
