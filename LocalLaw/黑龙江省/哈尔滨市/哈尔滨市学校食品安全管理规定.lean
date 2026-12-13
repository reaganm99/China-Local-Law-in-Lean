import Std

/- 《哈尔滨市学校食品安全管理规定》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2019-07-01，施行日 2019-08-25
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市学校食品安全管理规定»

/- 原文
第十七条　学校食堂、配餐单位使用的接触直接入口食品的餐用具，应当符合食品安全国家标准或者有关规定，使用前应当洗净、消毒，并存放在专用密闭保洁设施内备用。
-/

/- 接触直接入口食品的餐用具。学校食堂和配餐单位的相关餐用具须符合国家食品安全标准或有关规定，并落实使用前洗净、消毒及专用密闭存放要求 -/
def meetsUtensilRequirements (meetsNationalStandards meetsRelevantRules
    cleaned disinfected storedInDedicatedClosedFacility : Bool) : Bool :=
  (meetsNationalStandards || meetsRelevantRules) &&
    cleaned && disinfected && storedInDedicatedClosedFacility

theorem compliantUtensilRequiresProtectedStorage
    (national relevant cleaned disinfected stored : Bool)
    (compliant : meetsUtensilRequirements national relevant cleaned disinfected stored = true) :
    stored = true := by
  cases stored
  · simp [meetsUtensilRequirements] at compliant
  · rfl

example : meetsUtensilRequirements false true true true true = true := by decide
example : meetsUtensilRequirements true false true true false = false := by decide
example : meetsUtensilRequirements true false true false true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市学校食品安全管理规定»
