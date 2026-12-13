import Std

/- 《曲靖市万峰湖保护条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市万峰湖保护条例»

/- 原文
第二条　在本市行政辖区万峰湖保护范围内开展环境保护、资源利用、生产生活等活动，适用本条例。
从事前款规定活动，涉及自然保护区、风景名胜区、饮用水水源保护区等，有关法律、法规已有规定的，从其规定。
-/

/- 地域适用与特别规定。在本市万峰湖保护范围内开展有关活动时适用本条例；涉及特殊保护区域且已有法律法规规定的，从其规定 -/
def lakeOrdinaryRule (inCity inZone coveredActivity specialArea specialRule : Bool) : Bool :=
  inCity && inZone && coveredActivity && !(specialArea && specialRule)

theorem lakeOrdinaryRuleRule (specialRule : Bool) : lakeOrdinaryRule true true true true specialRule = !specialRule := by
  simp [lakeOrdinaryRule, *]

example : lakeOrdinaryRule true true true true false = true := by decide
example : lakeOrdinaryRule true true true true true = false := by decide

/- 原文
第三条　万峰湖保护范围包括保护区和控制区。
保护区是指万峰湖正常蓄水位（珠江基面高程780米）以下的区域，包括湖泊水体和消落区。
控制区是指保护区以外至分水岭之间由市人民政府根据自然环境、污染物排放、环境风险等因素划定的区域，具体区域由市人民政府划定，并向社会公布。
-/

/- 分区划定和公开。保护区以珠江基面高程780米的正常蓄水位为界，含湖泊水体和消落区，高程相等时的边界归属另核；控制区由市政府在保护区外至分水岭之间依法划定并公布 -/
def normalWaterLevelInMeters : Nat := 780

/- 高程相等时，另行核实边界归属。明确列举的水体和消落区单独判断。 -/
def inProtectionZone (elevationInMeters : Nat) (isDrawdownArea isLakeWater boundaryIncluded : Bool) : Bool :=
  decide (elevationInMeters < normalWaterLevelInMeters) || isDrawdownArea || isLakeWater ||
    (decide (elevationInMeters = normalWaterLevelInMeters) && boundaryIncluded)

def inControlZone (inProtection withinWatershed designatedByCity : Bool) : Bool :=
  !inProtection && withinWatershed && designatedByCity

theorem protectionZoneStrictlyBelow (elevationInMeters : Nat)
    (below : elevationInMeters < normalWaterLevelInMeters) (designated boundaryIncluded : Bool) :
    inProtectionZone elevationInMeters false false boundaryIncluded = true ∧
    inControlZone (inProtectionZone elevationInMeters false false boundaryIncluded) true designated = false := by
  simp [inProtectionZone, inControlZone, below]

example : inProtectionZone 779 false false false = true := by decide
example : inProtectionZone 780 false false true = true := by decide
example : inProtectionZone 780 false false false = false := by decide
example : inControlZone false true true = true := by decide
example : inControlZone false true false = false := by decide

/- 原文
第五条　市人民政府应当协同黔西南州人民政府、百色市人民政府共同组织有关部门和万峰湖保护范围内县级人民政府，按照万峰湖生态保护与发展要求编制水资源及其生态、大气、土壤、生物多样性、森林资源、碳排放、资源环境承载能力等生态环境指标体系，持续保持生态环境状况指数、总体水质、森林覆盖率稳定向好。
市人民政府应当协同黔西南州人民政府、百色市人民政府定期对生态环境各项指标执行情况进行评估，除法律、法规另有规定之外，评估结果应当向社会公布。
-/

/- 跨地区协同评估和公布。市政府与黔西南州和百色市共同编制生态环境指标体系并定期评估；结果原则上向社会公布 -/
def lakeAssessment (jointIndicators jointPeriodic legalException published : Bool) : Bool :=
  jointIndicators && jointPeriodic && (legalException || published)

theorem lakeAssessmentRule (published : Bool) : lakeAssessment true true false published = published := by
  simp [lakeAssessment, *]

example : lakeAssessment true true false true = true := by decide
example : lakeAssessment true true false false = false := by decide

/- 原文
第十四条　万峰湖保护范围内按照珠江流域渔业管理相关规定实行禁渔区、禁渔期制度。
万峰湖保护范围内县级人民政府应当核定本行政区域万峰湖生态养殖承载量，依据承载能力制定生态水产养殖规划。
县级人民政府农业农村主管部门应当指导水产养殖企业和个人科学确定养殖规模、品种、密度和方式，推广生态健康养殖和标准化养殖技术，防止水产养殖对水环境造成污染。
-/

/- 禁渔制度与规划职责。依珠江流域管理规则实行禁渔区、禁渔期；保护范围内县级政府核定本辖区生态养殖承载量并据此制定规划 -/
def lakeFisheryAdministration (closedAreas closedSeasons capacityDetermined planBasedOnCapacity : Bool) : Bool :=
  closedAreas && closedSeasons && capacityDetermined && planBasedOnCapacity

theorem lakeFisheryAdministrationRule (planBasedOnCapacity : Bool) : lakeFisheryAdministration true true true planBasedOnCapacity = planBasedOnCapacity := by
  simp [lakeFisheryAdministration, *]

example : lakeFisheryAdministration true true true true = true := by decide
example : lakeFisheryAdministration true true true false = false := by decide

/- 原文
第二十二条　国家机关及其工作人员在万峰湖保护与管理工作中有玩忽职守、滥用职权、徇私舞弊行为的，依法给予处分，构成犯罪的依法追究刑事责任。
-/

/- 机关工作人员违法履职的责任。万峰湖保护管理中，机关及工作人员玩忽职守、滥用职权或徇私舞弊的依法处分；构成犯罪的依法追究刑事责任 -/
def lakeDiscipline (negligence abuse favoritism crime discipline criminalAccountability : Bool) : Bool :=
  (!(negligence || abuse || favoritism) || discipline) && (!crime || criminalAccountability)

theorem lakeDisciplineRule (discipline criminalAccountability : Bool) : lakeDiscipline false true false true discipline criminalAccountability = (discipline && criminalAccountability) := by
  simp [lakeDiscipline, *]

example : lakeDiscipline false true false true true true = true := by decide
example : lakeDiscipline false true false true true false = false := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市万峰湖保护条例»
