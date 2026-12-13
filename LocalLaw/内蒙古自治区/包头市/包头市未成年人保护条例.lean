import Std

/- 《包头市未成年人保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市未成年人保护条例»

/- 原文
第二十九条　禁止组织、胁迫、诱骗、利用未成年人乞讨、卖艺表演。
禁止动员、组织未成年人参加救火、救灾、防洪、制止暴力行为、抢救溺水者、可能接触爆炸、有毒、放射性等可能危及其人身健康和生命安全的活动。
-/

/- 组织、胁迫、诱骗或利用未成年人乞讨和卖艺。将第一款列举的行为方式及其活动对象同时纳入判断。 -/
def prohibitedBeggingOrPerformance
    (minor begging performance organizes coerces deceives uses : Bool) : Bool :=
  minor && (begging || performance) && (organizes || coerces || deceives || uses)

theorem exploitationProhibited (begging performance : Bool)
    (activity : (begging || performance) = true) :
    prohibitedBeggingOrPerformance true begging performance false false false true = true := by
  simp [prohibitedBeggingOrPerformance, activity]

example : prohibitedBeggingOrPerformance true false true false true false false = true := by decide
example : prohibitedBeggingOrPerformance true true false false false false false = false := by decide

/- 原文
第四十二条　市、旗县区人民政府应当采取措施，加强对未成年人托管服务机构的监督管理，对存在治安、消防等安全隐患，工作人员、卫生等不符合条件的未成年人托管服务机构，应当及时责令整改，依法进行处理。对无证经营的未成年人托管服务机构，依法予以取缔。
未成年人托管服务机构的管理办法由市人民政府制定。
-/

/- 未成年人托管机构整改与取缔。存在安全隐患或不符合条件时责令整改，无证经营时依法取缔。 -/
def correctionRequired (childcare safetyHazard staffNoncompliance hygieneNoncompliance : Bool) : Bool :=
  childcare && (safetyHazard || staffNoncompliance || hygieneNoncompliance)

def closureRequired (childcare operating licensed : Bool) : Bool :=
  childcare && operating && !licensed

theorem licensedUnsafeCareRequiresCorrection (staffNoncompliance hygieneNoncompliance : Bool) :
    correctionRequired true true staffNoncompliance hygieneNoncompliance = true ∧
    closureRequired true true true = false := by
  simp [correctionRequired, closureRequired]

example : correctionRequired true false false true = true := by decide
example : correctionRequired true false false false = false := by decide
example : closureRequired true true false = true := by decide
example : closureRequired true false false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市未成年人保护条例»
