import Std

/- 《山西省森林公园条例》
山西省人民代表大会常务委员会 · 索引公布日 2013-08-01，施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
-/

namespace LocalLaw.«山西省».«本级».«山西省森林公园条例»

/- 原文
第十七条　森林公园管理单位在林业主管部门和森林公园管理机构的监督指导下，负责组织编制、实施森林公园总体规划。
编制或者修编森林公园总体规划的设计（咨询）单位，应当具有工程规划设计国家乙级以上资质。
-/

/- 森林公园总体规划设计资质。编制或修编总体规划的设计咨询单位须具备国家工程规划设计乙级以上资质 -/
def meetsPlanningQualification (drafts revises hasGradeBOrHigher : Bool) : Bool :=
  !(drafts || revises) || hasGradeBOrHigher

theorem gradeBelowB_failsForPlanning (drafts revises : Bool)
    (assigned : (drafts || revises) = true) :
    meetsPlanningQualification drafts revises false = false := by
  simp [meetsPlanningQualification, assigned]

example : meetsPlanningQualification true false true = true := by decide
example : meetsPlanningQualification false true false = false := by decide

/- 原文
第三十五条　国有林单位设立的森林公园，其门票以及相关收入应当上缴同级财政，实行收支两条线管理，专项用于森林公园建设、维护和管理。
森林公园门票收入的百分之三统一上缴省财政，统筹用于全省森林风景资源调查、监测、建档和森林公园的管理工作。
-/

/- 森林公园门票收入上缴省财政比例。按精确比例核验，收入和上缴额使用同一计量单位 -/
def provincialShare (ticketRevenue remittance : Nat) : Prop :=
  100 * remittance = 3 * ticketRevenue

theorem provincialShare_unique (ticketRevenue first second : Nat)
    (hFirst : provincialShare ticketRevenue first)
    (hSecond : provincialShare ticketRevenue second) : first = second := by
  unfold provincialShare at hFirst hSecond
  omega

example : provincialShare 2500 75 := by unfold provincialShare; decide
example : ¬ provincialShare 2500 76 := by unfold provincialShare; decide

end LocalLaw.«山西省».«本级».«山西省森林公园条例»
