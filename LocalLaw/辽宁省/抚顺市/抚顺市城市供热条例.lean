import Std

/- 《抚顺市城市供热条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fbedd93ce3
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市供热条例»

/- 原文
第十二条　新建建筑供热设施的保修期为两个供热期，自其竣工验收合格之日起计算。在保修期内由建设单位履行保修义务，由供热单位负责养护、管理工作。
保修期满后，共享供热设施（含居民住宅楼外的供热设施和楼内的共享供热设施）由供热单位负责维修、养护、管理。未分户供热的住宅用户室内供热设施，由供热单位负责维修、养护，用户擅自拆改的部分除外。已经分户供热的住宅用户室内供热设施，由用户负责日常管理，供热单位负责维修，其更换供热设施的费用由用户承担，但因供热事故造成损失的除外。
非住宅用户以入口阀门井为界，阀门井前（按热流方向）的供热设施由房屋产权单位负责维修和更新改造，阀门井后（含阀门井）的供热设施由供热单位负责维修和更新改造。有供热维修协议的从其约定。
-/

/- 分户供热住宅设施保修期满后更换费用。保修期满且属于分户供热住宅室内设施时，一般由用户承担更换费用，供热事故造成损失的除外 -/
def residentPaysReplacement (warrantyExpired individuallyHeated indoorResidential
    replacement accidentCausedLoss : Bool) : Bool :=
  warrantyExpired && individuallyHeated && indoorResidential && replacement &&
    !accidentCausedLoss

theorem heatingAccidentExcludesReplacementCharge
    (expired separate indoor replacement : Bool) :
    residentPaysReplacement expired separate indoor replacement true = false := by
  simp [residentPaysReplacement]

example : residentPaysReplacement true true true true false = true := by decide
example : residentPaysReplacement true true true true true = false := by decide

/- 原文
第三十六条　发生设备设施事故停止供热的，供热单位应当按照下列时限进行抢修：
（一）一般事故，抢修时限为八小时内；
（二）较大事故，抢修时限为二十四小时内；
（三）重大事故，抢修时限为七十二小时内。
-/

/- 设备设施事故导致停热后的抢修时限。一般、较大、重大事故分别适用八、二十四、七十二小时的抢修时限，含届满时点 -/
inductive HeatingAccidentSeverity where
  | ordinary | larger | major

def repairDeadlineHours : HeatingAccidentSeverity → Nat
  | .ordinary => 8
  | .larger => 24
  | .major => 72

def repairWithinDeadline (severity : HeatingAccidentSeverity) (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ repairDeadlineHours severity

theorem majorAccidentRepairDeadline (elapsedHours : Nat) :
    repairWithinDeadline .major elapsedHours ↔ elapsedHours ≤ 72 := Iff.rfl

example : repairWithinDeadline .major 72 := by
  unfold repairWithinDeadline repairDeadlineHours
  decide
example : ¬ repairWithinDeadline .larger 25 := by
  unfold repairWithinDeadline repairDeadlineHours
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市供热条例»
