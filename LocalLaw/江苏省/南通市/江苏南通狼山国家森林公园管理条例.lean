import Std

/- 《江苏南通狼山国家森林公园管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2022-06-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
-/

namespace LocalLaw.«江苏省».«南通市».«江苏南通狼山国家森林公园管理条例»

/- 原文
第十七条　在森林公园内开展经营、影视拍摄、文体、科研、教学、标本采集等活动的，应当经森林公园管理机构同意，服从管理，并遵守以下规定：
（一）在指定区域内开展活动；
（二）不得破坏景观、绿化、设施；
（三）不得污染环境；
（四）活动结束后及时清理现场、恢复原状。
在森林公园内开展活动，需要经有关行政主管部门批准的，依法办理批准手续。
-/

/- 森林公园内开展经营、影视拍摄等活动。取得管理机构同意，服从管理，在指定区域活动，保护景观绿化设施和环境，活动后及时清理并恢复；依法需要行政批准时还应办理 -/
def activityRequirements (consent followsManagement designated protectsPark
    noPollution restored approvalRequired approved : Bool) : Bool :=
  consent && followsManagement && designated && protectsPark && noPollution && restored &&
    (!approvalRequired || approved)

theorem missing_required_activity_approval (consent followsManagement designated
    protectsPark noPollution restored : Bool) :
    activityRequirements consent followsManagement designated protectsPark noPollution
      restored true false = false := by
  simp [activityRequirements]

example : activityRequirements true true true true true true false false = true := by decide
example : activityRequirements true true true true true true true false = false := by decide

/- 原文
第二十四条　违反本条例规定的行为，有关法律、法规已有处理规定的，从其规定。
对森林公园内的违法行为，有关行政管理部门可以依法委托森林公园管理机构实施行政处罚。
-/

/- 森林公园内违法行为的处理。已有法律法规规定时从其规定；公园管理机构可依有关部门依法作出的委托实施行政处罚 -/
def appliesExistingHandling (existingProvision violation : Bool) : Bool :=
  existingProvision && violation

def delegatedPenalty (parkViolation lawfulDelegation : Bool) : Bool :=
  parkViolation && lawfulDelegation

theorem no_delegated_penalty_without_delegation (parkViolation : Bool) :
    delegatedPenalty parkViolation false = false := by
  simp [delegatedPenalty]

example : (appliesExistingHandling true true, delegatedPenalty true true) = (true, true) := by decide
example : (appliesExistingHandling true true, delegatedPenalty true false) = (true, false) := by decide

end LocalLaw.«江苏省».«南通市».«江苏南通狼山国家森林公园管理条例»
