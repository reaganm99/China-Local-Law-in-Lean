import Std

/- 《哈尔滨市城市轨道交通管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2023-07-10，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市轨道交通管理条例»

/- 原文
第二十一条　在城市轨道交通特别保护区内，除下列工程外，不得进行其他与城市轨道交通工程无关的建设活动：
市政、交通、环卫、园林、水务、国防、人防等必要工程；
特别保护区划定前已经取得规划许可的建设工程；
（三）已有建筑物、构筑物的改建、扩建、加固、维修、拆除工程。
-/

/- 城市轨道交通特别保护区内的建设活动。与轨道交通无关的建设活动一般禁止，条文列举必要工程、划区前已取得规划许可的建设工程及既有建构筑物工程。 -/
def constructionBarred (inProtectionZone railRelated listedNecessary
    priorPlanningPermit existingStructureWork : Bool) : Bool :=
  inProtectionZone && !railRelated &&
    !(listedNecessary || priorPlanningPermit || existingStructureWork)

theorem priorPlanningPermitExcludesProhibition (necessary existing : Bool) :
    constructionBarred true false necessary true existing = false := by
  cases necessary <;> rfl

example : constructionBarred true false false false false = true := rfl
example : constructionBarred true false false true false = false := rfl

/- 原文
第四十六条　除本条例第四十四条、第四十五条规定情形外，城市轨道交通经营单位需要暂停城市轨道交通运营、缩短运营时间的应当报请市人民政府批准。
-/

/- 城市轨道交通经营单位暂停运营或缩短运营时间。除第四十四条、第四十五条规定情形外，应当报请市人民政府批准。 -/
def mustSeekMunicipalApproval (suspending reducingHours article44 article45 : Bool) : Bool :=
  (suspending || reducingHours) && !(article44 || article45)

theorem ordinarySuspensionRequiresMunicipalApproval (reducingHours : Bool) :
    mustSeekMunicipalApproval true reducingHours false false = true := rfl

example : mustSeekMunicipalApproval false true false false = true := rfl
example : mustSeekMunicipalApproval true false false true = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市轨道交通管理条例»
