import Std

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2016-12-07
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国促进科技成果转化法》规定»

/- 原文
第十九条　由财政资金形成的，不涉及国防、国家安全、国家利益、重大社会公共利益的科技成果的使用权、处置权和收益权，全部下放给符合条件的项目承担单位。由财政资金设立的科研院所、高等院校，其持有的科技成果，可以自主决定转让、许可或者作价投资，转化科技成果获得的收入全部留归本单位，纳入本单位预算，不再上缴国库，在对完成、转化职务科技成果做出重要贡献人员给予奖励和报酬后，用于本单位的科研以及成果转化工作，并对技术转移机构的运行和发展给予保障。
允许高等院校、科研机构与发明人团队组成的公司之间，通过约定以股份或者出资比例方式进行知识产权奖励，对既有职务科技成果进行分割确权，以共同申请知识产权的方式分割新的职务科技成果权属。
-/

/- 财政设立科研院所、高校的持有成果及转化收入。由财政资金设立且持有成果的科研院所或高校，转化收入留单位并纳入预算 -/
inductive ResearchInstitution where
  | institute | university | other
  deriving DecidableEq

def revenueRetainedInBudget
    (institution : ResearchInstitution) (fiscallyEstablished holdsResult gainedRevenue : Bool) : Bool :=
  (decide (institution = .institute) || decide (institution = .university)) &&
    fiscallyEstablished && holdsResult && gainedRevenue

theorem retainedRevenueNeedsHeldResult (institution : ResearchInstitution) (gained : Bool) :
    revenueRetainedInBudget institution true false gained = false := by
  cases institution <;> cases gained <;> decide

example : revenueRetainedInBudget .university true true true = true := by decide
example : revenueRetainedInBudget .institute false true true = false := by decide

/- 原文
第二十四条　在科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的，单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果在本省转化后续价值变化产生的决策责任。
-/

/- 定价决策责任的免除。本省转化后续价值变化产生的定价决策责任，在符合定价路径且领导勤勉尽责、未牟取非法利益时免除 -/
def pricingLiabilityExempt
    (laterLocalValueChange diligent tookIllegalBenefit marketPricing negotiated
      unitNotice marketNotice : Bool) : Bool :=
  laterLocalValueChange && diligent && !tookIllegalBenefit &&
    (marketPricing || (negotiated && unitNotice && marketNotice))

theorem negotiatedPriceRequiresBothNotices (u m : Bool) :
    pricingLiabilityExempt true true false false true u m = (u && m) := rfl

example : pricingLiabilityExempt true true false false true true true = true := by decide
example : pricingLiabilityExempt true true false false true true false = false := by decide
example : pricingLiabilityExempt true true true true false false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国促进科技成果转化法》规定»
