import Std

/- 《北海市城市市容和环境卫生管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市城市市容和环境卫生管理条例»

/- 原文
第十五条　照明设施的所有权人或者经营管理人，应当保持照明设施的完好，出现污损、破损、断亮或者其他影响城市容貌情形的，应当及时清洁、维修或者更换。
-/

/- 照明设施影响市容时的维护义务。污损、破损、断亮或其他影响市容情形触发及时清洁维修或更换 -/
def lightingMaintenanceRequired (dirty broken outage otherAppearanceImpact : Bool) : Bool :=
  dirty || broken || outage || otherAppearanceImpact

theorem outageTriggersLightingMaintenance :
    lightingMaintenanceRequired false false true false = true := rfl

example : lightingMaintenanceRequired true false false false = true := rfl
example : lightingMaintenanceRequired false false false false = false := rfl

/- 原文
第二十一条　在公共区域设置的各种护栏、杆线、路牌、箱、亭、健身器械、城市雕塑等设施，应当保持整洁、完好。因缺损、废弃等影响市容或者存在安全隐患的，所有权人或者经营管理人应当及时修复、更换或者清除。
禁止在前款规定的设施处晾晒、吊挂物品。
-/

/- 公共区域设施的修复和禁止吊挂要求。影响市容或存在安全隐患触发及时修复、更换或清除，另禁晾晒吊挂 -/
def publicFixtureRemedyRequired (appearanceImpact hazard : Bool) : Bool :=
  appearanceImpact || hazard

def publicFixtureUseProhibited (drying hanging : Bool) : Bool := drying || hanging

theorem hazardTriggersPublicFixtureRemedy (appearanceImpact : Bool) :
    publicFixtureRemedyRequired appearanceImpact true = true := by cases appearanceImpact <;> rfl

example : publicFixtureRemedyRequired true false && publicFixtureUseProhibited false true = true := rfl
example : publicFixtureRemedyRequired false false || publicFixtureUseProhibited false false = false := rfl

/- 原文
第二十二条　依附于城市道路建设各种管线的检查井（箱）和沟渠的所有权人或者管理人，应当在检查井（箱）盖、沟盖的相应部位设置标志，逐一编号登记。
所有权人或者管理人应当保持检查井（箱）盖、沟盖完好、正位，发现移位、破损或者缺失的，应当及时采取设置警示标志、护栏等临时防护措施，并在二十四小时内予以正位、修复或者补缺。
-/

/- 检查井盖、沟盖异常后临时防护和恢复期限。发现异常后须及时采取临时防护且二十四小时内恢复、修复或补缺 -/
def coverIncidentHandled (promptTemporaryProtection : Bool) (hoursToRestore : Nat) : Bool :=
  promptTemporaryProtection && decide (hoursToRestore ≤ 24)

theorem coverRestorationAfterDeadline (hours : Nat) (late : 24 < hours) :
    coverIncidentHandled true hours = false := by
  simp [coverIncidentHandled, Nat.not_le_of_gt late]

example : coverIncidentHandled true 24 = true := rfl
example : coverIncidentHandled true 25 = false := rfl
example : coverIncidentHandled false 12 = false := rfl

end LocalLaw.«广西壮族自治区».«北海市».«北海市城市市容和环境卫生管理条例»
