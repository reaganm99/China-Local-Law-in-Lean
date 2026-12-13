import Std

/- 《濮阳市马颊河保护条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市马颊河保护条例»

/- 原文
第三十一条　马颊河沿岸的机关、团体、企业事业单位、村（居）民委员会及个人都有保护马颊河环境整洁的义务。
马颊河保护重点区域内禁止倾倒、抛撒、堆放、填埋生活垃圾、餐厨垃圾、建筑垃圾、工业固体废物、医疗固体废物、放射性物质等废弃物。
-/

/- 重点保护区域内废弃物处置限制。仅建模第二款，以区域、废弃物和四类处置方式为事实条件。 -/
def wasteDisposalProhibited (keyArea waste dumped scattered piled buried : Bool) : Bool :=
  keyArea && waste && (dumped || scattered || piled || buried)

theorem burialInKeyAreaTriggersBan (dumped scattered piled : Bool) :
    wasteDisposalProhibited true true dumped scattered piled true = true := by
  cases dumped <;> cases scattered <;> cases piled <;> rfl

example : wasteDisposalProhibited true true false true false false = true := rfl
example : wasteDisposalProhibited false true true false false false = false := rfl

/- 原文
第三十三条　禁止损毁或者擅自拆除、移动马颊河保护重点区域内的水利工程设施、市政设施等。
-/

/- 重点保护区域内设施保护。区分损毁以及未经授权拆除、移动两类禁止行为。 -/
def facilityInterferenceProhibited (keyArea coveredFacility damaged removed moved authorized : Bool) : Bool :=
  keyArea && coveredFacility && (damaged || ((removed || moved) && !authorized))

theorem authorizationDoesNotExcuseDamage (removed moved : Bool) :
    facilityInterferenceProhibited true true true removed moved true = true := by
  rfl

example : facilityInterferenceProhibited true true false false true false = true := rfl
example : facilityInterferenceProhibited true true false true false true = false := rfl

end LocalLaw.«河南省».«濮阳市».«濮阳市马颊河保护条例»
