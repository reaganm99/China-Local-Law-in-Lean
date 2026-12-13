import Std

/- 《梅州市青少年足球发展促进条例》
梅州市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市青少年足球发展促进条例»

/- 原文
第二十条　职业足球俱乐部按照各级足球协会的要求，结合自身实际，组建适龄梯队，制定训练和发展计划，配备专业人员进行管理和运行。
市、县级人民政府及其体育、教育行政部门通过购买服务等方式支持职业足球俱乐部与足球协会、青少年足球训练中心、各类学校共建梯队。
-/

/- 职业足球俱乐部适龄梯队建设。职业俱乐部组建适龄梯队，制定训练和发展计划，并配备专业人员进行管理和运行。 -/
def youthAcademyArrangements
    (ageAppropriateTeams trainingPlan developmentPlan professionalStaff : Bool) : Bool :=
  ageAppropriateTeams && trainingPlan && developmentPlan && professionalStaff

theorem academyRequiresTrainingAndDevelopmentPlans
    (teams training development staff : Bool)
    (compliant : youthAcademyArrangements teams training development staff = true) :
    training = true ∧ development = true := by
  simp [youthAcademyArrangements, Bool.and_eq_true] at compliant
  exact ⟨compliant.1.1.2, compliant.1.2⟩

example : youthAcademyArrangements true true true true = true := by decide
example : youthAcademyArrangements true false true true = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市青少年足球发展促进条例»
