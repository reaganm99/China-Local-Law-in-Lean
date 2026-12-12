import Std

/- 《广西壮族自治区专利条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-07-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区专利条例»

/- 原文
第二十七条　具有下列情形之一且涉及专利技术的，申请人或者申报人应当向县级以上人民政府有关部门提交专利文献检索和评价报告，否则不予立项或者授奖：
（一）申请政府资助重大科学技术研究开发、技术引进或者技术改造项目；
（二）申报政府资助科学技术成果转化项目；
（三）申报政府设立的科学技术奖。
-/

/- 涉及专利技术的政府资助或科技奖申报。三类事项涉及专利技术时，缺少专利文献检索和评价报告阻却立项或授奖。 -/
inductive PatentTechnologyFiling where
  | majorFundedProject | fundedResultsConversion | governmentScienceAward | other
  deriving DecidableEq

def filingBlockedWithoutPatentReport (kind : PatentTechnologyFiling)
    (involvesPatent hasReport : Bool) : Bool :=
  involvesPatent && !hasReport && (kind != .other)

theorem awardBlockedWithoutReport :
    filingBlockedWithoutPatentReport .governmentScienceAward true false = true := by decide

example : filingBlockedWithoutPatentReport .fundedResultsConversion true false = true := by decide
example : filingBlockedWithoutPatentReport .majorFundedProject true true = false := by decide
example : filingBlockedWithoutPatentReport .governmentScienceAward false false = false := by decide

/- 原文
第二十八条　单位或者个人组织标注专利标记的商品进入商场、超市等市场流通领域销售，应当向相关单位提供专利登记簿副本，被许可实施人还应当提供专利实施许可合同，未提供的，相关单位不得为其提供相关服务。
-/

/- 标注专利标记的商品进入市场销售。未提供专利登记簿副本，或者被许可实施人未提供许可合同，相关单位不得提供相关服务。 -/
def patentMarketServiceBar (markedSale isLicensee hasRegisterCopy hasLicenseContract : Bool) : Bool :=
  markedSale && (!hasRegisterCopy || (isLicensee && !hasLicenseContract))

theorem marketServiceBarAppliesToLicenseeWithoutContract :
    patentMarketServiceBar true true true false = true := by decide

example : patentMarketServiceBar true false false true = true := by decide
example : patentMarketServiceBar true false true false = false := by decide
example : patentMarketServiceBar true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区专利条例»
