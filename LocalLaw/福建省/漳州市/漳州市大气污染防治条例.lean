import Std

/- 《漳州市大气污染防治条例》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
-/

namespace LocalLaw.«福建省».«漳州市».«漳州市大气污染防治条例»

/- 原文
第三十九条　本条例关于县（区）人民政府职责的规定，依法适用于漳州招商局经济技术开发区管理委员会、漳州市常山华侨经济开发区管理委员会、福建漳州古雷港经济开发区管理委员会、漳州台商投资区管理委员会、漳州高新技术产业开发区管理委员会。
-/

/- 本条例关于县（区）人民政府职责的规定。五个列名管理委员会依法适用本条例关于县（区）人民政府职责的规定 -/
inductive ManagementCommittee where
  | chinaMerchantsEconomicTechnologicalDevelopmentZone
  | changshanOverseasChineseEconomicDevelopmentZone
  | guleiPortEconomicDevelopmentZone
  | taiwaneseInvestmentZone
  | highTechIndustrialDevelopmentZone
  | other

def countyDutyProvisionApplies (committee : ManagementCommittee)
    (isCountyOrDistrictGovernmentDuty lawfulApplicability : Bool) : Bool :=
  match committee with
  | .other => false
  | .chinaMerchantsEconomicTechnologicalDevelopmentZone
  | .changshanOverseasChineseEconomicDevelopmentZone
  | .guleiPortEconomicDevelopmentZone
  | .taiwaneseInvestmentZone
  | .highTechIndustrialDevelopmentZone =>
    isCountyOrDistrictGovernmentDuty && lawfulApplicability

theorem listedCommitteesReceiveCountyDuties (committee : ManagementCommittee)
    (listed : committee ≠ .other) :
    countyDutyProvisionApplies committee true true = true := by
  cases committee
  all_goals first | rfl | exact False.elim (listed rfl)

example : countyDutyProvisionApplies .taiwaneseInvestmentZone true true = true := by decide
example : countyDutyProvisionApplies .other true true = false := by decide
example : countyDutyProvisionApplies .highTechIndustrialDevelopmentZone false true = false := by decide
example : countyDutyProvisionApplies .guleiPortEconomicDevelopmentZone true false = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州市大气污染防治条例»
