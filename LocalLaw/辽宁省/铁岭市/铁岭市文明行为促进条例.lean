import Std

/- 《铁岭市文明行为促进条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-12
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市文明行为促进条例»

/- 原文
第五条　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算。
市、县（市、区）人民政府相关主管部门应当按照各自职责加强协作，共同做好文明行为促进工作。
乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实。
居（村）民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作。
-/

/- 文明行为促进工作的计划和预算。市、县（市、区）人民政府应将相关工作同时纳入国民经济和社会发展规划、年度计划，并将所需经费列入同级财政预算。 -/
def governmentPlanningCompliant (developmentPlan annualPlan sameLevelBudget : Bool) : Bool :=
  developmentPlan && annualPlan && sameLevelBudget

theorem planningWithoutBudgetFails :
    governmentPlanningCompliant true true false = false := by decide

example : governmentPlanningCompliant true true true = true := by decide
example : governmentPlanningCompliant true false true = false := by decide

/- 原文
第十九条　在维护校园秩序方面，自觉遵守下列文明行为规范：
（一）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚；
（二）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严；
（三）学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为；
（四）其他维护校园秩序的文明行为规范。
-/

/- 教育工作者维护校园秩序的要求。教育工作者应加强师德修养、文明教学、关爱学生并尊重学生人格尊严。各项履行情况由个案给定。 -/
def educatorConductCompliant (ethics civilTeaching care respectDignity : Bool) : Bool :=
  ethics && civilTeaching && care && respectDignity

theorem lackOfRespectViolatesEducatorRule (ethics civilTeaching care : Bool) :
    educatorConductCompliant ethics civilTeaching care false = false := by
  simp [educatorConductCompliant]

example : educatorConductCompliant true true true true = true := by decide
example : educatorConductCompliant true true true false = false := by decide

/- 原文
第二十二条　市、县（市、区）人民政府及有关部门，应当建立健全下列文明行为表彰激励机制：
（一）志愿服务激励机制。对在志愿服务事业发展中作出突出贡献的志愿者、志愿服务组织予以表彰、奖励；
（二）慈善公益激励机制。对从事慈善公益活动表现突出的，按照有关规定予以奖励；
（三）见义勇为激励机制。落实见义勇为伤亡人员保护、优待、抚恤补助政策，尊重、保护、帮助和奖励见义勇为人员；
（四）法律、法规规定的其他表彰激励机制。
-/

/- 志愿服务表彰与奖励。市、县（市、区）人民政府及有关部门对在志愿服务事业发展中作出突出贡献的志愿者或志愿服务组织予以表彰和奖励。突出贡献由外部给定。 -/
def volunteerRecognitionDue (volunteer organization outstandingContribution : Bool) : Bool :=
  (volunteer || organization) && outstandingContribution

theorem outstandingOrganizationQualifies (volunteer : Bool) :
    volunteerRecognitionDue volunteer true true = true := by
  simp [volunteerRecognitionDue]

example : volunteerRecognitionDue true false true = true := by decide
example : volunteerRecognitionDue false true false = false := by decide
example : volunteerRecognitionDue false false true = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市文明行为促进条例»
