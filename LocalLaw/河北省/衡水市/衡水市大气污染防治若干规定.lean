import Std

/- 《衡水市大气污染防治若干规定》
衡水市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市大气污染防治若干规定»

/- 原文
第十二条　从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位，应当按照施工现场作业规范操作，防止扬尘污染。
-/

/- 列举的施工单位。房屋建筑、市政基础设施建设、河道整治及建筑物拆除施工单位的现场作业应遵守规范并防止扬尘污染 -/
inductive ConstructionKind where
  | housing | municipalInfrastructure | riverWorks | demolition | unlisted

def listedConstruction : ConstructionKind → Bool
  | .housing | .municipalInfrastructure | .riverWorks | .demolition => true
  | .unlisted => false

def meetsListedDustRequirements (kind : ConstructionKind)
    (followsSiteStandards preventsDustPollution : Bool) : Bool :=
  !listedConstruction kind || (followsSiteStandards && preventsDustPollution)

theorem listedWorkNeedsSiteStandards (kind : ConstructionKind)
    (h : listedConstruction kind = true) :
    meetsListedDustRequirements kind false true = false := by
  simp [meetsListedDustRequirements, h]

example : meetsListedDustRequirements .riverWorks true true = true := by decide
example : meetsListedDustRequirements .housing true false = false := by decide

/- 原文
第十六条　违反国家规定造成生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人赔偿下列损失和费用：
（一）生态环境受到损害至修复完成期间服务功能丧失导致的损失；
（二）生态环境功能永久性损害造成的损失；
（三）生态环境损害调查、鉴定评估等费用；
（四）清除污染、修复生态环境费用；
（五）防止损害的发生和扩大所支出的合理费用。
-/

/- 生态环境损害赔偿请求。违反国家规定并造成生态环境损害时，国家规定的机关或者法律规定的组织可请求侵权人赔偿列举损失和费用 -/
def canSeekEcologicalCompensation (violatesNationalRules causesEcologicalDamage
    designatedAgency legallyDesignatedOrganization : Bool) : Bool :=
  (violatesNationalRules && causesEcologicalDamage) &&
    (designatedAgency || legallyDesignatedOrganization)

theorem eligibleClaimRequiresViolationAndDamage
    (violatesNationalRules causesEcologicalDamage agency organization : Bool)
    (eligible : (agency || organization) = true) :
    canSeekEcologicalCompensation violatesNationalRules causesEcologicalDamage
        agency organization = true ↔
      violatesNationalRules = true ∧ causesEcologicalDamage = true := by
  simp [canSeekEcologicalCompensation, eligible]

example : canSeekEcologicalCompensation true true false true = true := by decide
example : canSeekEcologicalCompensation false true true false = false := by decide
example : canSeekEcologicalCompensation true true false false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市大气污染防治若干规定»
