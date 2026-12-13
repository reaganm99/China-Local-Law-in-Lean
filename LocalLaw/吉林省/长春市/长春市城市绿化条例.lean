import Std

/- 《长春市城市绿化条例》
长春市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
-/

namespace LocalLaw.«吉林省».«长春市».«长春市城市绿化条例»

/- 原文
第三十五条　在进行园林植物病虫害防治时，不得使用国家明令禁止使用的农药，防止环境污染，保证人畜安全，减少杀伤有益生物。
-/

/- 行政禁令。园林病虫害防治禁止使用国家明令禁止的农药。 -/
def gardenPesticideBan35 (gardenPestControl pesticideUse expresslyBannedNationally : Bool) : Bool := gardenPestControl && pesticideUse && expresslyBannedNationally
theorem gardenPesticideBan35Positive : gardenPesticideBan35 true true true = true := rfl
example : gardenPesticideBan35 true true true = true := rfl
example : gardenPesticideBan35 true true false = false := rfl

/- 原文
第四十七条　城市易地绿化补偿费按照下列标准执行：
城市易地绿化补偿费=（建设单位取得该宗土地时每平方米土地出让价格+易地绿化地点每平方米绿地建设费用）×所缺城市绿地面积+每年每平方米城市绿地管理费用×建设单位取得该宗土地的使用年限×所缺城市绿地面积。
-/

/- 全文。补偿为单位土地价加单位绿地建设费乘缺少面积，再加单位年管理费乘土地使用年限及面积。 -/
def greeningCompensation47 (unitLand unitBuild unitAnnualManagement years missingArea : Nat) : Nat :=
  (unitLand + unitBuild) * missingArea + unitAnnualManagement * years * missingArea
theorem greeningCompensationFormula47 : greeningCompensation47 100 20 2 10 3 = 420 := by decide
example : greeningCompensation47 100 20 2 10 0 = 0 := by decide
example : greeningCompensation47 100 20 2 10 3 ≠ 360 := by decide

end LocalLaw.«吉林省».«长春市».«长春市城市绿化条例»
