import Std

/-
《北京市促进中小企业发展条例》 · 2013年12月27日通过，2020年9月25日修订，2020年12月1日起施行
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
-/

namespace LocalLaw.«北京市».«中小企业发展»

/- 原文
第二条　本市促进中小企业发展工作适用本条例。

本条例所称中小企业，是指依法在本市行政区域内设立，并符合国家划型标准的中型企业、小型企业和微型企业。
-/

inductive EnterpriseSize where
  | large
  | medium
  | small
  | micro

/- size 由国家划型标准确定，lawfullyEstablishedInBeijing 包含设立地及依法设立两项事实。 -/
def isBeijingSME (lawfullyEstablishedInBeijing : Bool) (size : EnterpriseSize) : Bool :=
  lawfullyEstablishedInBeijing &&
    match size with
    | .medium | .small | .micro => true
    | .large => false

theorem qualifyingEnterpriseSizes (size : EnterpriseSize) :
    isBeijingSME true size = true ↔
      size = .medium ∨ size = .small ∨ size = .micro := by
  cases size <;> simp [isBeijingSME]

example : isBeijingSME true .micro = true := by decide
example : isBeijingSME true .large = false := by decide
example : isBeijingSME false .small = false := by decide

/- 原文
第十六条　本市设立中小企业发展基金，遵循政策性导向和市场化运作原则，引导和带动社会资金通过合作设立子基金、直接投资等方式，重点支持处于初创期、成长期的中小企业，重点支持拥有自主核心技术、前沿技术的创新型中小企业以及利用新技术、新模式改造提升传统产业的中小企业；其中，投资于初创期中小企业资金占比不低于百分之五十。

市、区财政设立的其他支持企业和产业发展的政策性基金、投资基金等基金，应当加强统筹协调，优先支持符合条件的中小企业。
-/

/- 仅核验本市中小企业发展基金的初创期中小企业投资比例。
   两项金额采用同一最小货币单位，总投资额为零时无法计算占比。 -/
def meetsStartupInvestmentShare (startupInvestment totalInvestment : Nat) : Prop :=
  0 < totalInvestment ∧ startupInvestment ≤ totalInvestment ∧
    totalInvestment ≤ 2 * startupInvestment

theorem startupInvestmentAtLeastHalf (startup total : Nat)
    (positive : 0 < total) (valid : startup ≤ total) :
    meetsStartupInvestmentShare startup total ↔ total ≤ 2 * startup := by
  simp [meetsStartupInvestmentShare, positive, valid]

example : meetsStartupInvestmentShare 50 100 := by
  exact ⟨by decide, by decide, by decide⟩
example : ¬ meetsStartupInvestmentShare 49 100 := by
  intro h
  exact (by decide : ¬ (100 ≤ 2 * 49)) h.2.2

/- 原文
第二十条　本市建立与中小企业融资担保需求规模相适应的政府性融资担保体系。

本市政府性国有担保机构不以营利为目的，应当坚持以中小企业特别是小型微型企业业务为重点，服务小型微型企业的业务占比不低于百分之八十。推广政府、银行、担保机构风险共担机制，提高担保机构对小型微型企业的风险容忍度。对代偿率控制在合理区间的担保、再担保机构，给予一定比例的代偿补偿；对降低担保、再担保费率，取消反担保，提高首贷担保比重的担保机构给予奖励。
-/

/- 限于本市政府性国有担保机构。使用同一统计口径的业务量，
   总业务量为零时无法计算占比。 -/
def meetsSmallMicroGuaranteeShare (smallMicroBusiness totalBusiness : Nat) : Prop :=
  0 < totalBusiness ∧ smallMicroBusiness ≤ totalBusiness ∧
    4 * totalBusiness ≤ 5 * smallMicroBusiness

theorem smallMicroGuaranteeShareAtLeastFourFifths (smallMicro total : Nat)
    (positive : 0 < total) (valid : smallMicro ≤ total) :
    meetsSmallMicroGuaranteeShare smallMicro total ↔ 4 * total ≤ 5 * smallMicro := by
  simp [meetsSmallMicroGuaranteeShare, positive, valid]

example : meetsSmallMicroGuaranteeShare 80 100 := by
  exact ⟨by decide, by decide, by decide⟩
example : ¬ meetsSmallMicroGuaranteeShare 79 100 := by
  intro h
  exact (by decide : ¬ (4 * 100 ≤ 5 * 79)) h.2.2

/- 原文
第二十二条　本市推进政务数据开放，加强金融数据专区建设，支持首贷服务中心、续贷受理中心和确权融资中心建设运行。

市金融管理部门组织银行业等金融机构在政务服务中心建设首贷服务中心、续贷受理中心和确权融资中心，开展首贷、无还本续贷、应收账款融资、信用贷款、中长期贷款、知识产权质押等业务，提供信息查验、受理、涉企政务数据支持等服务，提高中小企业首贷获得率，提高无还本续贷、信用贷款和知识产权质押业务比例。开展首贷和无还本续贷业务给予担保优惠费率，通过首贷服务中心获得首次贷款的中小企业给予财政贴息。
-/

/- 已核实贷款取得途径和是否为首次贷款。仅判断本款关于财政贴息的条件。 -/
def firstLoanInterestSubsidy (sme throughFirstLoanCenter obtainedFirstLoan : Bool) : Bool :=
  sme && throughFirstLoanCenter && obtainedFirstLoan

theorem firstLoanInterestSubsidyConditions (sme center first : Bool) :
    firstLoanInterestSubsidy sme center first = true ↔
      sme = true ∧ center = true ∧ first = true := by
  simp [firstLoanInterestSubsidy, and_assoc]

example : firstLoanInterestSubsidy true true true = true := by decide
example : firstLoanInterestSubsidy true false true = false := by decide
example : firstLoanInterestSubsidy true true false = false := by decide

end LocalLaw.«北京市».«中小企业发展»


/- 《北京市促进中小企业发展条例》
北京市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
-/

namespace LocalLaw.«北京市».«本级».«北京市促进中小企业发展条例».Extra41

/- 原文
第四十一条　本市树立对中小企业及企业家的正向激励导向，营造鼓励创新、宽容失败的文化和社会氛围，对企业创新发展中出现的失败、失误给予更多理解、包容、帮助。
-/

/- 对中小企业创新的政策支持。对中小企业和企业家作正向激励，对创新中失误失败给予理解包容帮助 -/
def positiveIncentivesForSMEs (smallMediumEnterprise entrepreneur innovativeActivity positiveIncentive supportAfterSetback : Bool) : Bool :=
  (smallMediumEnterprise || entrepreneur) && innovativeActivity && (positiveIncentive || supportAfterSetback)

theorem positiveIncentivesForSMEsBoundary :
    positiveIncentivesForSMEs true true true true true = true ∧ positiveIncentivesForSMEs true true false true true = false := by decide

example : positiveIncentivesForSMEs true true true true true = true := by decide
example : positiveIncentivesForSMEs true true false true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市促进中小企业发展条例».Extra41
