import Std

/- 《大同市村务公开条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
-/

namespace LocalLaw.«山西省».«大同市».«大同市村务公开条例»

/- 原文
第九条　下列村务事项至少每季度公布一次：
（一）村集体经济项目的发包、出租、转让方案和承租、转让费的收取情况；
（二）村固定资产购进和维修计划和落实情况；
（三）村集体现金、银行存款、固定资产等财产，银行贷款、应收应付、单位往来等债权债务情况；
（四）村务办公经费的开支；
（五）水电等村集体统一服务项目的收费标准和收缴情况；
（六）五保户供养标准和供养费发放情况。
-/

/- 第九条所列村务事项的季度公布频率。以每个季度是否至少公布一次核对四个季度的公布情况。 -/
def quarterlyDisclosure (first second third fourth : Nat) : Bool :=
  decide (0 < first) && decide (0 < second) && decide (0 < third) && decide (0 < fourth)

theorem quarterlyDisclosureRejectsMissingFourthQuarter (first second third : Nat) :
    quarterlyDisclosure first second third 0 = false := by
  simp [quarterlyDisclosure]

example : quarterlyDisclosure 1 2 1 1 = true := by decide
example : quarterlyDisclosure 4 1 1 0 = false := by decide

/- 原文
第十四条　村务公开的内容应当通过村民委员会会议、村民代表议事会议和民主理财小组进行审议，审议通过后予以公开。
-/

/- 村务公开前的审议。村民委员会会议、村民代表议事会议和民主理财小组均审议通过后，模型判定满足公开前的审议条件。 -/
def disclosureReviewComplete (committee representatives financeGroup : Bool) : Bool :=
  committee && representatives && financeGroup

theorem disclosureRequiresAllReviews (committee representatives financeGroup : Bool) :
    disclosureReviewComplete committee representatives financeGroup = true ↔
      committee = true ∧ representatives = true ∧ financeGroup = true := by
  cases committee <;> cases representatives <;> cases financeGroup <;> decide

example : disclosureReviewComplete true true true = true := by decide
example : disclosureReviewComplete true false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市村务公开条例»
