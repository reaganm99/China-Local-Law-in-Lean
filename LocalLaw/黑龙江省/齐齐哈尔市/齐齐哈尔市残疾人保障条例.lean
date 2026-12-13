import Std

/- 《齐齐哈尔市残疾人保障条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2019-12-21，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市残疾人保障条例»

/- 原文
第二十六条　国家机关、事业单位、国有以及国有控股企业应当带头安置残疾人就业，对具备正常履职身体条件的残疾人，在同等条件下优先录用。
文化生活
-/

/- 条文所列单位的残疾人优先录用。国家机关、事业单位、国有企业和国有控股企业对具备正常履职身体条件的残疾人，在同等条件下优先录用。 -/
inductive HiringEntity where
  | stateAgency | publicInstitution | stateOwned | stateControlled | other

def hiringPreference (entity : HiringEntity)
    (disabled canPerformDuties equalConditions : Bool) : Bool :=
  match entity with
  | .other => false
  | _ => disabled && canPerformDuties && equalConditions

theorem unequalConditionsDoNotTriggerPreference (entity : HiringEntity) :
    hiringPreference entity true true false = false := by
  cases entity <;> rfl

example : hiringPreference .stateControlled true true true = true := by decide
example : hiringPreference .publicInstitution true false true = false := by decide

/- 原文
第三十一条　残疾人可以免费进入政府举办的博物馆、图书馆、纪念馆、科技馆、美术馆、展览馆、体育场（馆）、文化馆（室、中心）、科技活动中心、公园、动物园、植物园、旅游风景区等场所，盲人、重度肢体残疾人，给予其一名陪护人员门票半价优惠。
残疾人乘坐政府举办的旅游风景区交通工具享受半价优惠。
鼓励非政府举办的旅游风景区和公共活动场所为残疾人减免相关费用。
社会保障
-/

/- 政府举办的所列场所的陪护门票优惠。陪护门票半价优惠适用于盲人或者重度肢体残疾人的一名陪护人员。 -/
def companionHalfPrice (governmentListedVenue blind severePhysicalDisability : Bool)
    (companionNumber : Nat) : Bool :=
  governmentListedVenue && (blind || severePhysicalDisability) && decide (companionNumber = 1)

theorem secondCompanionOutsideHalfPriceAllowance (blind severePhysicalDisability : Bool) :
    companionHalfPrice true blind severePhysicalDisability 2 = false := by
  cases blind <;> cases severePhysicalDisability <;> rfl

example : companionHalfPrice true false true 1 = true := by decide
example : companionHalfPrice false true false 1 = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市残疾人保障条例»
