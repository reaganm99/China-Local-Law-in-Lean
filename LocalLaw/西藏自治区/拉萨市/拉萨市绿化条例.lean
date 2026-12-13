import Std

/- 《拉萨市绿化条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2023-08-01，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市绿化条例»

/- 原文
第三十四条　禁止下列损坏城市绿化及其设施的行为：
擅自改变绿地用途；
擅自在绿地内搭建建筑物、构筑物；
（三）在绿地内堆放杂物、焚烧物品、排放污水或者倾倒有毒有害物质；
（四）践踏绿地，损伤城市树木花草；
（五）损坏绿化设施；
（六）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重；
（七）其他损坏城市绿化及其设施的行为。
-/

/- 损坏城市绿化及其设施的禁止行为。分别判断擅自变更用途、擅自搭建、绿地内特定行为、损伤绿地和植物、损坏设施、利用树木承载设施以及其他损坏行为。 -/
def greenSpaceDamageProhibited
    (unauthorizedConversion unauthorizedConstruction prohibitedDepositOrDischarge
      tramplingOrPlantDamage facilityDamage treeBurden otherDamage : Bool) : Bool :=
  unauthorizedConversion || unauthorizedConstruction || prohibitedDepositOrDischarge ||
    tramplingOrPlantDamage || facilityDamage || treeBurden || otherDamage

theorem unauthorizedGreenSpaceConversionProhibited (construction deposits plants facilities trees other : Bool) :
    greenSpaceDamageProhibited true construction deposits plants facilities trees other = true := rfl

example : greenSpaceDamageProhibited false false false true false false false = true := by decide
example : greenSpaceDamageProhibited false false false false false false false = false := by decide

/- 原文
第三十七条　城市绿化主管部门、林业和草原主管部门应当加强对绿化植物的有害生物防治。引进种苗应当进行检疫，不符合检疫标准的种苗不得引进。珍稀濒临灭绝的苗木及其种质资源的交换、引进，应当按照国家有关规定办理。
-/

/- 珍稀濒临灭绝苗木及其种质资源交换和引进的行政转引。本条将该类法定对象的交换或引进转引至国家有关规定。 -/
def applyNationalRulesToProtectedSeedlingTransaction
    (coveredCategory isExchange isIntroduction : Bool) : Bool :=
  coveredCategory && (isExchange || isIntroduction)

theorem coveredSeedlingExchangeUsesNationalRules (isIntroduction : Bool) :
    applyNationalRulesToProtectedSeedlingTransaction true true isIntroduction = true := rfl

example : applyNationalRulesToProtectedSeedlingTransaction true false true = true := by decide
example : applyNationalRulesToProtectedSeedlingTransaction false true true = false := by decide

/- 原文
第四十六条　违反本条例规定应当给予处罚的其他行为，按照有关法律、法规的规定执行。
-/

/- 其他违反条例且应当处罚的行为。仅在属于其他违反本条例且应处罚的行为时转引有关法律、法规。 -/
def useRelatedPenaltyLaw (otherViolation punishable : Bool) : Bool :=
  otherViolation && punishable

theorem residualPenaltyRequiresPunishableConduct (otherViolation : Bool) :
    useRelatedPenaltyLaw otherViolation false = false := by
  cases otherViolation <;> rfl

example : useRelatedPenaltyLaw true true = true := by decide
example : useRelatedPenaltyLaw false true = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市绿化条例»
