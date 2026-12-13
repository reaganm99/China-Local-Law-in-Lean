import Std

/- 《安阳市城市市容和环境卫生管理条例》
安阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市城市市容和环境卫生管理条例»

/- 原文
第三十条　环境卫生专业单位应当合法经营、文明服务，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、垃圾处置、灭害消毒等工作，不得擅自停业、歇业。
-/

/- 环境卫生专业单位的经营、服务、工作标准和连续经营义务。同时检查合法经营、文明服务、两项标准、按时完成工作和未擅自停业歇业。 -/
def sanitationUnitComplies
    (lawfulOperation civilizedService cityAppearanceStandard sanitationQualityStandard
      workFinishedOnTime unauthorizedSuspension : Bool) : Bool :=
  lawfulOperation && civilizedService && cityAppearanceStandard &&
    sanitationQualityStandard && workFinishedOnTime && !unauthorizedSuspension

theorem unauthorizedSuspensionFails (lawfulOperation civilizedService cityAppearanceStandard
    sanitationQualityStandard workFinishedOnTime : Bool) :
    sanitationUnitComplies lawfulOperation civilizedService cityAppearanceStandard
      sanitationQualityStandard workFinishedOnTime true = false := by
  simp [sanitationUnitComplies]

example : sanitationUnitComplies true true true true true false = true := rfl
example : sanitationUnitComplies true true true true false false = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市城市市容和环境卫生管理条例»
