import Std

/- 《驻马店市市政设施管理条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2020-12-31，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市市政设施管理条例»

/- 原文
第十二条　市政设施工程竣工，经验收合格后，方可交付使用；未经验收或者验收不合格的，不得交付使用。符合产权移交条件的，建设单位应当在三十个工作日内向市政设施主管部门移交。
3.  养护和维修
-/

/- 竣工交付与产权移交。竣工设施经验收合格方可交付，符合产权移交条件的三十个工作日内移交主管部门 -/
def canDeliverFacility (completed accepted : Bool) : Bool := completed && accepted

def meetsTransferDuty (transferRequired toAuthority : Bool) (workdays : Nat) : Bool :=
  !transferRequired || (toAuthority && (workdays <= 30))

theorem failedAcceptanceBarsDelivery (completed : Bool) :
    canDeliverFacility completed false = false := by
  simp [canDeliverFacility]

example : canDeliverFacility true true = true ∧ meetsTransferDuty true true 30 = true := by decide
example : meetsTransferDuty true true 31 = false := by decide

/- 原文
第三十七条　因城市建设确需迁移、占用、拆除城市照明设施的，建设单位应当报经市政设施主管部门同意，并按照规定予以补建或者补偿。
-/

/- 城市照明设施迁移、占用和拆除。因城市建设确需实施相关行为时须取得主管部门同意，并按规定补建或补偿 -/
def meetsLightingChangeDuty (required approved rebuilt compensated : Bool) : Bool :=
  !required || (approved && (rebuilt || compensated))

theorem unapprovedLightingChangeFails (rebuilt compensated : Bool) :
    meetsLightingChangeDuty true false rebuilt compensated = false := by
  simp [meetsLightingChangeDuty]

example : meetsLightingChangeDuty true true false true = true := by decide
example : meetsLightingChangeDuty true true false false = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市市政设施管理条例»


/- 《驻马店市市政设施管理条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2020-12-31，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市市政设施管理条例».Extra33

/- 原文
第三十三条　从事爆破、钻探、打桩、顶进、挖掘等可能影响城市排水设施安全活动的，应当与设施产权人或者维护运营单位共同制定设施保护方案，并采取相应的安全保护措施。
-/

/- 可能影响城市排水设施安全的活动及其保护义务。以活动可能影响城市排水设施安全为触发条件。触发时，活动方须与产权人或者维护运营单位共同制定设施保护方案，并采取相应的安全保护措施。 -/
def meetsDrainageProtectionRule (mayAffectDrainageSafety jointPlanWithOwner
    jointPlanWithOperator correspondingMeasures : Bool) : Bool :=
  !mayAffectDrainageSafety ||
    ((jointPlanWithOwner || jointPlanWithOperator) && correspondingMeasures)

theorem drainageProtectionRequiresMeasures (owner operator : Bool) :
    meetsDrainageProtectionRule true owner operator false = false := by
  cases owner <;> cases operator <;> decide

example : meetsDrainageProtectionRule true true false true = true := by decide
example : meetsDrainageProtectionRule true false true true = true := by decide
example : meetsDrainageProtectionRule true false false true = false := by decide
example : meetsDrainageProtectionRule true true false false = false := by decide
example : meetsDrainageProtectionRule false false false false = true := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市市政设施管理条例».Extra33
