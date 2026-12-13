import Std

/- 《山西省人工影响天气管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-11-22，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
-/

namespace LocalLaw.«山西省».«本级».«山西省人工影响天气管理条例»

/- 原文
第四条　县级以上气象主管机构在同级人民政府的领导和协调下，负责组织实施和指导管理本行政区域内的人工影响天气工作。
县级以上人民政府发展改革、科学技术、工业和信息化、公安、财政、自然资源、生态环境、交通运输、水行政、农业农村、应急管理、广播电视、林业和草原等部门以及通信、民航和飞行管制部门，按照各自职责做好人工影响天气相关工作。
-/

/- 第一款气象主管机构及同级人民政府的行政分工。县级以上气象主管机构在本行政区域内承担组织实施和指导管理职责，由同级人民政府领导和协调 -/
inductive WeatherAuthority where
  | meteorologicalAgency
  | government
  deriving DecidableEq

def assignmentsMeetArticle4
    (atLeastCounty inJurisdiction sameLevel : Bool)
    (organizer supervisor : WeatherAuthority) : Bool :=
  if atLeastCounty && inJurisdiction then
    sameLevel && decide (organizer = .meteorologicalAgency) &&
      decide (supervisor = .government)
  else true

theorem exchangingLocalRolesFails (sameLevel : Bool) :
    assignmentsMeetArticle4 true true sameLevel .government .meteorologicalAgency =
      false := by
  cases sameLevel <;> rfl

example : assignmentsMeetArticle4 true true true .meteorologicalAgency .government =
    true := rfl
example : assignmentsMeetArticle4 true true false .meteorologicalAgency .government =
    false := rfl

/- 原文
第十七条　实施人工影响天气作业，作业地的气象主管机构应当根据具体情况提前公告，其内容包括作业起止时间、作业区域、作业设备类型、发现故障弹药的处理方式、意外事故的报告方式等。
实施人工影响天气作业前，作业地的公安机关应当做好安全保卫工作，公安机关交通管理部门应当做好道路交通安全管理工作。
-/

/- 第一款作业地气象主管机构的提前公告义务。依据具体情况在实施作业前发布公告，本模型检查公告的提前性及是否列明起止时间和区域 -/
def noticeMeetsTimingAndLocationCheck
    (noticeTime startTime : Nat) (statesInterval statesRegion : Bool) : Bool :=
  decide (noticeTime < startTime) && statesInterval && statesRegion

theorem lateNoticeFailsTimingCheck (noticeTime startTime : Nat)
    (h : startTime ≤ noticeTime) :
    noticeMeetsTimingAndLocationCheck noticeTime startTime true true = false := by
  have noAdvance := Nat.not_lt.mpr h
  simp [noticeMeetsTimingAndLocationCheck, noAdvance]

example : noticeMeetsTimingAndLocationCheck 1 2 true true = true := rfl
example : noticeMeetsTimingAndLocationCheck 1 2 true false = false := rfl
example : noticeMeetsTimingAndLocationCheck 2 2 true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省人工影响天气管理条例»
