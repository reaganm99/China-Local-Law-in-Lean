import Std

/- 《宁夏回族自治区防沙治沙条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区防沙治沙条例»

/- 原文
第十条　县级以上人民政府应当依据上一级人民政府的防沙治沙规划，结合沙化土地状况及其所发挥的生态、经济和社会功能，组织编制本行政区域防沙治沙规划，报上一级人民政府批准后实施。
防沙治沙规划应当与土地利用规划、水资源规划、环境保护规划相衔接。
-/

/- 县级以上政府防沙治沙规划的实施与衔接。上一级人民政府批准后实施，规划与土地利用、水资源、环境保护规划相衔接。 -/
def planReady (approved landUse waterResources environmentalProtection : Bool) : Bool :=
  approved && landUse && waterResources && environmentalProtection

theorem planNeedsApproval (landUse waterResources environmentalProtection : Bool) :
    planReady false landUse waterResources environmentalProtection = false := by
  simp [planReady]

example : planReady true true true true = true := by decide
example : planReady true true false true = false := by decide

/- 原文
第二十三条　在沙化土地范围内从事开发建设活动的，应当依法进行环境影响评价和水资源论证，并将防沙治沙工程设施建设和生态保护措施的实施纳入开发建设项目。对可能造成水土流失、土地沙化、破坏生态环境的开发建设项目，不得批准立项。
-/

/- 沙化土地范围内开发建设项目立项的禁止情形。项目可能造成水土流失、土地沙化或生态环境破坏时不得批准立项。 -/
def approvalBar (soilErosion desertification ecologicalDamage : Bool) : Bool :=
  soilErosion || desertification || ecologicalDamage

theorem anyListedRiskTriggersBar (soilErosion desertification ecologicalDamage : Bool)
    (risk : soilErosion = true ∨ desertification = true ∨ ecologicalDamage = true) :
    approvalBar soilErosion desertification ecologicalDamage = true := by
  rcases risk with h | h | h <;> simp [approvalBar, h]

example : approvalBar false true false = true := by decide
example : approvalBar false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区防沙治沙条例»
