import Std

/- 《常州市三星村遗址保护条例》
常州市人民代表大会常务委员会 · 索引公布日 2026-01-29，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
-/

namespace LocalLaw.«江苏省».«常州市».«常州市三星村遗址保护条例»

/- 原文
第十二条　任何单位和个人都有依法保护三星村遗址的义务，有权对损坏或者危及遗址及其保护、展示设施的行为进行劝阻、举报。有关部门和单位接到举报后应当依法及时处理，并对举报人信息予以保密。
对在三星村遗址保护中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
-/

/- 举报接收后的义务。有关部门或单位接到损坏或危及遗址及其保护、展示设施行为的举报后，须及时依法处理并保密举报人信息 -/
inductive ReportedTarget where
  | site | protectionFacility | displayFacility | other
  deriving DecidableEq

def siteReportDuties (receivedByResponsibleBody damage threat : Bool)
    (target : ReportedTarget) : Bool × Bool :=
  let triggered := receivedByResponsibleBody && (damage || threat) &&
    decide (target ≠ .other)
  (triggered, triggered)

theorem displayThreatRequiresActionAndPrivacy (damage : Bool) :
    siteReportDuties true damage true .displayFacility = (true, true) := by
  cases damage <;> decide

example : siteReportDuties true true false .protectionFacility = (true, true) := by decide
example : siteReportDuties false true false .site = (false, false) := by decide
example : siteReportDuties true false true .other = (false, false) := by decide

/- 原文
第十七条　在三星村遗址保护区域内的建设工程、农业生产等活动中，任何单位或者个人发现文物或者疑似文物的，应当保护现场，立即报告文物行政部门，文物行政部门应当依法及时处理。
依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿。
-/

/- 保护区域内活动中的发现。保护区域内活动中发现文物或疑似文物，发现者须保护现场并立即报告文物行政部门 -/
def finderDuties (inProtectedArea duringActivity foundArtifact suspectedArtifact : Bool) :
    Bool × Bool :=
  let discovered := inProtectedArea && duringActivity && (foundArtifact || suspectedArtifact)
  (discovered, discovered)

theorem suspectedFindTriggersBothDuties :
    finderDuties true true false true = (true, true) := by decide

example : finderDuties true true true false = (true, true) := by decide
example : finderDuties false true false true = (false, false) := by decide
example : finderDuties true false true false = (false, false) := by decide

end LocalLaw.«江苏省».«常州市».«常州市三星村遗址保护条例»
