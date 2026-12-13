import Std

/- 《承德市城镇住宅物业管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2022-08-04，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
-/

namespace LocalLaw.«河北省».«承德市».«承德市城镇住宅物业管理条例»

/- 原文
第八条　业主大会筹备组、业主大会、业主委员会、物业服务人或者建设单位应当向全体业主公示的事项,要在物业管理区域内显著位置公示,可以利用物业管理电子信息平台和业主互联网群组等方式同步发布。法律法规或者管理规约规定需要公示时间的,从其规定。
-/

/- 向全体业主公示的位置、期限与渠道。应在管理区域内显著位置公示，规定的公示期限应遵守，电子渠道可同步使用 -/
def validNotice (prominentOnsite : Bool) (requiredDays : Option Nat) (shownDays : Nat) : Bool :=
  prominentOnsite && (requiredDays.map (fun days => decide (days ≤ shownDays))).getD true

theorem onlineCannotReplaceOnsite (days : Option Nat) (shownDays : Nat) :
    validNotice false days shownDays = false := by
  rfl

example : validNotice true (some 7) 7 = true := by decide
example : validNotice true (some 7) 6 = false := by decide

/- 原文
第三十一条　业主共有部分建设单位、物业服务人不得擅自处分。物业管理区域内不得有下列行为:
(一)擅自改变规划建设的公共建筑和共用设施用途;
(二)擅自占用、挖掘物业管理区域内的道路、场地等共有部位；
(三)擅自利用物业共用部位、共用设施设备进行经营。
-/

/- 共有部位、设施及设备的使用。擅自改变公共建筑或共用设施用途、占挖共有部位或利用共用部位及设施设备经营均被禁止 -/
def prohibitedSharedUse (repurposed occupiedOrExcavated usedForBusiness : Bool) : Bool :=
  repurposed || occupiedOrExcavated || usedForBusiness

theorem unauthorizedSharedBusinessForbidden (repurposed occupiedOrExcavated : Bool) :
    prohibitedSharedUse repurposed occupiedOrExcavated true = true := by
  cases repurposed <;> cases occupiedOrExcavated <;> rfl

example : prohibitedSharedUse false true false = true := by decide
example : prohibitedSharedUse false false false = false := by decide

end LocalLaw.«河北省».«承德市».«承德市城镇住宅物业管理条例»
