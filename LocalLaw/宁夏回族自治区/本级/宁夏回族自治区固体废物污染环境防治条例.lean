import Std

/- 《宁夏回族自治区固体废物污染环境防治条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区固体废物污染环境防治条例»

/- 原文
第九条　任何单位和个人都有权对造成固体废物污染环境的单位和个人进行投诉、举报。
接到投诉、举报的部门应当及时处理并对举报人的相关信息予以保密；举报内容查证属实的，应当按照规定给予奖励。
-/

/- 接报部门的处理、保密与奖励职责。接报后应及时处理并保护举报人信息。举报查证属实的还应按规定奖励。 -/
def meetsReportDuties
    (verified timely confidential rewardedAsRequired : Bool) : Bool :=
  timely && confidential && (!verified || rewardedAsRequired)

theorem verifiedReportRequiresReward (timely confidential : Bool) :
    meetsReportDuties true timely confidential false = false := by
  simp [meetsReportDuties]

example : meetsReportDuties false true true false = true := by decide
example : meetsReportDuties true true true true = true := by decide
example : meetsReportDuties true true false true = false := by decide

/- 原文
第三十八条　县级以上人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度。
县级以上人民政府制定生活垃圾处理收费标准，应当根据本地实际，结合生活垃圾分类情况，体现分类计价、计量收费等差别化管理，充分征求公众意见，并向社会公布。
鼓励创新生活垃圾处理收费模式，探索生活垃圾计量收费。
-/

/- 生活垃圾处理收费标准制定要求。县级以上人民政府制定收费标准应依本地实际、结合分类、体现差别化管理、充分征求公众意见并公开。 -/
def meetsFeeStandardRequirements
    (reflectsLocalConditions considersSorting differentiatesFees consulted published : Bool) : Bool :=
  reflectsLocalConditions && considersSorting && differentiatesFees && consulted && published

theorem publicationWithoutConsultationFails (localConditions sorting differentiation : Bool) :
    meetsFeeStandardRequirements localConditions sorting differentiation false true = false := by
  simp [meetsFeeStandardRequirements]

example : meetsFeeStandardRequirements true true true true true = true := by decide
example : meetsFeeStandardRequirements true true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区固体废物污染环境防治条例»
