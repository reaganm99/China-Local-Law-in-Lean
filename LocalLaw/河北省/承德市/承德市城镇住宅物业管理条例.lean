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


/- 《承德市城镇住宅物业管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2022-08-04，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
-/

namespace LocalLaw.«河北省».«承德市».«承德市城镇住宅物业管理条例».Extra17

/- 原文
第十七条　业主或者业主委员会与物业服务人订立书面合同,就服务事项、服务质量、服务费用的标准和收取办法、双方的权利义务、专项维修资金的使用、服务用房的管理和使用、服务期限、服务交接和违约责任等内容进行约定。
-/

/- 物业服务合同的签约主体与形式。检查签约主体、书面形式和列明的内容是否齐备。 -/
inductive PropertyContractParty where
  | owner | ownersCommittee | other

def propertyContractChecklist (party : PropertyContractParty)
    (written propertyProvider services quality fees rights repairFunds premises term handover breach : Bool) :
    Bool :=
  (match party with
   | .owner | .ownersCommittee => true
   | .other => false) &&
  written && propertyProvider && services && quality && fees && rights &&
    repairFunds && premises && term && handover && breach

theorem unwrittenContractFailsChecklist
    (party : PropertyContractParty)
    (provider services quality fees rights funds premises term handover breach : Bool) :
    propertyContractChecklist party false provider services quality fees rights funds premises term handover breach =
      false := by
  cases party <;> rfl

example : propertyContractChecklist .ownersCommittee true true true true true true true true true true true = true := rfl
example : propertyContractChecklist .other true true true true true true true true true true true = false := rfl

/- 原文
第二十八条　鼓励物业服务人以"物业服务+便民服务"的模式，在物业管理区域内增加养老、托幼、家政、文化、健康、房屋经纪、快递收发等服务项目。
-/

/- 便民服务的鼓励范围。检查物业服务人在管理区域内按指定模式增加明列服务的情形。 -/
inductive ConvenienceService where
  | elderCare | childCare | housekeeping | culture | health | brokerage | parcel | other

def listedConvenienceService (provider inArea combined : Bool) (service : ConvenienceService) : Bool :=
  provider && inArea && combined &&
    (match service with
     | .other => false
     | _ => true)

theorem housekeepingEncouraged : listedConvenienceService true true true .housekeeping = true := rfl

example : listedConvenienceService true true true .parcel = true := rfl
example : listedConvenienceService true false true .parcel = false := rfl

end LocalLaw.«河北省».«承德市».«承德市城镇住宅物业管理条例».Extra17
