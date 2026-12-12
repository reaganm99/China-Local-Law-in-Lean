import Std

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法»

/- 原文
第二十一条　台湾同胞投资者成片开发国有荒山、滩涂用作种植、养殖生产的，经营时间可以长至50年。其产品成熟获益期前，除取得土地使用权所支付的有关费用外，经审批机关批准，可以减免自治区规定征收的其他费用。
-/

/- 台湾同胞投资者成片开发国有荒山、滩涂用于种植养殖。上述开发项目经营时间可长至五十年；成熟获益前，经审批可减免自治区规定征收的其他费用，土地使用权取得费用除外。 -/
def developmentTermWithinLimit (qualifyingProject : Bool) (years : Nat) : Bool :=
  qualifyingProject && decide (years ≤ 50)

def mayReduceDevelopmentFee (qualifyingProject beforeMature approved regionalFee landAcquisitionFee : Bool) :
    Bool :=
  qualifyingProject && beforeMature && approved && regionalFee && !landAcquisitionFee

theorem landUseAcquisitionExcluded (q m a r : Bool) :
    mayReduceDevelopmentFee q m a r true = false := by
  simp [mayReduceDevelopmentFee]

example : developmentTermWithinLimit true 50 = true := by decide
example : developmentTermWithinLimit true 51 = false := by decide
example : mayReduceDevelopmentFee true true true true false = true := by decide
example : mayReduceDevelopmentFee true true true true true = false := by decide

/- 原文
第二十三条　台湾同胞以资金或者生产设备赠予大陆亲友在本自治区举办的企业，其赠予金额或者实际价值占企业注册资金百分之二十五以上的，按投资企业规模经自治区人民政府、设区的市人民政府台湾事务办公室确认，可以享受自治区人民政府制定的有关优惠政策。
-/

/- 台湾同胞赠予在自治区举办企业的大陆亲友资金或生产设备。赠予金额或实际价值占注册资金至少百分之二十五且经按规模对应的政府台办确认，可以享受自治区有关优惠。 -/
def qualifiesForDonationPreference (eligibleGift confirmed : Bool) (gift capital : Nat) : Bool :=
  eligibleGift && confirmed && decide (0 < capital) && decide (capital ≤ 4 * gift)

theorem quarterDonationMeetsThreshold (gift capital : Nat)
    (positive : 0 < capital) (quarter : capital = 4 * gift) :
    qualifiesForDonationPreference true true gift capital = true := by
  have threshold : capital ≤ 4 * gift := Nat.le_of_eq quarter
  simp [qualifiesForDonationPreference, positive, threshold]

example : qualifiesForDonationPreference true true 25 100 = true := by decide
example : qualifiesForDonationPreference true true 24 100 = false := by decide
example : qualifiesForDonationPreference true false 25 100 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法»
