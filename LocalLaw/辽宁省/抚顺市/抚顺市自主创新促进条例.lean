import Std

/- 《抚顺市自主创新促进条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128190ec159dc
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市自主创新促进条例»

/- 原文
第三十一条　建立以政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科技投入体系。
市、县、区财政用于科学技术经费的增长幅度，应高于本级财政经常性收入的增长幅度。
全市科技研究开发经费应逐年增长，占全市生产总值的比例应高于全省平均水平。
-/

/- 第三十一条第二款。市、县、区财政科学技术经费的增长幅度应严格高于本级财政经常性收入的增长幅度，模型采用同一精度的有符号整数表示增长幅度 -/
def fiscalScienceGrowthAboveRevenue (scienceGrowth revenueGrowth : Int) : Prop :=
  revenueGrowth < scienceGrowth

theorem equalGrowthFailsFundingRequirement (growth : Int) :
    ¬ fiscalScienceGrowthAboveRevenue growth growth :=
  Int.lt_irrefl growth

example : fiscalScienceGrowthAboveRevenue 12 10 := by
  unfold fiscalScienceGrowthAboveRevenue
  decide
example : ¬ fiscalScienceGrowthAboveRevenue 10 10 := by
  unfold fiscalScienceGrowthAboveRevenue
  decide

/- 原文
第三十九条　有下列行为之一的，除依法承担法律责任外，取消直接责任人员或者法人单位申报科学技术项目和科学技术奖励资格；情节严重的，一定期限内不得申请财政科学技术经费资助：
(一)采取欺骗手段获取科学技术项目、财政科学技术经费或者科学技术奖励的；
(二)采用剽窃、篡改、假冒等方式侵害他人专利权、著作权和其他科学技术成果，或者在自主创新活动中弄虚作假的；
(三)阻挠或者故意规避政府有关部门依法对科学技术计划项目的监督、检查和验收，情节严重的；
(四)泄露国家秘密和商业秘密的；
(五)违反法律、法规规定的其他行为。
-/

/- 第三十九条首段及第一项。直接责任人员或法人单位以欺骗手段获取科学技术项目、财政科学技术经费或科学技术奖励时，取消其科技项目和科技奖励申报资格 -/
def fraudDisqualification (directlyResponsible fraudulentProject
    fraudulentFunding fraudulentAward : Bool) : Prop :=
  directlyResponsible = true ∧
    (fraudulentProject = true ∨ fraudulentFunding = true ∨ fraudulentAward = true)

theorem fraudulentFundingTriggersDisqualification (project award : Bool) :
    fraudDisqualification true project true award :=
  ⟨rfl, Or.inr (Or.inl rfl)⟩

example : fraudDisqualification true false true false :=
  fraudulentFundingTriggersDisqualification false false
example : ¬ fraudDisqualification true false false false := by
  unfold fraudDisqualification
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市自主创新促进条例»
