import Std

/- 《阜阳市消防安全管理规定》
阜阳市人民代表大会常务委员会 · 索引公布日 2025-07-18，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市消防安全管理规定»

/- 原文
第十二条　设置在地上一、二层且使用面积小于一百平方米的小型经营场所，应当落实消防安全措施，配备灭火器，设置电气线路保护装置，根据需要配备绳索、软梯等逃生器材和独立式火灾报警、简易喷水灭火等消防设施。
-/

/- 小型经营场所首句的适用条件。以属于小型经营场所为前提，核对地上一层或二层以及使用面积严格小于一百平方米两项要求。面积按平方米以分子和正分母表示，仅判断首句的适用门槛。 -/
def smallPremisesCovered (smallBusiness : Bool) (aboveGroundLevel : Nat) (areaNumerator areaDenominator : Nat) : Bool :=
  smallBusiness && (aboveGroundLevel == 1 || aboveGroundLevel == 2) &&
    decide (0 < areaDenominator ∧ areaNumerator < 100 * areaDenominator)

theorem smallPremisesLimit (s : Bool) (n : Nat) :
    smallPremisesCovered s n 100 1 = false := by
  simp [smallPremisesCovered]

example : smallPremisesCovered true 2 199 2 = true := by decide
example : smallPremisesCovered true 1 100 1 = false := by decide
example : smallPremisesCovered true 3 40 1 = false := by decide

/- 原文
第二十一条　本规定所称电动车，是指以电池为能量来源或者辅助能量来源，将电能转化为机械能的车辆，包括电动自行车、电动摩托车以及低速电动三轮、四轮车，电动汽车除外。
-/

/- 本规定所称电动车的分类。以电池为能量来源或辅助能量来源、将电能转为机械能的车辆纳入定义，排除电动汽车。 -/
def electricVehicle (batteryEnergy batteryAuxiliary convertsElectricity electricCar : Bool) : Bool :=
  (batteryEnergy || batteryAuxiliary) && convertsElectricity && !electricCar

theorem electricCarExcluded (batteryEnergy batteryAuxiliary convertsElectricity : Bool) :
    electricVehicle batteryEnergy batteryAuxiliary convertsElectricity true = false := by
  cases batteryEnergy <;> cases batteryAuxiliary <;> cases convertsElectricity <;> decide

example : electricVehicle false true true false = true := by decide
example : electricVehicle true false true true = false := by decide
example : electricVehicle true false false false = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市消防安全管理规定»
