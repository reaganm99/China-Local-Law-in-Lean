import Std

/- 《广州市中小学生心理健康促进条例》
广州市人民代表大会常务委员会 · 索引公布日 2024-10-11，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
-/

namespace LocalLaw.«广东省».«广州市».«广州市中小学生心理健康促进条例»

/- 原文
第一条　为了培育中小学生阳光乐观、意志坚强、积极进取的心理品质，预防中小学生的心理行为问题，培养德智体美劳全面发展的社会主义建设者和接班人，根据有关法律法规，结合本市实际制定本条例。
-/

/- 立法目的。仅识别培育心理品质与预防心理行为问题的并列表述。 -/
def statesStudentWellbeingAims (cultivation prevention : Bool) : Bool :=
  cultivation && prevention

theorem statesStudentWellbeingAimsPositiveCase : statesStudentWellbeingAims true true = true := by decide

example : statesStudentWellbeingAims true true = true := by decide
example : statesStudentWellbeingAims true false = false := by decide

/- 原文
第五条　市人民政府将中小学生心理健康促进工作纳入区人民政府履行职责的评价范畴，相关部门、团体将中小学生心理健康促进工作作为履职评价的重要内容。
-/

/- 政府评价。区政府履职评价事项包含中小学生心理健康促进工作。 -/
def districtEvaluationRequired (cityEvaluation districtDuties : Bool) : Bool :=
  cityEvaluation && districtDuties

theorem districtEvaluationRequiredPositiveCase : districtEvaluationRequired true true = true := by decide

example : districtEvaluationRequired true true = true := by decide
example : districtEvaluationRequired true false = false := by decide

/- 原文
第六条　中小学校主管部门、卫生健康部门、科学技术协会等单位应当广泛开展中小学生心理健康知识和预防心理行为问题的科普活动，广播、电视、网络等媒体应当宣传心理健康知识，增进公众对中小学生的心理健康的正确认识，提升教职工、父母或者其他监护人开展青少年心理健康教育的能力，提高中小学生自我心理认知能力。
-/

/- 科普宣传。主管部门开展科普与媒体宣传均属于本条规定的公共宣传工作。 -/
def publicEducationDutiesMet (departmentOutreach mediaOutreach : Bool) : Bool :=
  departmentOutreach && mediaOutreach

theorem publicEducationDutiesMetPositiveCase : publicEducationDutiesMet true true = true := by decide

example : publicEducationDutiesMet true true = true := by decide
example : publicEducationDutiesMet true false = false := by decide

/- 原文
第十条　学校教职工分别按照以下职责促进中小学生心理健康：
（一）校长全面负责学校心理健康促进工作；
（二）分管副校长统筹协调学校心理健康促进工作；
（三）心理健康教育教师负责在职责范围内落实心理健康促进工作；
（四）年级主任应当掌握所负责年级需要重点关注的学生的心理健康状况，协调班主任促进学生心理健康；
（五）班主任应当了解所负责班学生的心理状况，促进学生心理健康；
（六）学科教师在日常教育教学工作过程中应当关注学生心理健康状况，发现异常情况应当及时告知班主任；
（七）学校医务人员在日常诊疗工作过程中发现学生心理异常状况应当及时告知班主任或者年级主任、分管副校长；
（八）其他教职工在日常工作中注意发现学生心理异常状况并及时报告。
-/

/- 校内分工。校长全面负责，分管副校长负责统筹协调。 -/
def schoolLeadershipRolesMet (principalResponsible deputyCoordinating : Bool) : Bool :=
  principalResponsible && deputyCoordinating

theorem schoolLeadershipRolesMetPositiveCase : schoolLeadershipRolesMet true true = true := by decide

example : schoolLeadershipRolesMet true true = true := by decide
example : schoolLeadershipRolesMet false true = false := by decide

/- 原文
第十九条　卫生健康部门会同中小学校主管部门组建中小学生心理健康专家团队，加强对学生常见心理问题和心理障碍的分析研究，为学校开展心理健康教育工作提供培训和技术指导，协助学校开展心理危机干预等工作。
卫生健康部门配合中小学校主管部门为学校配备兼职卫生健康副校长，帮助学校开展严重心理行为问题和疑似精神障碍学生的转介工作，定期组织学校从事心理健康工作的教职工与医院的精神（心理）科医护人员开展业务交流学习。
-/

/- 部门协作。卫生健康部门会同中小学校主管部门组建专家团队。 -/
def expertTeamJointlyOrganized (healthAuthority educationAuthority : Bool) : Bool :=
  healthAuthority && educationAuthority

theorem expertTeamJointlyOrganizedPositiveCase : expertTeamJointlyOrganized true true = true := by decide

example : expertTeamJointlyOrganized true true = true := by decide
example : expertTeamJointlyOrganized true false = false := by decide

/- 原文
第三十一条　各级人民政府及其有关部门、团体和工作人员有下列行为之一的，由有权机关责令改正，对单位给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第八条规定，未依照职责运用服务热线电话或者网络平台提供心理咨询服务的；
（二）违反本条例第十五条规定，未建立防治学生欺凌协调机制或者未按规定处置学生欺凌或者涉嫌其他侵害未成年学生的犯罪的；
（三）违反本条例第十九条规定，未组建中小学生心理健康专家团队或者未配备卫生健康副校长的；
（四）违反本条例第二十条规定，未建立心理危机事件联防联控工作机制或者未按规定及时处置中小学生心理危机事件的；
（五）违反本条例第二十三条规定，未建立医院与学校协作机制的；
（六）违反本条例第二十九条规定，未开展网上有害信息巡查处理或者网络舆情监测应对的；
（七）违反本条例第三十条规定，未履行保密责任的；
（八）其他未尽本条例规定职责的行为。
-/

/- 行政纠正。政府有关部门未履行保密责任时，由有权机关责令改正。 -/
def authorityCorrectionForConfidentialityBreach (coveredDepartment confidentialityKept : Bool) : Bool :=
  coveredDepartment && !confidentialityKept

theorem authorityCorrectionForConfidentialityBreachPositiveCase : authorityCorrectionForConfidentialityBreach true false = true := by decide

example : authorityCorrectionForConfidentialityBreach true false = true := by decide
example : authorityCorrectionForConfidentialityBreach true true = false := by decide

/- 原文
第三十二条　学校及其工作人员有下列情形之一的，由中小学校主管部门责令改正，对单位给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反本条例第十五条规定，未建立防治学生欺凌制度或者未按规定报告、处置学生欺凌或者涉嫌其他侵害未成年学生的犯罪的；
（二）违反本条例第十六条规定，未建立学生心理健康档案或者未开展心理健康状况普查和测评的；
（三）违反本条例第二十四条规定，未按规定办理学生休学复学的；
（四）违反本条例第二十七条规定，未配备专职心理健康教育教师或者设置心理辅导室的；
（五）违反本条例第三十条规定，未履行保密责任或者签订保密协议的。
-/

/- 校方责任。学校未按规定办理休学复学时，由学校主管部门责令改正。 -/
def schoolCorrectionForEnrollmentBreach (coveredSchool handledAsRequired : Bool) : Bool :=
  coveredSchool && !handledAsRequired

theorem schoolCorrectionForEnrollmentBreachPositiveCase : schoolCorrectionForEnrollmentBreach true false = true := by decide

example : schoolCorrectionForEnrollmentBreach true false = true := by decide
example : schoolCorrectionForEnrollmentBreach true true = false := by decide

/- 原文
第三十三条　中小学生的父母或者其他监护人有下列情形之一，不履行监护职责的，由其居住地的居民委员会、村民委员会予以劝诫、制止；情节严重的由公安机关对其予以训诫，并可以责令其接受家庭教育指导：
（一）违反本条例第二十一条第二款规定，未带被监护人到专业机构接受心理咨询或者就诊或者未做好看护的；
（二）违反本条例第二十一条第三款规定，阻拦中小学生接受心理咨询或者就诊的；
（三）违反本条例第二十二条第一款规定，未成年学生的父母或者其他监护人不履行看护、陪护、送诊责任的。
-/

/- 属地劝诫程序。在本条所列监护职责不履行情形成立时，属地居民委员会或村民委员会予以劝诫、制止。 -/
def localCommitteeIntervenes (specifiedBreach localResidentCommittee localVillageCommittee : Bool) : Bool :=
  specifiedBreach && (localResidentCommittee || localVillageCommittee)

theorem localCommitteeIntervenesPositiveCase : localCommitteeIntervenes true false true = true := by decide

example : localCommitteeIntervenes true false true = true := by decide
example : localCommitteeIntervenes true false false = false := by decide

end LocalLaw.«广东省».«广州市».«广州市中小学生心理健康促进条例»
