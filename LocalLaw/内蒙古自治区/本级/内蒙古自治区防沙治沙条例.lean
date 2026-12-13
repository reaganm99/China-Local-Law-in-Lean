import Std

/- 《内蒙古自治区防沙治沙条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区防沙治沙条例»

/- 原文
第十六条　各级气象主管机构应当组织对气象干旱和沙尘暴天气进行监测、预报，发现气象干旱或者沙尘暴天气征兆时，应当及时报告当地人民政府。收到报告的人民政府应当采取预防措施，必要时公布灾情预报，并组织林业草原、农牧等有关部门采取应急措施，避免或者减轻风沙危害。
-/

/- 气象征兆报告及地方政府响应。发现气象干旱或沙尘暴征兆须及时报告。地方政府收到报告须采取预防措施并组织应急措施，必要时公布灾情预报。 -/
def timelyReportRequired (droughtSign sandstormSign : Bool) : Bool :=
  droughtSign || sandstormSign

def governmentResponse (received necessary prevention emergency publication : Bool) : Bool :=
  !received || (prevention && emergency && (!necessary || publication))

theorem responseWithoutPublication (necessary prevention emergency : Bool) :
    governmentResponse true necessary prevention emergency false =
      (prevention && emergency && !necessary) := by
  cases necessary <;> cases prevention <;> cases emergency <;> rfl

example : timelyReportRequired false true = true ∧
    governmentResponse true false true true false = true := by decide

example : governmentResponse true true true true false = false := by decide

/- 原文
第四十七条　在沙化土地范围内从事种植、养殖、畜牧、旅游、风电、光伏等生产经营活动，应当采取措施最大程度减轻对荒漠生态系统的不利影响。
-/

/- 沙化土地内生产经营的生态影响。在沙化土地范围内开展种植、养殖、畜牧、旅游、风电、光伏等生产经营活动，应采取措施最大程度减轻对荒漠生态系统的不利影响。 -/
def mitigationSatisfied (sandyLand business measures maximalMitigation : Bool) : Bool :=
  !(sandyLand && business) || (measures && maximalMitigation)

theorem insufficientMitigationFails :
    mitigationSatisfied true true true false = false := rfl

example : mitigationSatisfied true true true true = true := by decide

example : mitigationSatisfied true true false true = false := by decide

example : mitigationSatisfied false true false false = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区防沙治沙条例»
