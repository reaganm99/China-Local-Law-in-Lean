import Std

/- 《宁夏回族自治区禁毒条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区禁毒条例»

/- 原文
第三条　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，制定专项规划和年度计划。
县级以上人民政府应当将禁毒工作经费列入本级财政预算，建立稳定的经费保障机制。
-/

/- 县级以上人民政府的行政规划和经费。县级以上人民政府应当统筹发展规划、专项规划和年度计划，并在本级财政预算中安排经费及建立稳定保障机制。 -/
def fundingDutyMet (includedInOwnBudget stableFundingMechanism : Bool) : Bool :=
  includedInOwnBudget && stableFundingMechanism

theorem budgetAloneDoesNotSatisfyFundingDuty :
    fundingDutyMet true false = false := by decide

example : fundingDutyMet true true = true := by decide
example : fundingDutyMet false true = false := by decide

/- 原文
第八条　县级以上人民政府及其教育主管部门应当加强对学校禁毒教育工作的组织领导，将禁毒教育纳入学校教育教学内容和考试内容并进行督导。学校每学期安排禁毒教育不少于两课时。
公安、司法行政、卫生健康、市场监督管理等主管部门应当协助教育主管部门、学校开展禁毒教育，推动学校禁毒教育与家庭、社会禁毒教育有效衔接。
学校禁毒教育工作应当接受所在地教育主管部门和禁毒委员会办公室的指导和监督。
-/

/- 学校公益教育课时。学校每学期应安排至少两课时的专题教育。 -/
def termHoursMeetRequirement (hours : Nat) : Prop :=
  2 ≤ hours

theorem fewerThanTwoHoursFailsTermRequirement (hours : Nat) (shortfall : hours < 2) :
    ¬ termHoursMeetRequirement hours := by
  exact Nat.not_le_of_gt shortfall

example : termHoursMeetRequirement 2 := by unfold termHoursMeetRequirement; decide
example : ¬ termHoursMeetRequirement 1 := by unfold termHoursMeetRequirement; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区禁毒条例»
