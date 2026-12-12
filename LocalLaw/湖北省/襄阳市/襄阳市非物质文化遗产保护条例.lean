import Std

/-
《襄阳市非物质文化遗产保护条例》 · 2021年10月21日襄阳市人大常委会通过，2021年11月26日湖北省人大常委会批准，2021年12月20日公布，2022年5月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
-/

/- 原文 · 第九条
第九条　对列入国家、省、市、县级非物质文化遗产代表性项目名录的项目，制定并落实项目保护专项规划，实行分级保护：
（一）对国家级、省级非物质文化遗产代表性项目实行重点保护，设立专题展示场所或者博物馆，为代表性传承人设立工作室，并对其授徒传艺给予补贴。
（二）对市级、县级非物质文化遗产代表性项目，设立综合性或专题类展示场馆，为代表性传承人开展传承、展示活动提供便利条件。
-/

namespace LocalLaw.«湖北省».«襄阳市».«非物质文化遗产保护»

/- 输入为已经列入代表性项目名录的项目级别。展示场所、博物馆与场馆
   分别按条文第（一）项和第（二）项的要求表示。 -/
inductive Level where
  | national | provincial | municipal | county

structure Measures where
  formulateAndImplementProjectPlan : Bool
  provideSpecialVenueOrMuseum : Bool
  establishStudio : Bool
  subsidizeApprenticeTraining : Bool
  provideGeneralOrSpecialVenue : Bool
  facilitateTransmissionAndDisplay : Bool

def requiredMeasures : Level → Measures
  | .national | .provincial => ⟨true, true, true, true, false, false⟩
  | .municipal | .county => ⟨true, false, false, false, true, true⟩

theorem protectionByLevel (level : Level) :
    (requiredMeasures level).formulateAndImplementProjectPlan = true ∧
      (match level with
      | .national | .provincial =>
        (requiredMeasures level).provideSpecialVenueOrMuseum = true ∧
        (requiredMeasures level).establishStudio = true ∧
        (requiredMeasures level).subsidizeApprenticeTraining = true
      | .municipal | .county =>
        (requiredMeasures level).provideGeneralOrSpecialVenue = true ∧
        (requiredMeasures level).facilitateTransmissionAndDisplay = true) := by
  cases level <;> decide

example : (requiredMeasures .provincial).establishStudio = true := by decide
example : (requiredMeasures .municipal).establishStudio = false := by decide
example : (requiredMeasures .county).facilitateTransmissionAndDisplay = true := by decide

end LocalLaw.«湖北省».«襄阳市».«非物质文化遗产保护»
