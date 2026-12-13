import Std

/- 《南宁经济技术开发区条例》
南宁市人民代表大会常务委员会 · 索引公布日 2006-10-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁经济技术开发区条例»

/- 原文
第二条　经济技术开发区是以提高吸收外资质量、发展现代制造业、优化出口结构为主，致力于发展高新技术产业和高附加值服务业的多功能综合性产业区。
-/

/- 开发区的产业定位。所列三项为主要方向，高新技术产业及高附加值服务业为发展方向。 -/
def matchesPositioning (foreignInvestmentQuality modernManufacturing exportStructure
    highTech highValueServices : Bool) : Bool :=
  foreignInvestmentQuality && modernManufacturing && exportStructure &&
    highTech && highValueServices

theorem positioning_when_all_directions_present : matchesPositioning true true true true true = true := rfl

example : matchesPositioning true true true true true = true := by decide
example : matchesPositioning true true true true false = false := by decide

/- 原文
第九条　经济技术开发区建立相应的财政体制，设立国库分支机构。
-/

/- 开发区财政组织。开发区建立相应财政体制并设立国库分支机构。 -/
def fulfillsFiscalSetup (fiscalSystem treasuryBranch : Bool) : Bool :=
  fiscalSystem && treasuryBranch

theorem treasury_branch_required (fiscalSystem : Bool) : fulfillsFiscalSetup fiscalSystem false = false := by cases fiscalSystem <;> rfl

example : fulfillsFiscalSetup true true = true := by decide
example : fulfillsFiscalSetup true false = false := by decide

/- 原文
第二十八条　在经济技术开发区投资兴办的工业企业和高新技术企业，除上缴国家、自治区和国家、自治区明确规定不得减免的行政事业性收费以及政府专项基金外，其他行政事业性收费予以免缴。
-/

/- 区内投资兴办工业企业和高新技术企业的行政事业性收费。免缴以属区内投资兴办工业或高新技术企业、属于行政事业性收费且不属例外为条件。 -/
def feeExempt (inZone industrial highTech administrativeFee paidToStateOrRegion
    expresslyNonreducible specialFund : Bool) : Bool :=
  inZone && (industrial || highTech) && administrativeFee &&
    !(paidToStateOrRegion || expresslyNonreducible || specialFund)

theorem expressly_nonreducible_fee_excluded (inZone industrial highTech administrativeFee paidToStateOrRegion specialFund : Bool) :
    feeExempt inZone industrial highTech administrativeFee paidToStateOrRegion true specialFund = false := by
  simp [feeExempt]

example : feeExempt true false true true false false false = true := by decide
example : feeExempt true true false true true false false = false := by decide

/- 原文
第二十九条　经济技术开发区可根据发展需要申请设立出口加工区、保税物流中心、出口监管仓库和保税仓库。
-/

/- 开发区根据发展需要申请设立的设施。列举出口加工区、保税物流中心、出口监管仓库与保税仓库。 -/
inductive DevelopmentFacility where
  | exportProcessingZone | bondedLogisticsCenter | exportSupervisedWarehouse
  | bondedWarehouse | other

def applicationWithinArticle (need : Bool) (facility : DevelopmentFacility) : Bool :=
  need && (match facility with
    | .other => false
    | _ => true)

theorem application_requires_development_need (facility : DevelopmentFacility) : applicationWithinArticle false facility = false := rfl

example : applicationWithinArticle true .bondedWarehouse = true := by decide
example : applicationWithinArticle true .other = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁经济技术开发区条例»
