import Std

/- 《海口市古树名木保护管理规定》
海口市人民代表大会常务委员会 · 索引公布日 2007-01-06
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
-/

namespace LocalLaw.«海南省».«海口市».«海口市古树名木保护管理规定»

/- 原文
第十四条　禁止下列损害、破坏古树名木、古树后续资源及其附属设施的行为：
（一）在划定的保护范围内修建建筑物或构筑物、挖坑取土、敷设管线、硬化地面、堆放杂物、使用明火、倾倒或排放有毒有害废渣废液废气；
（二）挖根折枝、攀树摘果、剥损树皮；
（三）借用树干作支撑物或固定物或在树上刻画、敲钉、悬挂物品、缠绕绳索、架设电线；
（四）擅自移动或者破坏标志牌；
（五）损坏古树名木及古树后续资源的支撑、围栏、避雷针、排水沟等相关保护设施；
（六）其他损害和破坏古树名木、古树后续资源及其附属设施的行为。
-/

/- 保护对象及禁止行为。对属于本条保护对象的行为，前述保护范围内项目限于划定区域；其余依所列行为认定。 -/
inductive ProtectedTreeConduct where
  | construction | soilRemoval | pipeline | paving | storage | openFlame | harmfulDischarge
  | directTreeHarm | useOfTree | unauthorizedSignMove | signDamage | facilityDamage | otherDamage | unrelated

def prohibitedTreeConduct (protectedTarget inZone : Bool) (conduct : ProtectedTreeConduct) : Bool :=
  protectedTarget && (match conduct with
    | .construction | .soilRemoval | .pipeline | .paving | .storage | .openFlame | .harmfulDischarge => inZone
    | .unrelated => false
    | _ => true)

theorem construction_in_zone_prohibited :
    prohibitedTreeConduct true true .construction = true := rfl

example : prohibitedTreeConduct true false .facilityDamage = true := rfl
example : prohibitedTreeConduct true false .construction = false := rfl

end LocalLaw.«海南省».«海口市».«海口市古树名木保护管理规定»
