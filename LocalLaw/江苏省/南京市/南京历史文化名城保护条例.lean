import Std

/- 《南京历史文化名城保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
-/

namespace LocalLaw.«江苏省».«南京市».«南京历史文化名城保护条例»

/- 原文
第二十三条　依法批准的保护规划，不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。
-/

/- 依法批准的保护规划确需修改。原审批机关须同意组织编制机关的专题报告，方可编制修改方案。修改后的规划须按原程序报批。 -/
def amendmentComplies (reportSubmitted originalAuthorityAgrees usesOriginalProcedure : Bool) : Bool :=
  reportSubmitted && originalAuthorityAgrees && usesOriginalProcedure

theorem differentProcedurePreventsCompliance (reportSubmitted originalAuthorityAgrees : Bool) :
    amendmentComplies reportSubmitted originalAuthorityAgrees false = false := by
  cases reportSubmitted <;> cases originalAuthorityAgrees <;> decide

example : amendmentComplies true true true = true := by decide
example : amendmentComplies true false true = false := by decide

/- 原文
第四十五条　活化利用历史建筑，在保持原有外观风貌、典型构件的基础上，符合相关保护规划、历史文化名城传承利用正负面清单以及结构、防火安全保障方案等要求，不改变不动产登记用途的，可以进行内部装修或者变更使用功能。
-/

/- 历史建筑活化利用中的内部装修或使用功能变更。保持外观风貌和典型构件，符合保护规划、正负面清单及结构和防火安全保障方案等要求，并保持登记用途。 -/
def adaptiveReuseEligible (preservesAppearance preservesComponents meetsPlan meetsList
    meetsSafetyAndOtherRequirements preservesRegisteredUse : Bool) : Bool :=
  preservesAppearance && preservesComponents && meetsPlan && meetsList &&
    meetsSafetyAndOtherRequirements && preservesRegisteredUse

theorem registrationUseChangePreventsEligibility :
    adaptiveReuseEligible true true true true true false = false := by decide

example : adaptiveReuseEligible true true true true true true = true := by decide
example : adaptiveReuseEligible true false true true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京历史文化名城保护条例»


/- 《南京历史文化名城保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2026-04-10，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
-/

namespace LocalLaw.«江苏省».«南京市».«南京历史文化名城保护条例».Extra12

/- 原文
第十二条　南京历史文化名城的范围涵盖本市行政区域，整体保护体现南京特色的长江、秦淮河、玄武湖、宁镇山脉等名城山水环境，六朝、南唐、明代、民国等历代都城格局，“襟江带湖”、“龙盘虎踞”的历史城区城址环境，中华路、御道街、中山北路—中山路—中山东路等历史轴线。
-/

/- 全文。南京范围涵盖本市行政区域，对代表性山水、都城格局、历史城址和轴线作整体保护。 -/
def historicCityProtection12 (inCity landscape historicCapitalLayout citySite historicAxis : Bool) : Bool := inCity && (landscape || historicCapitalLayout || citySite || historicAxis)
theorem historicCityProtection12Positive : historicCityProtection12 true false false false true = true := rfl
example : historicCityProtection12 true false false false true = true := rfl
example : historicCityProtection12 false false false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京历史文化名城保护条例».Extra12
