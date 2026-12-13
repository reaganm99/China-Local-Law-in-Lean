import Std

/- 《四平市养犬管理条例》
四平市人民代表大会常务委员会 · 索引公布日 2020-03-26，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
-/

namespace LocalLaw.«吉林省».«四平市».«四平市养犬管理条例»

/- 原文
第八条　任何单位和个人可以通过在线政务服务平台或者城市管理行政执法部门设立的举报电话举报违反本条例的行为。
-/

/- 举报渠道。举报违反本条例的行为可以使用在线政务服务平台或城市管理行政执法部门设立的举报电话 -/
def authorizedReportingChannel (ordinanceViolation onlinePlatform enforcementHotline : Bool) :
    Bool :=
  ordinanceViolation && (onlinePlatform || enforcementHotline)

theorem enforcementHotlineAvailable (onlinePlatform : Bool) :
    authorizedReportingChannel true onlinePlatform true = true := by
  cases onlinePlatform <;> rfl

example : authorizedReportingChannel true false true = true := by decide
example : authorizedReportingChannel true false false = false := by decide
example : authorizedReportingChannel false true true = false := by decide

/- 原文
第二十二条　违反本条例第十条、第十二条第一款规定，未办理养犬登记或者登记有效期届满前未办理养犬延续登记的，由城市管理行政执法部门扣留犬只，责令限期补办；逾期未补办的，没收犬只。
-/

/- 养犬登记违例的扣留与没收。未办初次登记或未在有效期届满前办延续登记的，予以扣留并责令限期补办；逾期未补办的予以没收 -/
def registrationViolation (initialRegistrationOmitted timelyRenewalOmitted : Bool) : Bool :=
  initialRegistrationOmitted || timelyRenewalOmitted

def registrationEnforcement (initialRegistrationOmitted timelyRenewalOmitted correctionOverdue
    correctionCompleted : Bool) : Bool × Bool :=
  let violation := registrationViolation initialRegistrationOmitted timelyRenewalOmitted
  (violation, violation && correctionOverdue && !correctionCompleted)

theorem deadlinePrecludesConfiscation (initialRegistrationOmitted timelyRenewalOmitted
    correctionCompleted : Bool) :
    registrationEnforcement initialRegistrationOmitted timelyRenewalOmitted false
      correctionCompleted =
      (registrationViolation initialRegistrationOmitted timelyRenewalOmitted, false) := by
  simp [registrationEnforcement]

example : registrationEnforcement true false true false = (true, true) := by decide
example : registrationEnforcement false true true true = (true, false) := by decide
example : registrationEnforcement false false true false = (false, false) := by decide

end LocalLaw.«吉林省».«四平市».«四平市养犬管理条例»
