import Std

/- 《武威市城市社会生活噪声污染防治条例》
武威市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
-/

namespace LocalLaw.«甘肃省».«武威市».«武威市城市社会生活噪声污染防治条例»

/- 原文
第十二条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，教育部门应当会同公安、生态环境、住房和城乡建设（城市管理）、交通运输、文体广电旅游等部门，对可能产生噪声影响的活动，作出时间和区域的限制性规定，并于三日前向社会公告。
-/

/- 考试等特殊活动期间的社会公告。对可能产生噪声影响的活动作出时段与区域限制，并检验向社会公告是否至少提前三日。 -/
def noiseRestrictionNoticeTimely (daysBefore : Nat) : Bool :=
  decide (3 ≤ daysBefore)

theorem announcementUnderThreeDaysIsLate (daysBefore : Nat) (h : daysBefore < 3) :
    noiseRestrictionNoticeTimely daysBefore = false := by
  simp [noiseRestrictionNoticeTimely, Nat.not_le.mpr h]

example : noiseRestrictionNoticeTimely 3 = true := by decide
example : noiseRestrictionNoticeTimely 2 = false := by decide

/- 原文
第十七条　车辆所有人或者使用人应当规范安装、合理使用车辆防盗报警装置，避免防盗报警装置长时间鸣响干扰周边居民的正常生活。
-/

/- 防止车辆报警声扰民。长时间鸣响且干扰周边居民正常生活时，不符合本条所选防噪要求。 -/
def vehicleAlarmNoiseRuleMet (installedProperly prolonged disturbsResidents : Bool) : Bool :=
  installedProperly && !(prolonged && disturbsResidents)

theorem properInstallationDoesNotExcuseProlongedDisturbance :
    vehicleAlarmNoiseRuleMet true true true = false := by decide

example : vehicleAlarmNoiseRuleMet true false false = true := by decide
example : vehicleAlarmNoiseRuleMet true true true = false := by decide

end LocalLaw.«甘肃省».«武威市».«武威市城市社会生活噪声污染防治条例»
