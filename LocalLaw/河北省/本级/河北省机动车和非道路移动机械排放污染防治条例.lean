import Std

/- 《河北省机动车和非道路移动机械排放污染防治条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
-/

namespace LocalLaw.«河北省».«本级».«河北省机动车和非道路移动机械排放污染防治条例»

/- 原文
第十九条　倡导环保驾驶，鼓励机动车使用人在不影响通行且需停车三分钟以上的情况下熄灭发动机。
-/

/- 机动车停车熄火倡导。不影响通行且需停车至少三分钟的情形属于本条熄火倡导范围。 -/
def shutdownEncouraged (parkingMinutes : Nat) (passageUnaffected : Bool) : Bool :=
  passageUnaffected && decide (3 ≤ parkingMinutes)

theorem exactlyThreeMinutesQualifiesWhenUnobstructed (passageUnaffected : Bool)
    (h : passageUnaffected = true) :
    shutdownEncouraged 3 passageUnaffected = true := by
  simp [shutdownEncouraged, h]

example : shutdownEncouraged 3 true = true := by decide
example : shutdownEncouraged 2 true = false := by decide
example : shutdownEncouraged 3 false = false := by decide

/- 原文
第三十一条　本省实施非道路移动机械使用登记管理制度。非道路移动机械应当检测合格后进行信息编码登记。生态环境主管部门建立非道路移动机械信息管理平台，会同有关部门制定本省非道路移动机械使用登记管理规定。
交通运输、住房城乡建设、水行政、城市管理等部门应当督促所有人或者使用人对使用的非道路移动机械在信息管理平台上进行信息编码登记。
-/

/- 非道路移动机械信息编码登记。登记须先通过检测，新登记还须完成信息编码登记手续。 -/
def registrationMeetsRequirements (passedBeforeRegistration recordedWithCode : Bool) : Bool :=
  passedBeforeRegistration && recordedWithCode

theorem registrationRequiresPriorPassingTest (passedBeforeRegistration recordedWithCode : Bool)
    (h : registrationMeetsRequirements passedBeforeRegistration recordedWithCode = true) :
    passedBeforeRegistration = true := by
  exact (Bool.and_eq_true_iff.mp h).1

example : registrationMeetsRequirements true true = true := by decide
example : registrationMeetsRequirements false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省机动车和非道路移动机械排放污染防治条例»
