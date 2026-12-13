import Std

/- 《东莞市养犬管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2022-08-29，施行日 2022-08-29
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市养犬管理条例»

/- 原文
第二十七条　除残疾人携带导盲犬、扶助犬等工作犬外，村民委员会、居民委员会可以根据村规民约或者居民公约划定禁止携带犬只进入的公共区域和时间段；业主大会、业主委员会可以在物业管理区域内划定禁止携带犬只进入的公共区域和时间段；其他单位和个人可以在其管理的场所内划定禁止携带犬只进入的区域和时间段。
-/

/- 村民委员会和居民委员会划定犬只禁入范围。依据村规民约或居民公约对公共区域及时间段划定禁入，残疾人携带工作犬适用例外 -/
def committeeBanApplies (underLocalConvention publicArea withinPeriod disabledWithWorkingDog : Bool) : Bool :=
  underLocalConvention && publicArea && withinPeriod && !disabledWithWorkingDog

theorem workingDogException (basis area period : Bool) :
    committeeBanApplies basis area period true = false := by
  simp [committeeBanApplies]

example : committeeBanApplies true true true false = true := by decide
example : committeeBanApplies true false true false = false := by decide

/- 原文
第二十八条　禁止携带犬只进入区域的管理机构应当在入口等位置设置明显的禁入标识；临时禁止携带犬只进入区域的禁入标识，由公安机关负责设置。禁入区域的禁入期限届满后，应当及时解禁，撤除犬只禁入标识。
禁入标识由公安机关确定统一样式。
-/

/- 犬只禁入标识的设置和撤除。临时禁入由公安机关设置标识，期限届满后及时解除并撤标 -/
def signDuties (temporary expired : Bool) : Bool × Bool × Bool :=
  (temporary, expired, expired)

theorem expiryRequiresLiftingAndRemoval (temporary : Bool) :
    (signDuties temporary true).2 = (true, true) := rfl

example : signDuties true false = (true, false, false) := by decide
example : signDuties false true = (false, true, true) := by decide

end LocalLaw.«广东省».«东莞市».«东莞市养犬管理条例»
