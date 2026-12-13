import Std

/- 《南宁—东盟经济开发区条例》
南宁市人民代表大会常务委员会 · 索引公布日 2010-10-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁—东盟经济开发区条例»

/- 原文
第三条　开发区是以建设环境友好型、资源节约型生态工业园区为目标，发展高新技术、现代制造等产业的现代多功能综合性产业区。
-/

/- 开发区建设目标和产业方向。建设环境友好型、资源节约型生态工业园区，发展高新技术及现代制造等产业。 -/
def matchesZoneObjectives (ecoIndustrialPark environmentFriendly resourceSaving
    highTech modernManufacturing : Bool) : Bool :=
  ecoIndustrialPark && environmentFriendly && resourceSaving && highTech && modernManufacturing

theorem listed_zone_objectives_suffice : matchesZoneObjectives true true true true true = true := rfl

example : matchesZoneObjectives true true true true true = true := by decide
example : matchesZoneObjectives true true false true true = false := by decide

/- 原文
第五条　国外、境外企事业单位及其他经济组织和个人（以下简称投资者）在开发区的投资、收益和其他合法权益，受中华人民共和国法律、法规保护。
-/

/- 开发区内投资者的投资、收益和其他合法权益。国外、境外企事业单位、其他经济组织和个人在开发区的列明权益受中华人民共和国法律、法规保护。 -/
inductive InvestorInterest where
  | investment | returns | otherLawfulInterest | other

def protectionUnderArticle (foreignOrOverseas eligibleInvestor inZone : Bool)
    (interest : InvestorInterest) : Bool :=
  foreignOrOverseas && eligibleInvestor && inZone && (match interest with
    | .other => false
    | _ => true)

theorem qualifying_investor_returns_protected : protectionUnderArticle true true true .returns = true := rfl

example : protectionUnderArticle true true true .otherLawfulInterest = true := by decide
example : protectionUnderArticle true true false .returns = false := by decide

/- 原文
第二十六条　在开发区兴办的工业企业（含高新技术企业）项目，除国家和自治区明确不得减免的收费以及政府专项基金以外，其他行政事业性收费予以免缴。
-/

/- 开发区内兴办工业企业项目的行政事业性收费。工业企业项目含高新技术企业项目，国家和自治区明确不得减免的收费及政府专项基金除外。 -/
def projectFeeExempt (inZone industrialProject highTechProject administrativeFee
    expresslyNonreducible specialFund : Bool) : Bool :=
  inZone && (industrialProject || highTechProject) && administrativeFee &&
    !(expresslyNonreducible || specialFund)

theorem special_fund_excluded (inZone industrialProject highTechProject administrativeFee expresslyNonreducible : Bool) :
    projectFeeExempt inZone industrialProject highTechProject administrativeFee expresslyNonreducible true = false := by
  simp [projectFeeExempt]

example : projectFeeExempt true false true true false false = true := by decide
example : projectFeeExempt true true false true false true = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁—东盟经济开发区条例»
