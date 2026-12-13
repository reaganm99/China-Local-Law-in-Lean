import Std

/- 《凉山彝族自治州禁毒条例》
凉山彝族自治州人民代表大会 · 索引公布日 2019-05-30，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州禁毒条例»

/- 原文
第一条　为了预防和惩治毒品违法犯罪行为，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》《戒毒条例》《四川省禁毒条例》《凉山彝族自治州自治条例》等有关法律法规的规定，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
-/

/- 立法目的。条例旨在预防和惩治毒品违法犯罪，保护公民身心健康并维护社会秩序。 -/
def drugControlObjectives (preventionAndPunishment: Bool) (healthAndSocialOrder: Bool) : Prop :=
  (preventionAndPunishment = true) ∧ (healthAndSocialOrder = true)

theorem drugControlObjectivesRequiresConsequence (preventionAndPunishment: Bool) (healthAndSocialOrder: Bool)
    (h : drugControlObjectives preventionAndPunishment healthAndSocialOrder) : healthAndSocialOrder = true :=
  h.2

example : drugControlObjectives true true := by unfold drugControlObjectives; decide
example : ¬ drugControlObjectives true false := by unfold drugControlObjectives; decide

/- 原文
第二条　禁毒工作实行统一领导、政府负责、部门协同和社会参与的工作机制，纳入国民经济和社会发展规划、政府目标绩效考核，所需经费列入州、县（市）财政预算予以保障。
-/

/- 规划、考核和预算。禁毒工作纳入经济社会发展规划和政府目标绩效考核，经费列入州、县（市）财政预算。 -/
def drugControlPlanning (planningAndAssessment: Bool) (budgeted: Bool) : Prop :=
  (planningAndAssessment = true) ∧ (budgeted = true)

theorem drugControlPlanningRequiresConsequence (planningAndAssessment: Bool) (budgeted: Bool)
    (h : drugControlPlanning planningAndAssessment budgeted) : budgeted = true :=
  h.2

example : drugControlPlanning true true := by unfold drugControlPlanning; decide
example : ¬ drugControlPlanning true false := by unfold drugControlPlanning; decide

/- 原文
第四条　各级禁毒委员会成员单位依法履行禁毒工作职责，各单位之间应当密切协调配合、共同推进禁毒工作。
公安机关负责毒品查缉、毒品案件侦查、吸毒人员查处及强制隔离戒毒后药物维持治疗人员的动态管控、易制毒化学品购销运输管理和监督检查、所辖的强制隔离戒毒场所管理等工作。
司法行政部门负责禁毒法治宣传教育工作，指导、监督司法行政系统戒毒场所的管理，指导社区戒毒、社区康复工作，为符合条件的社区戒毒康复人员提供法律援助。
卫生健康主管部门负责戒毒医疗机构的监督管理，会同公安机关、司法行政等部门制定戒毒医疗机构的设置规划，对戒毒医疗服务提供指导和支持。组织实施和监督管理戒毒药物维持治疗工作。
民政主管部门按照规定将符合条件、生活困难的戒毒康复人员及其未成年子女纳入当地最低生活保障或者特困人员供养范围，指导基层组织将社区戒毒康复工作纳入社区建设和社区管理。
人力资源社会保障主管部门负责落实对戒毒康复人员的就业支持和创业扶持政策，组织开展对戒毒康复人员的职业技能培训与鉴定等工作。
市场监督管理部门负责药品类易制毒化学品、麻醉药品和精神药品的生产、经营、储存、运输和使用等方面的监督管理，负责药物滥用的监测，对戒毒药物维持治疗所需药品配制质量、供应情况进行监督管理。
财政部门负责各级人民政府禁毒工作经费保障。
工会、共青团、妇联、残联、红十字会等群团组织应当结合各自职责协助政府及其有关部门，组织开展毒品预防教育、社会帮扶、组建禁毒志愿者队伍并开展工作。
禁毒委员会其他成员单位，应当按照各自职责做好禁毒工作。
-/

/- 禁毒委员会成员单位的一般职责。各成员单位依法履行职责，各单位密切协调配合共同推进工作。 -/
def committeeCoordination (performLegalDuties: Bool) (coordinate: Bool) : Prop :=
  (performLegalDuties = true) ∧ (coordinate = true)

theorem committeeCoordinationRequiresConsequence (performLegalDuties: Bool) (coordinate: Bool)
    (h : committeeCoordination performLegalDuties coordinate) : coordinate = true :=
  h.2

example : committeeCoordination true true := by unfold committeeCoordination; decide
example : ¬ committeeCoordination true false := by unfold committeeCoordination; decide

/- 原文
第七条　自治州、县（市）禁毒协会依照章程接受社会捐赠，招募志愿者，开展对涉毒群体的慈善救助和形式多样的毒品预防教育活动，协助开展禁毒工作。社会捐赠的资金和物资应当公开接受社会监督，并将资金和物资的使用情况向捐赠人进行反馈。
-/

/- 禁毒协会接受社会捐赠。捐赠资金和物资公开接受社会监督，资金和物资的使用情况向捐赠人反馈。 -/
def donationAccountability (publicOversight: Bool) (donorFeedback: Bool) : Prop :=
  (publicOversight = true) ∧ (donorFeedback = true)

theorem donationAccountabilityRequiresConsequence (publicOversight: Bool) (donorFeedback: Bool)
    (h : donationAccountability publicOversight donorFeedback) : donorFeedback = true :=
  h.2

example : donationAccountability true true := by unfold donationAccountability; decide
example : ¬ donationAccountability true false := by unfold donationAccountability; decide

/- 原文
第八条　自治州、县（市）人民政府加强禁毒专业队伍建设，加大禁毒技术设备、经费和基础设施建设保障力度，完善禁毒技术、查验制度和监管制度，加强戒毒康复场所建设，提高缉毒、治毒、禁毒能力。
-/

/- 政府队伍建设及保障。加强禁毒专业队伍建设，加大技术设备、经费和基础设施建设保障力度。 -/
def governmentCapacityBuilding (strengthenTeams: Bool) (strengthenResources: Bool) : Prop :=
  (strengthenTeams = true) ∧ (strengthenResources = true)

theorem governmentCapacityBuildingRequiresConsequence (strengthenTeams: Bool) (strengthenResources: Bool)
    (h : governmentCapacityBuilding strengthenTeams strengthenResources) : strengthenResources = true :=
  h.2

example : governmentCapacityBuilding true true := by unfold governmentCapacityBuilding; decide
example : ¬ governmentCapacityBuilding true false := by unfold governmentCapacityBuilding; decide

/- 原文
第十一条　家庭应当重视毒品预防教育，增强禁毒意识。未成年人的父母、其他监护人应当对未成年人进行毒品危害和药物滥用危害教育，关注其社会交往，防止其出现涉毒违法行为。
-/

/- 未成年人监护人的教育职责。父母及其他监护人开展毒品和药物滥用危害教育，关注未成年人社会交往。 -/
def guardianPreventionEducation (provideEducation: Bool) (monitorSocialContacts: Bool) : Prop :=
  (provideEducation = true) ∧ (monitorSocialContacts = true)

theorem guardianPreventionEducationRequiresConsequence (provideEducation: Bool) (monitorSocialContacts: Bool)
    (h : guardianPreventionEducation provideEducation monitorSocialContacts) : monitorSocialContacts = true :=
  h.2

example : guardianPreventionEducation true true := by unfold guardianPreventionEducation; decide
example : ¬ guardianPreventionEducation true false := by unfold guardianPreventionEducation; decide

/- 原文
第十二条　自治州、县（市）禁毒委员会应当指导政府有关部门组织编撰符合自治州、县（市）实际的彝汉、藏汉等"双语"毒品预防教育资料。
自治州教育行政主管部门应当建立州、县（市）两级毒品预防教育师资库，组织开展毒品预防教育师资轮训，指导督促学校落实相关毒品预防教育教学任务。
自治州内的学校应当设立毒品危害和禁毒预防教育场所，将青少年禁毒防艾教育纳入教学计划。小学每学期安排的毒品预防教育课程不得少于4课时，初中、高中及中专、高等院校不得少于6课时。毒品预防教育课程内容应当纳入相应的考试。
学校应当加强在校学生和教师、职工的毒品预防教育管理，发现涉毒违法行为的，应当及时报告学校所在地公安机关和教育行政主管部门，并配合公安机关和学生家长开展帮教工作。
-/

/- 学时及考试。小学每学期至少四课时，其余列举学校至少六课时，课程纳入相应考试。 -/
def schoolPreventionCurriculum (primary: Bool) (hours: Nat) (exam: Bool) : Prop :=
  ((if primary then 4 else 6) ≤ hours) ∧ (exam = true)

theorem schoolPreventionCurriculumRequiresConsequence (primary: Bool) (hours: Nat) (exam: Bool)
    (h : schoolPreventionCurriculum primary hours exam) : exam = true :=
  h.2

example : schoolPreventionCurriculum true 4 true := by unfold schoolPreventionCurriculum; decide
example : ¬ schoolPreventionCurriculum false 4 true := by unfold schoolPreventionCurriculum; decide

/- 原文
第十四条　公路、铁路、航空等交通运输经营单位及有关站（场）应当向旅客开展禁毒宣传，在公共场所显要位置或者公告栏告知帮助他人携带物品应当注意的有关事项。
-/

/- 运输经营单位及站场的宣传职责。向旅客开展禁毒宣传，在显要位置或者公告栏告知代带物品注意事项。 -/
def transportPreventionNotices (educatePassengers: Bool) (postNotice: Bool) : Prop :=
  (educatePassengers = true) ∧ (postNotice = true)

theorem transportPreventionNoticesRequiresConsequence (educatePassengers: Bool) (postNotice: Bool)
    (h : transportPreventionNotices educatePassengers postNotice) : postNotice = true :=
  h.2

example : transportPreventionNotices true true := by unfold transportPreventionNotices; decide
example : ¬ transportPreventionNotices true false := by unfold transportPreventionNotices; decide

/- 原文
第十八条　对易制毒化学品和精神类药品、麻醉药品实行信息化管理、分类管理、审核审批和流失追溯制度。
加强对易制毒化学品和精神类药品、麻醉药品生产、经营、储存、运输和使用各环节的监管，依法查处违法违规行为。
从事药品经营的单位和个人，应当严格按照相关规定进行经营。出售易制毒药品时必须登记买受人身份证及出售时间、数量、买受人用途等信息，并保存相关信息二年以上。
-/

/- 销售记录及保存的行政义务。出售所列药品时须登记买受人身份证、出售时间、数量和买受人用途等信息，相关信息保存至少二年。 -/
def saleRecordCompliance
    (identity time amount buyerPurpose : Bool) (retainedYears : Nat) : Prop :=
  (identity = true ∧ time = true ∧ amount = true ∧ buyerPurpose = true) ∧
    2 ≤ retainedYears

theorem saleRecordsRetainedTwoYears
    (identity time amount buyerPurpose : Bool) (retainedYears : Nat)
    (h : saleRecordCompliance identity time amount buyerPurpose retainedYears) :
    2 ≤ retainedYears :=
  h.2

example : saleRecordCompliance true true true true 2 := by
  unfold saleRecordCompliance
  decide
example : ¬ saleRecordCompliance true true true true 1 := by
  unfold saleRecordCompliance
  decide

/- 原文
第十九条　邮政、快递、物流等经营单位应当严格执行寄递实名登记、收寄验视、信息保存以及从业人员的禁毒培训等管理制度，发现客户委托运输、寄递疑似毒品或者非法委托运输、寄递易制毒化学品的，应当停止运输、寄递，并立即向公安机关报告。
邮政、快递、物流等经营单位应当保存相关信息一年以上。
-/

/- 寄递经营单位的信息保存及培训。邮政、快递和物流等经营单位保存相关信息至少一年，并执行禁毒培训制度。 -/
def deliveryRetentionAndTraining (years: Nat) (training: Bool) : Prop :=
  (training = true) ∧ (1 ≤ years)

theorem deliveryRetentionAndTrainingRequiresConsequence (years: Nat) (training: Bool)
    (h : deliveryRetentionAndTraining years training) : 1 ≤ years :=
  h.2

example : deliveryRetentionAndTraining 1 true := by unfold deliveryRetentionAndTraining; decide
example : ¬ deliveryRetentionAndTraining 0 true := by unfold deliveryRetentionAndTraining; decide

/- 原文
第二十一条　通信、互联网、金融、住宿、长途客运等业务经营者、服务提供者，应当对客户身份进行查验。
网络信息服务提供者应当加强对网络信息的管理，发现利用网络进行涉毒违法犯罪活动的，应当及时向公安机关报告。
金融机构在日常监测中发现涉嫌毒品违法犯罪的资金流动情况的，应当及时向反洗钱行政主管部门和公安机关报告。
-/

/- 金融机构的双重报告义务。日常监测发现涉嫌毒品违法犯罪的资金流动时，及时向反洗钱行政主管部门和公安机关报告。 -/
def financialSuspicionReporting
    (suspected reportedToAntiMoneyLaunderingAuthority reportedToPolice : Bool) : Prop :=
  suspected = true →
    reportedToAntiMoneyLaunderingAuthority = true ∧ reportedToPolice = true

theorem financialSuspicionRequiresPoliceReport
    (suspected reportedToAntiMoneyLaunderingAuthority reportedToPolice : Bool)
    (h : financialSuspicionReporting suspected reportedToAntiMoneyLaunderingAuthority reportedToPolice)
    (detected : suspected = true) : reportedToPolice = true :=
  (h detected).2

example : financialSuspicionReporting true true true := by
  unfold financialSuspicionReporting
  decide
example : ¬ financialSuspicionReporting true true false := by
  unfold financialSuspicionReporting
  decide

/- 原文
第二十二条　曾犯有贩卖、运输毒品罪或者曾因吸食、注射毒品被强制戒毒的人员，不得开办娱乐场所或者在娱乐场所内从业。
娱乐场所的经营者、管理者，应当建立巡查制度，发现其场所内有涉毒违法犯罪行为的，应当立即报告公安机关并协助调查取证。
房屋租赁中介机构、房屋出租人、物业服务企业应当如实登记承租人及常住人的个人信息。发现利用出租屋进行毒品违法犯罪活动的，应当及时报告公安机关。
旅馆、娱乐场所对发生涉毒行为未尽到法定义务的，相关部门应当依法予以处罚，并依法追究相关人员责任。
-/

/- 房屋租赁各主体的登记及报告。如实登记承租人及常住人个人信息，发现利用出租屋从事毒品违法犯罪活动时及时向公安机关报告。 -/
def rentalRecordsAndReporting (registered: Bool) (discovered: Bool) (reported: Bool) : Prop :=
  (registered = true) ∧ (discovered = true → reported = true)

theorem rentalRecordsAndReportingRequiresConsequence (registered: Bool) (discovered: Bool) (reported: Bool)
    (h : rentalRecordsAndReporting registered discovered reported) : discovered = true → reported = true :=
  h.2

example : rentalRecordsAndReporting true false false := by unfold rentalRecordsAndReporting; decide
example : ¬ rentalRecordsAndReporting true true false := by unfold rentalRecordsAndReporting; decide

/- 原文
第二十三条　禁止吸食、注射毒品后驾驶机动车、船舶、轨道交通工具、航空器等。
公路、铁路、水路、航空等交通运输经营单位应当加强对驾驶人员的日常管理，发现驾驶人员有吸毒行为的，应当立即停止其驾驶行为，调离驾驶岗位，并向公安机关报告。
被查获有吸食、注射毒品后驾驶机动车、船舶、轨道交通工具、航空器行为，或者正在执行社区戒毒、强制隔离戒毒、社区康复措施，或者长期服用依赖性精神药品成瘾尚未戒除的人员，其已经取得的相关驾驶证照应当依法注销。
-/

/- 运输单位发现驾驶人员有吸毒行为。发现驾驶人员有吸毒行为时，应立即停止其驾驶行为、调离岗位并报告公安机关。 -/
def transportOperatorResponse (discovered: Bool) (stoppedAndReassigned: Bool) (reported: Bool) : Prop :=
  (discovered = true → stoppedAndReassigned = true) ∧ (discovered = true → reported = true)

theorem transportOperatorResponseRequiresConsequence (discovered: Bool) (stoppedAndReassigned: Bool) (reported: Bool)
    (h : transportOperatorResponse discovered stoppedAndReassigned reported) : discovered = true → reported = true :=
  h.2

example : transportOperatorResponse true true true := by unfold transportOperatorResponse; decide
example : ¬ transportOperatorResponse true true false := by unfold transportOperatorResponse; decide

/- 原文
第二十五条　自治州建立涉毒人员信息化管控平台和数据库，对涉毒人员分类分级实行信息化动态管控。
对戒断三年未复吸人员，公安机关不再实行动态管控，由居住地乡镇人民政府或者城市街道办事处定期随访、帮扶，防止其复吸。
-/

/- 戒断人员三年未复吸。戒断三年未复吸的，公安机关不再动态管控，由居住地乡镇政府或街道办定期随访和帮扶。 -/
def threeYearFollowUp (years: Nat) (relapsed: Bool) (dynamicControl: Bool) (localFollowUp: Bool) : Prop :=
  (3 ≤ years ∧ relapsed = false → dynamicControl = false) ∧ (3 ≤ years ∧ relapsed = false → localFollowUp = true)

theorem threeYearFollowUpRequiresConsequence (years: Nat) (relapsed: Bool) (dynamicControl: Bool) (localFollowUp: Bool)
    (h : threeYearFollowUp years relapsed dynamicControl localFollowUp) : 3 ≤ years ∧ relapsed = false → localFollowUp = true :=
  h.2

example : threeYearFollowUp 3 false false true := by unfold threeYearFollowUp; decide
example : ¬ threeYearFollowUp 3 false false false := by unfold threeYearFollowUp; decide

/- 原文
第二十九条　自治州、县（市）人民政府经省人民政府批准可以设置戒毒康复场所。戒毒康复场所对戒毒康复人员自愿戒毒、社区戒毒、社区康复、戒毒药物维持治疗、心理矫正等进行管理和服务，为戒毒康复人员提供必要的医疗保障和生活保障。
社区戒毒、社区康复人员户籍所在地或者现居住地不具备社区戒毒、社区康复条件的，经当事人同意，可以在自治州、县（市）人民政府合规设置的戒毒康复场所接受社区戒毒、社区康复。
自愿戒毒、社区戒毒、社区康复人员可以自愿与戒毒康复场所签订协议，到戒毒康复场所戒毒康复、生活和劳动。
依法可以提前解除强制隔离戒毒的人员，经本人自愿申请，可以到戒毒康复场所戒毒康复、生活和劳动。
戒毒康复场所应当设立专门的戒毒医疗机构，配备相应的医疗工作人员。
-/

/- 康复场所的设置和生活保障。州、县（市）政府经省政府批准可设场所，场所提供必要生活保障。 -/
def provincialApprovalForFacility (configured: Bool) (approved: Bool) (livingSupport: Bool) : Prop :=
  (configured = true → approved = true) ∧ (configured = true → livingSupport = true)

theorem provincialApprovalForFacilityRequiresConsequence (configured: Bool) (approved: Bool) (livingSupport: Bool)
    (h : provincialApprovalForFacility configured approved livingSupport) : configured = true → livingSupport = true :=
  h.2

example : provincialApprovalForFacility true true true := by unfold provincialApprovalForFacility; decide
example : ¬ provincialApprovalForFacility true false true := by unfold provincialApprovalForFacility; decide

/- 原文
第三十条　自治州、县（市）人民政府相关部门在戒毒康复场所内提供就业岗位、职业技能培训、医疗健康、民政救助等服务。
戒毒康复场所内的农村籍戒毒康复人员，户籍所在地的宅基地使用权、
农村土地承包经营权及其他的法定权利依法予以保留。
-/

/- 场所内农村籍人员土地权利。依法保留户籍所在地宅基地使用权，依法保留户籍所在地农村土地承包经营权。 -/
def ruralRehabilitationLandRights (homesteadUsePreserved: Bool) (contractedLandRightsPreserved: Bool) : Prop :=
  (homesteadUsePreserved = true) ∧ (contractedLandRightsPreserved = true)

theorem ruralRehabilitationLandRightsRequiresConsequence (homesteadUsePreserved: Bool) (contractedLandRightsPreserved: Bool)
    (h : ruralRehabilitationLandRights homesteadUsePreserved contractedLandRightsPreserved) : contractedLandRightsPreserved = true :=
  h.2

example : ruralRehabilitationLandRights true true := by unfold ruralRehabilitationLandRights; decide
example : ¬ ruralRehabilitationLandRights true false := by unfold ruralRehabilitationLandRights; decide

/- 原文
第三十四条　社区戒毒康复人员被依法拘留、逮捕的，社区戒毒康复中止，由羁押场所给予必要的戒毒治疗，被释放后继续接受社区戒毒康复。
社区戒毒康复人员被依法收监执行刑罚、采取强制性教育措施的，社区戒毒康复终止。
-/

/- 依法拘留、逮捕与释放。拘留或逮捕期间中止社区戒毒康复，释放后继续接受社区戒毒康复。 -/
def communityProgrammeAfterRelease (detainedOrArrested: Bool) (released: Bool) (suspendedDuringCustody: Bool) (resumed: Bool) : Prop :=
  (detainedOrArrested = true → suspendedDuringCustody = true) ∧ (detainedOrArrested = true ∧ released = true → resumed = true)

theorem communityProgrammeAfterReleaseRequiresConsequence (detainedOrArrested: Bool) (released: Bool) (suspendedDuringCustody: Bool) (resumed: Bool)
    (h : communityProgrammeAfterRelease detainedOrArrested released suspendedDuringCustody resumed) : detainedOrArrested = true ∧ released = true → resumed = true :=
  h.2

example : communityProgrammeAfterRelease true true true true := by unfold communityProgrammeAfterRelease; decide
example : ¬ communityProgrammeAfterRelease true true true false := by unfold communityProgrammeAfterRelease; decide

/- 原文
第三十五条　强制隔离戒毒人员被依法收监执行刑罚、采取强制性教育措施或者被依法拘留、逮捕，在监管场所、羁押场所经过必要戒毒治疗的，强制隔离戒毒的时间连续计算;刑罚执行完毕时、解除强制性教育措施时或者释放时强制隔离戒毒尚未期满的，继续执行强制隔离戒毒。
-/

/- 刑罚执行完毕、教育措施解除或释放后的执行。满足条文所列离开监管情形且强制隔离戒毒期限未满时，继续执行；期间具备条文所列治疗条件，期限连续计算。 -/
def unexpiredCompulsoryPeriod (eligibleTreatment: Bool) (countedContinuously: Bool) (released: Bool) (unexpired: Bool) (continued: Bool) : Prop :=
  (eligibleTreatment = true → countedContinuously = true) ∧ (released = true ∧ unexpired = true → continued = true)

theorem unexpiredCompulsoryPeriodRequiresConsequence (eligibleTreatment: Bool) (countedContinuously: Bool) (released: Bool) (unexpired: Bool) (continued: Bool)
    (h : unexpiredCompulsoryPeriod eligibleTreatment countedContinuously released unexpired continued) : released = true ∧ unexpired = true → continued = true :=
  h.2

example : unexpiredCompulsoryPeriod true true true true true := by unfold unexpiredCompulsoryPeriod; decide
example : ¬ unexpiredCompulsoryPeriod true true true true false := by unfold unexpiredCompulsoryPeriod; decide

/- 原文
第三十八条　戒毒康复人员在入学、就业、享受社会保障等方面不受歧视，法律法规有特别规定的除外。
吸毒人员在社区戒毒、社区康复和强制隔离戒毒期间的戒毒治疗、心理康复、生活保障等，符合条件的应当纳入相应的医疗保障和社会救助体系。
-/

/- 反歧视和符合条件人员保障。法律法规无特别规定时在入学、就业、社会保障等方面不得歧视；有关人员符合条件时纳入相应保障或救助体系。 -/
def rehabilitationProtections (exception: Bool) (discrimination: Bool) (eligible: Bool) (covered: Bool) : Prop :=
  (exception = false → discrimination = false) ∧ (eligible = true → covered = true)

theorem rehabilitationProtectionsRequiresConsequence (exception: Bool) (discrimination: Bool) (eligible: Bool) (covered: Bool)
    (h : rehabilitationProtections exception discrimination eligible covered) : eligible = true → covered = true :=
  h.2

example : rehabilitationProtections false false true true := by unfold rehabilitationProtections; decide
example : ¬ rehabilitationProtections false false true false := by unfold rehabilitationProtections; decide

/- 原文
第四十三条　本条例自2019年8月1日起施行，原2001年3月25日凉山彝族自治州第八届人民代表大会第一次会议通过，2001年5月25日四川省第九届人民代表大会常务委员会第二十三次会议批准的《凉山彝族自治州施行〈四川省禁毒条例〉补充规定》同时废止。
-/

/- 施行及旧补充规定废止。2019年8月1日施行条例，同日废止原补充规定。 -/
def drugRegulationTransition (date: Nat) (effective: Bool) (oldRepealed: Bool) : Prop :=
  (20190801 ≤ date → effective = true) ∧ (20190801 ≤ date → oldRepealed = true)

theorem drugRegulationTransitionRequiresConsequence (date: Nat) (effective: Bool) (oldRepealed: Bool)
    (h : drugRegulationTransition date effective oldRepealed) : 20190801 ≤ date → oldRepealed = true :=
  h.2

example : drugRegulationTransition 20190801 true true := by unfold drugRegulationTransition; decide
example : ¬ drugRegulationTransition 20190801 true false := by unfold drugRegulationTransition; decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州禁毒条例»


/- 《凉山彝族自治州禁毒条例》
凉山彝族自治州人民代表大会 · 索引公布日 2019-05-30，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州禁毒条例».Extra17

/- 原文
第十七条　禁止非法种植罂粟、古柯植物、大麻植物以及国家规定管制的可以用于提炼加工毒品的其他原植物。严禁在销售的食品、饮料中添加罂粟壳（籽、苗）等毒品原植物。
自治州各级人民政府发现非法种植毒品原植物的，应当立即采取措施予以制止、铲除。任何单位、组织或者公民发现非法种植毒品原植物的，应当及时向当地人民政府或者公安机关报告，当地人民政府应当采取措施予以制止、铲除。
-/

/- 禁止行为及发现非法种植后的报告。禁止非法种植及在销售食品饮料中添加条列原植物，单位组织公民发现非法种植须及时向当地政府或公安报告 -/
def illegalPlantingReportRequired (foundIllegalCultivation unitOrganizationOrCitizen : Bool) : Bool :=
  foundIllegalCultivation && unitOrganizationOrCitizen

def plantingReportCompliant (timely localGovernment publicSecurity : Bool) : Bool :=
  timely && (localGovernment || publicSecurity)

def saleAdditionProhibited (foodOrDrinkSold controlledSourcePlantAdded : Bool) : Bool :=
  foodOrDrinkSold && controlledSourcePlantAdded

def governmentInterventionRequired (localGovernment foundIllegalCultivation : Bool) : Bool :=
  localGovernment && foundIllegalCultivation

theorem illegalPlantingReportRequiredBoundary : illegalPlantingReportRequired true true = true ∧ illegalPlantingReportRequired false true = false := by decide

example : plantingReportCompliant true false true = true := by decide
example : plantingReportCompliant true false false = false := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州禁毒条例».Extra17
