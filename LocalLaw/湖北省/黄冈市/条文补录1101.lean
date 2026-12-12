import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第二十二条（节选）　市住房和城乡建设主管部门应当发布住宅小区物业服务项目清单，明确物业服务内容和标准；
并列两项任务
-/
def check_f1658a0f6288_22 : Rule := ⟨"市住房和城乡建设主管部门", "发布住宅小区物业服务项目清单", "明确物业服务内容和标准", []⟩
theorem rule_f1658a0f6288_22 (x : Record) :
    review check_f1658a0f6288_22 x = .missing ↔ gap check_f1658a0f6288_22 x :=
  missing_iff check_f1658a0f6288_22 x
example : tests check_f1658a0f6288_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第二十七条（节选）　物业服务人应当做好安全隐患排查和防范工作，制定安全防范应急预案。
并列两项任务
-/
def check_f1658a0f6288_27 : Rule := ⟨"物业服务人", "做好安全隐患排查和防范工作", "制定安全防范应急预案", []⟩
theorem rule_f1658a0f6288_27 (x : Record) :
    review check_f1658a0f6288_27 x = .missing ↔ gap check_f1658a0f6288_27 x :=
  missing_iff check_f1658a0f6288_27 x
example : tests check_f1658a0f6288_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十八条（节选）　市和县（市、区）人民政府应当制定促进养老产业发展的扶持政策，支持自然人、法人、非法人组织依托温泉、山林以及中医药等资源，建设养老服务业集聚区和养老服务特色产业基地。
并列三项任务
-/
def check_2fd93f15a258_48 : Rule := ⟨"市和县（市、区）人民政府", "制定促进养老产业发展的扶持政策", "支持自然人、法人、非法人组织依托温泉、山林以及中医药等资源", ["建设养老服务业集聚区和养老服务特色产业基地"]⟩
theorem rule_2fd93f15a258_48 (x : Record) :
    review check_2fd93f15a258_48 x = .missing ↔ gap check_2fd93f15a258_48 x :=
  missing_iff check_2fd93f15a258_48 x
example : tests check_2fd93f15a258_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第五条（节选）　市、县（市）人民政府应当落实城市公共交通优先发展要求，促进城市公共交通可持续发展。
并列两项任务
-/
def check_828faf43a59b_5 : Rule := ⟨"市、县（市）人民政府", "落实城市公共交通优先发展要求", "促进城市公共交通可持续发展", []⟩
theorem rule_828faf43a59b_5 (x : Record) :
    review check_828faf43a59b_5 x = .missing ↔ gap check_828faf43a59b_5 x :=
  missing_iff check_828faf43a59b_5 x
example : tests check_828faf43a59b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第三条（节选）　市和县（市、区）人民政府应当加强对城市市容和环境卫生管理工作的领导，建立联席会议制度，编制城市市容和环境卫生专项规划，加强城市市容和环境卫生基础设施建设，提高城市市容和环境卫生公共服务能力。
并列五项任务
-/
def check_4a8c5ce4c918_3 : Rule := ⟨"市和县（市、区）人民政府", "加强对城市市容和环境卫生管理工作的领导", "建立联席会议制度", ["编制城市市容和环境卫生专项规划", "加强城市市容和环境卫生基础设施建设", "提高城市市容和环境卫生公共服务能力"]⟩
theorem rule_4a8c5ce4c918_3 (x : Record) :
    review check_4a8c5ce4c918_3 x = .missing ↔ gap check_4a8c5ce4c918_3 x :=
  missing_iff check_4a8c5ce4c918_3 x
example : tests check_4a8c5ce4c918_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十八条（节选）　电力、燃气、给排水、通信等单位应当加强协商沟通，配合既有住宅加装电梯的管线迁改。
并列两项任务
-/
def check_9b64ef0f7cd7_18 : Rule := ⟨"电力、燃气、给排水、通信等单位", "加强协商沟通", "配合既有住宅加装电梯的管线迁改", []⟩
theorem rule_9b64ef0f7cd7_18 (x : Record) :
    review check_9b64ef0f7cd7_18 x = .missing ↔ gap check_9b64ef0f7cd7_18 x :=
  missing_iff check_9b64ef0f7cd7_18 x
example : tests check_9b64ef0f7cd7_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当制定既有住宅加装电梯年度计划和工作方案，编制相关工作指引和技术规范，加强工作组织协调，提升加装电梯工作水平。
并列四项任务
-/
def check_9b64ef0f7cd7_23 : Rule := ⟨"市、县（市、区）人民政府", "制定既有住宅加装电梯年度计划和工作方案", "编制相关工作指引和技术规范", ["加强工作组织协调", "提升加装电梯工作水平"]⟩
theorem rule_9b64ef0f7cd7_23 (x : Record) :
    review check_9b64ef0f7cd7_23 x = .missing ↔ gap check_9b64ef0f7cd7_23 x :=
  missing_iff check_9b64ef0f7cd7_23 x
example : tests check_9b64ef0f7cd7_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十七条（节选）　县（市、区）人民政府应当建立既有住宅加装电梯工作投诉举报制度，收集有关意见建议，并督促相关单位及时处理。
并列三项任务
-/
def check_9b64ef0f7cd7_27 : Rule := ⟨"县（市、区）人民政府", "建立既有住宅加装电梯工作投诉举报制度", "收集有关意见建议", ["并督促相关单位及时处理"]⟩
theorem rule_9b64ef0f7cd7_27 (x : Record) :
    review check_9b64ef0f7cd7_27 x = .missing ↔ gap check_9b64ef0f7cd7_27 x :=
  missing_iff check_9b64ef0f7cd7_27 x
example : tests check_9b64ef0f7cd7_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第二十八条（节选）　市住房和城市更新、市场监督管理等部门应当建立诚信激励和失信惩戒机制并制定具体办法，强化对相关单位和从业人员的监督管理，优化既有住宅加装电梯市场环境。
并列三项任务
-/
def check_9b64ef0f7cd7_28 : Rule := ⟨"市住房和城市更新、市场监督管理等部门", "建立诚信激励和失信惩戒机制并制定具体办法", "强化对相关单位和从业人员的监督管理", ["优化既有住宅加装电梯市场环境"]⟩
theorem rule_9b64ef0f7cd7_28 (x : Record) :
    review check_9b64ef0f7cd7_28 x = .missing ↔ gap check_9b64ef0f7cd7_28 x :=
  missing_iff check_9b64ef0f7cd7_28 x
example : tests check_9b64ef0f7cd7_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第二十条（节选）　市和县（市、区）人民政府应当建立利用畜禽养殖废弃物进行有机肥生产、使用的补贴制度，统筹畜禽养殖者、第三方、农资销售商等建立有机肥产销服务链条，推广使用有机肥。
并列三项任务
-/
def check_6d3924ce6023_20 : Rule := ⟨"市和县（市、区）人民政府", "建立利用畜禽养殖废弃物进行有机肥生产、使用的补贴制度", "统筹畜禽养殖者、第三方、农资销售商等建立有机肥产销服务链条", ["推广使用有机肥"]⟩
theorem rule_6d3924ce6023_20 (x : Record) :
    review check_6d3924ce6023_20 x = .missing ↔ gap check_6d3924ce6023_20 x :=
  missing_iff check_6d3924ce6023_20 x
example : tests check_6d3924ce6023_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第七条（节选）　市和涉库的县人民政府及其有关部门、乡（镇）人民政府、村（居）民委员会应当加强库区水环境保护的宣传教育工作，提高公众水环境保护意识。
并列两项任务
-/
def check_4d5783b3d225_7 : Rule := ⟨"市和涉库的县人民政府及其有关部门、乡（镇）人民政府、村（居）民委员会", "加强库区水环境保护的宣传教育工作", "提高公众水环境保护意识", []⟩
theorem rule_4d5783b3d225_7 (x : Record) :
    review check_4d5783b3d225_7 x = .missing ↔ gap check_4d5783b3d225_7 x :=
  missing_iff check_4d5783b3d225_7 x
example : tests check_4d5783b3d225_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第二十四条（节选）　白莲河库区管理机构、涉库的县、乡（镇）人民政府应当建立白莲河库区水环境日常巡查制度，组织库区日常巡查，建立巡查日志。
并列三项任务
-/
def check_4d5783b3d225_24 : Rule := ⟨"白莲河库区管理机构、涉库的县、乡（镇）人民政府", "建立白莲河库区水环境日常巡查制度", "组织库区日常巡查", ["建立巡查日志"]⟩
theorem rule_4d5783b3d225_24 (x : Record) :
    review check_4d5783b3d225_24 x = .missing ↔ gap check_4d5783b3d225_24 x :=
  missing_iff check_4d5783b3d225_24 x
example : tests check_4d5783b3d225_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
