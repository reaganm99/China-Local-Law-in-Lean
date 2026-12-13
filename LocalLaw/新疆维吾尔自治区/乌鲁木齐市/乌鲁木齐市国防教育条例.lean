import Std

/- 《乌鲁木齐市国防教育条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128645dfe234e
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市国防教育条例»

/- 原文
第一条　为了增强公民的国防观念，促进国防建设，保障社会主义经济建设和各项事业的顺利进行，根据《中华人民共和国宪法》及有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法依据与地方实际。以有法律依据且结合本市实际为立法背景。 -/
def hasEnactmentBasis (legalBasis : Bool) (localContext : Bool) : Bool :=
  legalBasis && localContext

theorem hasEnactmentBasisAcceptsSpecifiedCase : hasEnactmentBasis true true = true := by decide

example : hasEnactmentBasis true true = true := by decide
example : hasEnactmentBasis true false = false := by decide

/- 原文
第二条　国防教育是对公民进行以爱国主义为核心内容的有关国防观念、国防法律法规、国防知识技能和增强公民履行保卫祖国及其它国防义务自觉性的教育。
-/

/- 教育定义中的核心内容。在面向公民的教育中以爱国主义为核心。 -/
def hasEducationCore (civicAudience : Bool) (patrioticCore : Bool) : Bool :=
  civicAudience && patrioticCore

theorem hasEducationCoreAcceptsSpecifiedCase : hasEducationCore true true = true := by decide

example : hasEducationCore true true = true := by decide
example : hasEducationCore true false = false := by decide

/- 原文
第三条　开展国防教育是全社会的共同责任，接受国防教育是公民依法享有的权利和应尽的义务。凡具有接受教育能力的公民，均应接受国防教育。
-/

/- 公民受教育义务。有受教育能力的公民应接受教育。 -/
def mustReceiveEducation (citizen : Bool) (ableToReceive : Bool) : Bool :=
  citizen && ableToReceive

theorem mustReceiveEducationAcceptsSpecifiedCase : mustReceiveEducation true true = true := by decide

example : mustReceiveEducation true true = true := by decide
example : mustReceiveEducation true false = false := by decide

/- 原文
第四条　国防教育应当贯彻着眼长期、讲求实效、稳步发展的方针，坚持经常教育与集中教育、重点教育与普及教育、理论教育与实际训练相结合的原则，充分发挥专门机构和社会各界的积极性，运用多种形式和方法因地制宜地进行。
-/

/- 经常教育与集中教育相结合。经常教育和集中教育均纳入安排。 -/
def combinesEducationSchedules (regular : Bool) (concentrated : Bool) : Bool :=
  regular && concentrated

theorem combinesEducationSchedulesAcceptsSpecifiedCase : combinesEducationSchedules true true = true := by decide

example : combinesEducationSchedules true true = true := by decide
example : combinesEducationSchedules false true = false := by decide

/- 原文
第五条　市、区(县)的国防教育委员会，在同级人民政府的领导下，负责本行政区域内的国防教育工作。国防教育委员会设立的办事机构，负责日常工作。
乡(镇)人民政府和街道办事处应确定一个部门或指定专人负责国防教育工作。
-/

/- 乡镇和街道职责。须确定一个部门或指定专人负责。 -/
def designatesLocalAdministrator (designatedDepartment : Bool) (designatedPerson : Bool) : Bool :=
  designatedDepartment || designatedPerson

theorem designatesLocalAdministratorAcceptsSpecifiedCase : designatesLocalAdministrator false true = true := by decide

example : designatesLocalAdministrator false true = true := by decide
example : designatesLocalAdministrator false false = false := by decide

/- 原文
第六条　国防教育委员会的职责：
（一）制定本行政区域国防教育规划；
（二）贯彻执行有关国防教育的法律、法规和方针、政策；
（三） 研究解决本行政区域国防教育工作的重大问题；
（四）组织、指导和协调本行政区域内的国防教育工作；
（五）表彰国防教育的先进单位和个人，处理违反本条例的有关事项。
-/

/- 委员会规划职责。委员会负责本行政区域的教育规划。 -/
def hasPlanningResponsibility (committee : Bool) (ownArea : Bool) : Bool :=
  committee && ownArea

theorem hasPlanningResponsibilityAcceptsSpecifiedCase : hasPlanningResponsibility true true = true := by decide

example : hasPlanningResponsibility true true = true := by decide
example : hasPlanningResponsibility true false = false := by decide

/- 原文
第七条　各有关机关、部门和社会团体在国防教育工作中应当密切配合，各尽其责。
（一）宣传、文化、新闻、司法部门负责国防教育的社会宣传教育和国防教育法律知识的普及；
（二）教育部门负责在校学生的国防教育，并把国防教育列入教育（教学）计划；
（三）人民武装部门负责民兵、预备役人员和兵员征集对象的国防教育，并协助其他部门开展全民国防教育；
（四）民政、人事、劳动部门，应当结合拥军优属、安置转业复员退伍军人、干部工人培训等工作，开展国防教育；
（五）科技、卫生、体育、人防部门分别负责普及国防科技知识、战地救护培训，开展军事体育、人防知识教育；
（六）工会、共产主义青年团、妇女联合会等社会团体，应当开展群众性的国防教育。
-/

/- 教育部门教学计划。教育部门负责在校学生教育并将其列入教学计划。 -/
def mustIncludeInTeachingPlan (educationDepartment : Bool) (enrolledAudience : Bool) : Bool :=
  educationDepartment && enrolledAudience

theorem mustIncludeInTeachingPlanAcceptsSpecifiedCase : mustIncludeInTeachingPlan true true = true := by decide

example : mustIncludeInTeachingPlan true true = true := by decide
example : mustIncludeInTeachingPlan false true = false := by decide

/- 原文
第八条　驻乌鲁木齐市的人民解放军和人民武装警察部队应当支持和配合地方开展国防教育工作。
-/

/- 驻市单位与地方配合。驻市的规定单位应配合地方开展教育。 -/
def mustCooperateLocally (specifiedUnit : Bool) (stationedInCity : Bool) : Bool :=
  specifiedUnit && stationedInCity

theorem mustCooperateLocallyAcceptsSpecifiedCase : mustCooperateLocally true true = true := by decide

example : mustCooperateLocally true true = true := by decide
example : mustCooperateLocally true false = false := by decide

/- 原文
第九条　国防教育分为重点教育和普及教育。国家机关、社会团体和学校的工作人员，企业、事业单位的负责人，现役军人、民兵、预备役人员，高等院校、高级中学、中等专业学校、职业技术学校、技工学校的学生，接受重点教育；其他公民接受普及教育。
-/

/- 学校学生中的重点教育对象。所列类别学校的在校学生接受重点教育。 -/
def studentReceivesFocusedEducation (enrolled : Bool) (specifiedSchoolCategory : Bool) : Bool :=
  enrolled && specifiedSchoolCategory

theorem studentReceivesFocusedEducationAcceptsSpecifiedCase : studentReceivesFocusedEducation true true = true := by decide

example : studentReceivesFocusedEducation true true = true := by decide
example : studentReceivesFocusedEducation true false = false := by decide

/- 原文
第十条　普及教育的主要内容包括国防历史和现状、公民的国防权利和义务、军事常识、国防法制等。
重点教育除前款所列内容外，适当增加国防理论、国防科技、国防经济和军事技能等内容。
-/

/- 普及和重点教育的共同内容。两类教育均含公民国防权利义务内容。 -/
def coversCivicDuties (generalEducation : Bool) (focusedEducation : Bool) : Bool :=
  generalEducation || focusedEducation

theorem coversCivicDutiesAcceptsSpecifiedCase : coversCivicDuties false true = true := by decide

example : coversCivicDuties false true = true := by decide
example : coversCivicDuties false false = false := by decide

/- 原文
第十一条　国防教育应当根据不同教育对象的特点，分别采取下列方式进行：
（一）对国家机关、社会团体、学校的工作人员和企业、事业单位的负责人，通过各类干部学校、培训班及其他方式进行；
（二）对民兵、预备役人员，通过政治教育、军事训练、组织整顿等方式进行；
（三）对高等院校、高级中学、中等专业学校、职业技术学校、技工学校的学生，通过课堂教育、军训或其他方式进行；
（四）现役军人的国防教育，由所在部队根据军事机关的规定组织进行；
（五）对初级中学和小学的学生，结合各学科教学和课外活动进行；
（六）对其他公民，结合思想政治教育、法制教育、拥军优属、军民共建社会主义精神文明、征兵工作、人防建设、庆祝重大节日等活动进行。
-/

/- 初级中学和小学教育方式。结合学科教学和课外活动开展。 -/
def combinesSchoolActivities (subjectTeaching : Bool) (extracurricularActivities : Bool) : Bool :=
  subjectTeaching && extracurricularActivities

theorem combinesSchoolActivitiesAcceptsSpecifiedCase : combinesSchoolActivities true true = true := by decide

example : combinesSchoolActivities true true = true := by decide
example : combinesSchoolActivities true false = false := by decide

/- 原文
第十二条　国防教育的教员应当从符合下列条件的人员中聘任：
（一）热爱中华人民共和国，坚持四项基本原则；
（二）具有较丰富的国防知识或者一定的军事技能；
（三）具有较强的组织和表达能力；
（四）身体健康，能胜任国防教育工作。
各级国防教育委员会应当采取多种形式培训国防教育的教员。
-/

/- 教员聘任的组织表达条件。组织能力和表达能力均达到要求。 -/
def meetsCommunicationCondition (organizationalAbility : Bool) (expressionAbility : Bool) : Bool :=
  organizationalAbility && expressionAbility

theorem meetsCommunicationConditionAcceptsSpecifiedCase : meetsCommunicationCondition true true = true := by decide

example : meetsCommunicationCondition true true = true := by decide
example : meetsCommunicationCondition false true = false := by decide

/- 原文
第十三条　国防教育的教材由市国防教育委员会根据本市实际情况组织编写。
-/

/- 教材编写组织责任。由市委员会按本市实际组织编写。 -/
def hasTextbookOrganization (cityCommittee : Bool) (usesLocalContext : Bool) : Bool :=
  cityCommittee && usesLocalContext

theorem hasTextbookOrganizationAcceptsSpecifiedCase : hasTextbookOrganization true true = true := by decide

example : hasTextbookOrganization true true = true := by decide
example : hasTextbookOrganization true false = false := by decide

/- 原文
第十六条　对在国防教育工作中做出显著成绩或突出贡献的单位和个人，由各级人民政府或国防教育委员会予以表彰、奖励。
-/

/- 表彰奖励对象。有显著成绩或突出贡献即可符合所列成绩条件。 -/
def meetsRecognitionThreshold (notableAchievement : Bool) (outstandingContribution : Bool) : Bool :=
  notableAchievement || outstandingContribution

theorem meetsRecognitionThresholdAcceptsSpecifiedCase : meetsRecognitionThreshold false true = true := by decide

example : meetsRecognitionThreshold false true = true := by decide
example : meetsRecognitionThreshold false false = false := by decide

/- 原文
第十八条　依照本条例作出的行政处罚决定，当事人不服的，可依照《中华人民共和国行政诉讼法》、《中华人民共和国行政复议法》申请行政复议或提起行政诉讼。
-/

/- 行政处罚救济。当事人不服本条例行政处罚决定的，可选择复议或诉讼。 -/
def hasReviewRoute (disputedPenalty : Bool) (reconsideration : Bool) (litigation : Bool) : Bool :=
  disputedPenalty && (reconsideration || litigation)

theorem hasReviewRouteAcceptsSpecifiedCase : hasReviewRoute true false true = true := by decide

example : hasReviewRoute true false true = true := by decide
example : hasReviewRoute false true true = false := by decide

/- 原文
第十九条　本条例具体应用中的问题，由市国防教育委员会负责解释。
-/

/- 具体应用问题的解释。由市级委员会解释本条例具体应用问题。 -/
def isAssignedInterpretation (cityCommittee : Bool) (concreteApplication : Bool) : Bool :=
  cityCommittee && concreteApplication

theorem isAssignedInterpretationAcceptsSpecifiedCase : isAssignedInterpretation true true = true := by decide

example : isAssignedInterpretation true true = true := by decide
example : isAssignedInterpretation true false = false := by decide

/- 原文
第二十条　本条例自公布之日起施行。
-/

/- 施行起点与前一日边界。以公布日为施行起点。 -/
def effectiveFromPublication (publication day : Nat) : Prop :=
  publication ≤ day

theorem publicationBoundary (previous : Nat) :
    effectiveFromPublication (previous + 1) (previous + 1) ∧
      ¬ effectiveFromPublication (previous + 1) previous := by
  exact ⟨Nat.le_refl _, Nat.not_succ_le_self _⟩

example : effectiveFromPublication 1 1 := by unfold effectiveFromPublication; decide
example : ¬ effectiveFromPublication 1 0 := by unfold effectiveFromPublication; decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市国防教育条例»
