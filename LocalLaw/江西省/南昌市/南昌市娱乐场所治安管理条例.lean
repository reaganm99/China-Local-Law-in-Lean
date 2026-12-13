import Std

/- 《南昌市娱乐场所治安管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287a138836ea
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市娱乐场所治安管理条例»

/- 原文
第七条　娱乐场所实行治安管理责任制。
-/

/- 娱乐场所的治安管理责任制。娱乐场所是实行治安管理责任制的主体。 -/
inductive PremisesKind where
  | entertainmentVenue
  | other

def responsibilitySystemRequired : PremisesKind → Bool
  | .entertainmentVenue => true
  | .other => false

theorem entertainmentVenueHasResponsibilityDuty :
    responsibilitySystemRequired .entertainmentVenue = true := rfl

example : responsibilitySystemRequired .entertainmentVenue = true := rfl
example : responsibilitySystemRequired .other = false := rfl

/- 原文
第九条　娱乐场所应当符合下列治安安全防范要求：
（一）备有应急照明装置，有两个以上标志明显的出入口，疏散通道畅通；
（二）娱乐场所大厅光照度不得低于4勒克司，包间、包厢内不得安装可调光灯，光照度不得低于3勒克司；
（三）在出入口等显著位置张贴禁毒、禁赌、禁止卖淫嫖娼的警示牌和举报电话。
-/

/- 显著位置的警示及举报信息。在出入口等显著位置张贴禁毒、禁赌、禁止卖淫嫖娼的警示牌和举报电话。 -/
def postingComplies (prominent antidrug antigambling antisolicitation reportingNumber : Bool) :
    Bool :=
  prominent && antidrug && antigambling && antisolicitation && reportingNumber

theorem warningsNeedReportingNumber :
    postingComplies true true true true false = false := rfl

example : postingComplies true true true true true = true := rfl
example : postingComplies false true true true true = false := rfl

/- 原文
第二十条　公安机关应当指导娱乐场所经营单位制定、完善治安防范制度，落实治安防范措施，发现不符合治安防范要求或者存在其他治安隐患的，应当及时下达整改通知书，限期改正。
-/

/- 公安机关的指导和限期整改通知。公安机关对娱乐场所经营单位承担治安防范制度与措施的指导职责；发现不达标或有其他治安隐患时，须及时下达限期整改通知。 -/
def requiresRectificationNotice (noncompliance otherHazard : Bool) : Bool :=
  noncompliance || otherHazard

theorem otherHazardTriggersRectificationNotice :
    requiresRectificationNotice false true = true := rfl

example : requiresRectificationNotice true false = true := rfl
example : requiresRectificationNotice false false = false := rfl

end LocalLaw.«江西省».«南昌市».«南昌市娱乐场所治安管理条例»
