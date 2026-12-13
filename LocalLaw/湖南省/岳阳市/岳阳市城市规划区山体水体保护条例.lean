import Std

/- 《岳阳市城市规划区山体水体保护条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2026-08-18，施行日 2026-08-18
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市城市规划区山体水体保护条例»

/- 原文
第三条　本条例所称山体水体是指符合下列条件之一的自然山脉、丘陵岗地等山体以及江河、湖泊、水库、水塘、干渠、水源涵养地、湿地等水体。
（一）构建城乡自然山水格局主要特征；
（二）承载城乡居民共同历史文化记忆；
（三）承担防洪排涝、饮用水水源、生态保护等功能；
（四）其他具有特殊生态、经济或者社会文化价值。
具体保护对象，由城市规划区山体水体保护规划确定。
-/

/- 山体水体定义和具体保护对象。属于山体或水体的一项对象还须符合四类特征之一。是否列为具体保护对象还要求保护规划确定。 -/
def qualifiesAsMountainOrWater (isMountainOrWater landscape memory function specialValue : Bool) : Bool :=
  isMountainOrWater && (landscape || memory || function || specialValue)

def isSpecificProtectedObject (qualifies designatedInPlan : Bool) : Bool :=
  qualifies && designatedInPlan

theorem protectedObjectRequiresPlan (qualifies : Bool) :
    isSpecificProtectedObject qualifies false = false := by
  cases qualifies <;> rfl

example : isSpecificProtectedObject
    (qualifiesAsMountainOrWater true false true false false) true = true := rfl
example : isSpecificProtectedObject
    (qualifiesAsMountainOrWater true false false false false) true = false := rfl

/- 原文
第二十七条　岳阳市城市规划区范围内岳阳县、临湘市人民政府，岳阳市南湖新区管理委员会等在职权范围内履行山体水体保护职责。
-/

/- 城市规划区内有关机关的山体水体保护职责。对本条涵盖的机关，履行职责须限于城市规划区内及其职权范围内。 -/
def fallsWithinProtectionDuty (coveredAuthority inPlanningArea withinCompetence : Bool) : Bool :=
  coveredAuthority && inPlanningArea && withinCompetence

theorem protectionDutyRequiresCompetence (coveredAuthority inPlanningArea : Bool) :
    fallsWithinProtectionDuty coveredAuthority inPlanningArea false = false := by
  cases coveredAuthority <;> cases inPlanningArea <;> rfl

example : fallsWithinProtectionDuty true true true = true := rfl
example : fallsWithinProtectionDuty true false true = false := rfl

/- 原文
第二十八条　本条例经湖南省人民代表大会常务委员会批准，自2018年5月1日起施行。
-/

/- 施行日。按原文以2018年5月1日为施行起点，使用有效日历日期的年月日整数编码。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasReachedCommencement (calendarDate : Nat) : Bool :=
  decide (20180501 ≤ calendarDate)

theorem dayBeforeCommencementFails : hasReachedCommencement 20180430 = false := by decide

example : hasReachedCommencement 20180501 = true := by decide
example : hasReachedCommencement 20180429 = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市城市规划区山体水体保护条例»
