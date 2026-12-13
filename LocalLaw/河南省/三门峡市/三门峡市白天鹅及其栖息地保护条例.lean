import Std

/- 《三门峡市白天鹅及其栖息地保护条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市白天鹅及其栖息地保护条例»

/- 原文
第十五条　禁止任何单位和个人损毁、涂改、擅自移动保护区、重点保护区的相关界标、保护标识、标牌或者其他设施。
-/

/- 保护区域设施。禁止损毁、涂改或擅自移动保护区、重点保护区的界标、保护标识、标牌及其他相关设施。 -/
def article15FacilityActionProhibited
    (coveredFacility damaged defaced moved authorized : Bool) : Bool :=
  coveredFacility && (damaged || defaced || (moved && !authorized))

theorem authorizedMovementDoesNotExcuseDamage :
    article15FacilityActionProhibited true true false true true = true := by decide

example : article15FacilityActionProhibited true false false true false = true := by decide
example : article15FacilityActionProhibited true false false true true = false := by decide

/- 原文
第三十六条　违反本条例相关规定，被责令限期恢复而不恢复的，经催告后仍不恢复，已经或者将对白天鹅栖息地自然资源造成破坏的，县级以上林业行政主管部门可以代履行，代履行的费用由当事人承担。
-/

/- 恢复命令的代履行。相关恢复命令逾期未履行，经催告仍未恢复，且已经或将造成法定资源损害时，县级以上林业主管部门可代履行。 -/
def article36SubstitutePerformanceAllowed
    (competentAuthority relevantOrder deadlineMissed demandUnfulfilled actualDamage futureDamage : Bool) : Bool :=
  competentAuthority && relevantOrder && deadlineMissed && demandUnfulfilled &&
    (actualDamage || futureDamage)

theorem substitutePerformanceRequiresDemand (futureDamage : Bool) :
    article36SubstitutePerformanceAllowed true true true false true futureDamage = false := by
  cases futureDamage <;> decide

example : article36SubstitutePerformanceAllowed true true true true false true = true := by decide
example : article36SubstitutePerformanceAllowed true true true true false false = false := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市白天鹅及其栖息地保护条例»


/- 《三门峡市白天鹅及其栖息地保护条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市白天鹅及其栖息地保护条例».Extra8

/- 原文
第八条　县级以上人民政府发展改革、公安、财政、水利、河务、农业畜牧、国土资源、住房和城乡建设、环境保护、交通运输、卫生、旅游等部门，在各自的职责范围内做好白天鹅及其栖息地保护工作。
-/

/- 县级以上人民政府部门在各自职责范围内的保护工作。县级以上人民政府有关部门应在各自职责范围内做好白天鹅及其栖息地保护工作。是否属于条文所指部门由输入认定。 -/
def departmentProtectionDuty (countyOrAbove coveredDepartment withinRemit : Bool) : Bool :=
  countyOrAbove && coveredDepartment && withinRemit

theorem article8_departmentProtectionDuty (level : Bool) :
    departmentProtectionDuty level true true = level := by
  cases level <;> rfl

example : departmentProtectionDuty true true true = true := rfl
example : departmentProtectionDuty true true false = false := rfl
example : departmentProtectionDuty false true true = false := rfl
example : departmentProtectionDuty true false true = false := rfl

/- 原文
第十二条　在白天鹅栖息地设立保护区和重点保护区。
（一）保护区。本市行政区域内适宜白天鹅栖息的湿地为保护区。
（二）重点保护区。保护区内白天鹅实际栖息活动的区域为重点保护区。
-/

/- 保护区及重点保护区的地理与栖息条件。本市行政区域内适宜白天鹅栖息的湿地为保护区，保护区内白天鹅实际栖息活动的区域为重点保护区。 -/
def swanProtectionZone (inCity wetland suitableHabitat : Bool) : Bool :=
  inCity && wetland && suitableHabitat

def keySwanProtectionZone (inCity wetland suitableHabitat actualHabitatActivity : Bool) : Bool :=
  swanProtectionZone inCity wetland suitableHabitat && actualHabitatActivity

theorem article12_keyZoneRequiresProtectionZone (inCity wetland suitable : Bool) :
    keySwanProtectionZone inCity wetland suitable true =
      swanProtectionZone inCity wetland suitable := by
  unfold keySwanProtectionZone
  cases swanProtectionZone inCity wetland suitable <;> rfl

example : keySwanProtectionZone true true true true = true := rfl
example : keySwanProtectionZone true true true false = false := rfl
example : keySwanProtectionZone false true true true = false := rfl
example : swanProtectionZone true true false = false := rfl

end LocalLaw.«河南省».«三门峡市».«三门峡市白天鹅及其栖息地保护条例».Extra8
