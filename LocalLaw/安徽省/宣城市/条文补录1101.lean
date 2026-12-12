import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第十三条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当做好传统建筑调查、认定、建档和挂牌保护工作，实行名录管理。
并列两项任务
-/
def check_e9ff96859dd0_13 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", "做好传统建筑调查、认定、建档和挂牌保护工作", "实行名录管理", []⟩
theorem rule_e9ff96859dd0_13 (x : Record) :
    review check_e9ff96859dd0_13 x = .missing ↔ gap check_e9ff96859dd0_13 x :=
  missing_iff check_e9ff96859dd0_13 x
example : tests check_e9ff96859dd0_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹安排建设用地指标，保障传统村落保护发展规划实施。
并列两项任务
-/
def check_e9ff96859dd0_25 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排建设用地指标", "保障传统村落保护发展规划实施", []⟩
theorem rule_e9ff96859dd0_25 (x : Record) :
    review check_e9ff96859dd0_25 x = .missing ↔ gap check_e9ff96859dd0_25 x :=
  missing_iff check_e9ff96859dd0_25 x
example : tests check_e9ff96859dd0_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内物业管理工作的领导，建立健全物业管理协调机制，协调处理物业管理工作中的重大问题。
并列三项任务
-/
def check_dab41733de86_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内物业管理工作的领导", "建立健全物业管理协调机制", ["协调处理物业管理工作中的重大问题"]⟩
theorem rule_dab41733de86_4 (x : Record) :
    review check_dab41733de86_4 x = .missing ↔ gap check_dab41733de86_4 x :=
  missing_iff check_dab41733de86_4 x
example : tests check_dab41733de86_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第九条（节选）　物业服务行业协会应当加强行业自律管理，制定自律管理制度、纪律惩戒规则以及行业调解机制，规范物业服务企业经营行为，促进依法诚信经营，推动行业健康有序发展。
并列五项任务
-/
def check_dab41733de86_9 : Rule := ⟨"物业服务行业协会", "加强行业自律管理", "制定自律管理制度、纪律惩戒规则以及行业调解机制", ["规范物业服务企业经营行为", "促进依法诚信经营", "推动行业健康有序发展"]⟩
theorem rule_dab41733de86_9 (x : Record) :
    review check_dab41733de86_9 x = .missing ↔ gap check_dab41733de86_9 x :=
  missing_iff check_dab41733de86_9 x
example : tests check_dab41733de86_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第五十四条（节选）　市、县（市、区）人民政府物业管理行政主管部门应当建立物业服务质量考评制度，实施对物业服务企业的动态监管。
并列两项任务
-/
def check_dab41733de86_54 : Rule := ⟨"市、县（市、区）人民政府物业管理行政主管部门", "建立物业服务质量考评制度", "实施对物业服务企业的动态监管", []⟩
theorem rule_dab41733de86_54 (x : Record) :
    review check_dab41733de86_54 x = .missing ↔ gap check_dab41733de86_54 x :=
  missing_iff check_dab41733de86_54 x
example : tests check_dab41733de86_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立完善居家医疗服务规范、技术指南和工作流程，明确相关政策；
并列两项任务
-/
def check_045075261cb0_18 : Rule := ⟨"市、县（市、区）人民政府", "建立完善居家医疗服务规范、技术指南和工作流程", "明确相关政策", []⟩
theorem rule_045075261cb0_18 (x : Record) :
    review check_045075261cb0_18 x = .missing ↔ gap check_045075261cb0_18 x :=
  missing_iff check_045075261cb0_18 x
example : tests check_045075261cb0_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当推进社会信用体系建设，完善公共信用信息平台，建立健全本辖区内公民文明信息数据的归集整合、发布使用和守信激励、失信惩戒等制度。
并列三项任务
-/
def check_ee2f43aacf4d_38 : Rule := ⟨"市、县（市、区）人民政府", "推进社会信用体系建设", "完善公共信用信息平台", ["建立健全本辖区内公民文明信息数据的归集整合、发布使用和守信激励、失信惩戒等制度"]⟩
theorem rule_ee2f43aacf4d_38 (x : Record) :
    review check_ee2f43aacf4d_38 x = .missing ↔ gap check_ee2f43aacf4d_38 x :=
  missing_iff check_ee2f43aacf4d_38 x
example : tests check_ee2f43aacf4d_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十五条（节选）　市、县（市、区）人民政府应当统筹乡村振兴、交通运输、水利、电力、文化和旅游等相关项目资金，支持民宿发展。
并列两项任务
-/
def check_ceaa559ef4f6_15 : Rule := ⟨"市、县（市、区）人民政府", "统筹乡村振兴、交通运输、水利、电力、文化和旅游等相关项目资金", "支持民宿发展", []⟩
theorem rule_ceaa559ef4f6_15 (x : Record) :
    review check_ceaa559ef4f6_15 x = .missing ↔ gap check_ceaa559ef4f6_15 x :=
  missing_iff check_ceaa559ef4f6_15 x
example : tests check_ceaa559ef4f6_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强民宿人才队伍建设，组织开展民宿从业人员经营管理、安全防范等技能培训，开展民宿管家职业等级认定；
并列三项任务
-/
def check_ceaa559ef4f6_17 : Rule := ⟨"市、县（市、区）人民政府", "加强民宿人才队伍建设", "组织开展民宿从业人员经营管理、安全防范等技能培训", ["开展民宿管家职业等级认定"]⟩
theorem rule_ceaa559ef4f6_17 (x : Record) :
    review check_ceaa559ef4f6_17 x = .missing ↔ gap check_ceaa559ef4f6_17 x :=
  missing_iff check_ceaa559ef4f6_17 x
example : tests check_ceaa559ef4f6_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第六条（节选）　电梯行业协会应当加强行业自律管理，制定行业规范；
并列两项任务
-/
def check_4bb4480c8135_6 : Rule := ⟨"电梯行业协会", "加强行业自律管理", "制定行业规范", []⟩
theorem rule_4bb4480c8135_6 (x : Record) :
    review check_4bb4480c8135_6 x = .missing ↔ gap check_4bb4480c8135_6 x :=
  missing_iff check_4bb4480c8135_6 x
example : tests check_4bb4480c8135_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十一条（节选）　市、县人民政府教育主管部门应当引导中小学校将宣纸知识纳入素质教育内容，开展相关教育活动。
并列两项任务
-/
def check_408092141103_21 : Rule := ⟨"市、县人民政府教育主管部门", "引导中小学校将宣纸知识纳入素质教育内容", "开展相关教育活动", []⟩
theorem rule_408092141103_21 (x : Record) :
    review check_408092141103_21 x = .missing ↔ gap check_408092141103_21 x :=
  missing_iff check_408092141103_21 x
example : tests check_408092141103_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第二十九条（节选）　市和泾县人民政府应当鼓励和支持宣纸创新成果展览、创意设计竞赛等产学研合作与交流活动，引导宣纸生产经营者在继承传统工艺的基础上开发宣纸衍生品和文化创意产品；
并列两项任务
-/
def check_408092141103_29 : Rule := ⟨"市和泾县人民政府", "鼓励和支持宣纸创新成果展览、创意设计竞赛等产学研合作与交流活动", "引导宣纸生产经营者在继承传统工艺的基础上开发宣纸衍生品和文化创意产品", []⟩
theorem rule_408092141103_29 (x : Record) :
    review check_408092141103_29 x = .missing ↔ gap check_408092141103_29 x :=
  missing_iff check_408092141103_29 x
example : tests check_408092141103_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
