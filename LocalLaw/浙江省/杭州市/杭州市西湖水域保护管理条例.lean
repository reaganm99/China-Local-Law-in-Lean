import Std

/- 《杭州市西湖水域保护管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2004-06-16
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市西湖水域保护管理条例»

/- 原文
第十二条　禁止在西湖上游溪流两岸10米内设置厕所、粪缸、垃圾箱等污染水体的设施，现有设施应当限期迁移。
-/

/- 西湖上游溪流岸边污染设施。距岸十米以内禁止设置污染设施，已存在的同范围设施应限期迁移；模型以厘米计距 -/
def installationProhibited (distanceCm : Nat) (pollutesWater : Bool) : Bool :=
  decide (distanceCm ≤ 1000) && pollutesWater

def relocationRequired (distanceCm : Nat) (pollutesWater alreadyExists : Bool) : Bool :=
  installationProhibited distanceCm pollutesWater && alreadyExists

theorem pollutingFacilityAtBoundary :
    installationProhibited 1000 true = true ∧
      relocationRequired 1000 true true = true := by
  decide

example : relocationRequired 900 true true = true := by decide
example : installationProhibited 1001 true = false := by decide
example : relocationRequired 900 false true = false := by decide

/- 原文
第二十二条　船舶所有权人废弃船舶的，应当向西湖水域管理机构办理船舶注销手续，并在规定的期限内将废弃的船舶运出西湖水面。逾期未运出的，由西湖水域管理机构进行搬运，搬运费由船舶所有权人承担。
-/

/- 弃船逾期的代运及费用。船舶废弃且逾期未运出时，由管理机构搬运，所有权人承担搬运费 -/
def authorityMustRemove (abandoned deadlinePassed removed : Bool) : Bool :=
  abandoned && deadlinePassed && !removed

def ownerMustPayRemoval (abandoned deadlinePassed removed : Bool) : Bool :=
  abandoned && deadlinePassed && !removed

theorem overdueRemovalAndOwnerCost (abandoned deadlinePassed removed : Bool)
    (hAbandoned : abandoned = true) (hDue : deadlinePassed = true) :
    (authorityMustRemove abandoned deadlinePassed removed = true ∧
      ownerMustPayRemoval abandoned deadlinePassed removed = true) ↔
      removed = false := by
  subst abandoned
  subst deadlinePassed
  cases removed <;> decide

example : ownerMustPayRemoval true true false = true := by decide
example : authorityMustRemove true false false = false := by decide
example : ownerMustPayRemoval true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市西湖水域保护管理条例»


/- 《杭州市西湖水域保护管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2004-06-16
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市西湖水域保护管理条例».Extra21

/- 原文
第二十一条　西湖内的各种船舶必须接受西湖水域管理机构的日常管理和安全检查。
-/

/- 西湖船舶接受检查义务。西湖内各类船舶接受水域管理机构日常管理和安全检查 -/
def westLakeVesselManagementDuty (vessel insideWestLake subjectToWestLakeWaterAuthority : Bool) : Bool :=
  vessel && insideWestLake && subjectToWestLakeWaterAuthority

theorem westLakeVesselManagementDutyBoundary :
    westLakeVesselManagementDuty true true true = true ∧ westLakeVesselManagementDuty true true false = false := by decide

example : westLakeVesselManagementDuty true true true = true := by decide
example : westLakeVesselManagementDuty true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市西湖水域保护管理条例».Extra21
