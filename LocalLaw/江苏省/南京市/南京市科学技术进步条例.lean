import Std

/- 《南京市科学技术进步条例》
南京市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术进步条例»

/- 原文
第八条　市、区人民政府和江北新区管理机构应当按照国家和省、市有关规定，确保财政用于科学技术经费的增长幅度高于财政经常性收入的增长幅度，确保财政对科技投入的力度只增不减，加大财政科技资金对基础研究的支持力度；改进财政科技投入方式，引导推动全社会科学技术研究开发经费持续稳定增长。
-/

/- 市、区人民政府和江北新区管理机构的两项财政科技投入要求。财政科技经费增幅应严格高于财政经常性收入增幅，财政对科技投入力度应只增不减。 -/
def fiscalScienceFundingMet (scienceGrowth recurringRevenueGrowth previousEffort currentEffort : Int) : Prop :=
  recurringRevenueGrowth < scienceGrowth ∧ previousEffort ≤ currentEffort

theorem equalGrowthFailsFundingRule (growth previousEffort currentEffort : Int) :
    ¬ fiscalScienceFundingMet growth growth previousEffort currentEffort := by
  intro h
  exact (Int.lt_irrefl growth) h.1

example : fiscalScienceFundingMet 5 4 10 10 := by
  unfold fiscalScienceFundingMet
  decide

example : ¬ fiscalScienceFundingMet 5 4 10 9 := by
  unfold fiscalScienceFundingMet
  decide

/- 原文
第四十四条　利用财政性资金设立的科学技术研究开发机构、高等学校以及其他从事科研活动的事业单位，按照国家和省、市有关规定，扩大选人用人、职称评审、薪酬分配、机构设置、科研立项、设备采购、成果处置等方面的自主权；以市场委托方式取得的项目经费，在纳入本单位财务统一管理的前提下，可以按照委托方要求或者合同约定的方式使用。
-/

/- 本条所列科研等单位以市场委托方式取得的项目经费。项目经费须纳入本单位财务统一管理，方可依委托方要求或者合同约定的方式使用。 -/
def marketCommissionUseAllowed (unifiedManagement followsClient followsContract : Bool) : Bool :=
  unifiedManagement && (followsClient || followsContract)

theorem marketCommissionFundsRequireUnifiedManagement (client contract : Bool) :
    marketCommissionUseAllowed false client contract = false := by
  rfl

example : marketCommissionUseAllowed true false true = true := by decide
example : marketCommissionUseAllowed false true false = false := by decide
example : marketCommissionUseAllowed true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市科学技术进步条例»
