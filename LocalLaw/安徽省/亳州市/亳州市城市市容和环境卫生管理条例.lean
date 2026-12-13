import Std

/- 《亳州市城市市容和环境卫生管理条例》
亳州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市城市市容和环境卫生管理条例»

/- 原文
第二十六条　公共厕所应当设置统一、规范、明显的标志，免费对外开放，专人负责管理，定期消毒，保持内外清洁、设施完好。
在公共场地举办大型文体娱乐、庆典、商贸、集会等活动，举办者应当在活动场地设置垃圾收集设施，根据需求设置临时厕所。活动结束后，及时恢复原状，保持场地整洁。
提倡商业服务窗口单位、宾馆饭店以及机关团体、企事业单位内部厕所在工作（营业）时间免费对外开放。
-/

/- 第二款活动场地设施。公共场地的大型活动须设置垃圾收集设施，有需求时还须设置临时厕所 -/
def eventSiteFacilityRequirement
    (publicSite largeCoveredEvent needsTemporaryToilets : Bool) :
    Bool × Bool :=
  let covered := publicSite && largeCoveredEvent
  (covered, covered && needsTemporaryToilets)

theorem largePublicEventFacilityRequirements
    (publicSite largeCoveredEvent needsTemporaryToilets : Bool)
    (h : (publicSite && largeCoveredEvent) = true) :
    eventSiteFacilityRequirement publicSite largeCoveredEvent needsTemporaryToilets =
      (true, needsTemporaryToilets) := by
  simp [eventSiteFacilityRequirement, h]

example : eventSiteFacilityRequirement true true true = (true, true) := by decide
example : eventSiteFacilityRequirement true true false = (true, false) := by decide
example : eventSiteFacilityRequirement false true true = (false, false) := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市城市市容和环境卫生管理条例»
