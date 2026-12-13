import Std

/- 《长春市安全生产条例》
长春市人民代表大会常务委员会 · 索引公布日 2019-04-09，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市安全生产条例»

/- 原文
第三十条　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
在矿山、危险化学品、烟花爆竹、道路运输、建筑施工、民用爆炸物品、金属冶炼、渔业生产等高危行业领域强制实施安全生产责任保险制度。
鼓励其他生产经营单位投保安全生产责任保险；鼓励保险机构参与生产经营单位的风险评估管控。
-/

/- 生产经营单位的工伤保险义务。第一款要求生产经营单位依法参加工伤保险并为从业人员缴纳保险费。 -/
def compliesWithWorkInjuryInsurance
    (productionOperator enrolledLawfully contributionsPaid : Bool) : Prop :=
  productionOperator = true → enrolledLawfully = true ∧ contributionsPaid = true

theorem enrollment_does_not_replace_contributions
    (productionOperator enrolledLawfully contributionsPaid : Bool)
    (operator : productionOperator = true) (unpaid : contributionsPaid = false) :
    ¬ compliesWithWorkInjuryInsurance productionOperator enrolledLawfully contributionsPaid := by
  intro compliant
  exact Bool.noConfusion (unpaid.symm.trans (compliant operator).2)

example : compliesWithWorkInjuryInsurance true true true := by
  unfold compliesWithWorkInjuryInsurance
  decide
example : ¬ compliesWithWorkInjuryInsurance true true false := by
  unfold compliesWithWorkInjuryInsurance
  decide

end LocalLaw.«吉林省».«长春市».«长春市安全生产条例»
