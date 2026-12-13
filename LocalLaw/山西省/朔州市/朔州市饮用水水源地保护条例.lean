import Std

/- 《朔州市饮用水水源地保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市饮用水水源地保护条例»

/- 原文
第十一条　任何单位和个人都有保护饮用水水源地的义务，有权对污染和破坏饮用水水源地的行为进行举报。
生态环境主管部门、水行政主管部门等相关部门应当根据各自职责负责受理举报并及时处理，对举报人的信息应当予以保密。
对在饮用水水源地保护工作中做出显著成绩的单位和个人，县级以上人民政府应当给予表彰和奖励。
-/

/- 依职责受理举报。主管部门对职责范围内举报应受理、及时处理并保护举报人信息 -/
def reportHandled (assigned accepted timely confidential : Bool) : Bool :=
  !assigned || (accepted && timely && confidential)

theorem assignedReportingNeedsConfidentiality (accepted timely : Bool) :
    reportHandled true accepted timely false = false := by
  cases accepted <;> cases timely <;> decide

example : reportHandled true true true true = true := by decide
example : reportHandled true true false true = false := by decide

/- 原文
第十七条　饮用水水源地地下水开采，实行区域限制许可制度。
市、县（市、区）人民政府水行政主管部门制定本行政区域内的饮用水水源地地下水开采控制指标，对饮用水水源地地下水开采实行指标控制管理。
-/

/- 水源地地下水开采。区域限制许可与本行政区域控制指标共同约束地下水开采 -/
def groundwaterExtractionAllowed (regionalPermit : Bool) (volume quota : Nat) : Bool :=
  regionalPermit && decide (volume ≤ quota)

theorem regionalPermitStillNeedsQuota (volume quota : Nat)
    (exceeds : ¬ volume ≤ quota) :
    groundwaterExtractionAllowed true volume quota = false := by
  simp [groundwaterExtractionAllowed, exceeds]

example : groundwaterExtractionAllowed true 10 10 = true := by decide
example : groundwaterExtractionAllowed true 11 10 = false := by decide
example : groundwaterExtractionAllowed false 9 10 = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市饮用水水源地保护条例»
