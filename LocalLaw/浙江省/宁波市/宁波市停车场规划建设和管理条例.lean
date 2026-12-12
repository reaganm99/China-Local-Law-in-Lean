import Std

/- 《宁波市停车场规划建设和管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2011-10-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市停车场规划建设和管理条例»

/- 原文
第三十条　经营性公共停车场不得擅自停止经营，经营者确有特殊原因需要停止经营的，应当报城市管理部门同意，并在停止经营的三十日前向社会公告。
-/

/- 经营性公共停车场特殊停业。确有特殊原因需要停业时，须获城管部门同意且至少提前三十日向社会公告 -/
def specialClosureAllowed (specialReason cityConsent : Bool) (noticeDays : Nat) : Bool :=
  specialReason && cityConsent && decide (30 ≤ noticeDays)

theorem earlyNoticeRequired (noticeDays : Nat) (h : noticeDays < 30) :
    specialClosureAllowed true true noticeDays = false := by
  simp [specialClosureAllowed, Nat.not_le_of_lt h]

example : specialClosureAllowed true true 30 = true := by decide
example : specialClosureAllowed true false 40 = false := by decide
example : specialClosureAllowed true true 29 = false := by decide

/- 原文
第三十八条　因特殊情况或者举行大型活动，需要临时占用城市道路、广场停放车辆的，应当报经公安机关交通管理部门和市政设施主管部门批准。
-/

/- 特殊情况或大型活动临时占用城市道路、广场停车。对确需临时占用的情形，须获公安交管部门及市政设施主管部门批准 -/
def temporaryParkingApproved (specialSituation largeEvent trafficConsent municipalConsent : Bool) : Bool :=
  (specialSituation || largeEvent) && trafficConsent && municipalConsent

theorem municipalApprovalRequired (largeEvent : Bool) :
    temporaryParkingApproved true largeEvent true false = false := by
  simp [temporaryParkingApproved]

example : temporaryParkingApproved false true true true = true := by decide
example : temporaryParkingApproved true false false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市停车场规划建设和管理条例»
