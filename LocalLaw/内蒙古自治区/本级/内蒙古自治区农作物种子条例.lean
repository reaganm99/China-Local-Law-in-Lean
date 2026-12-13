import Std

/- 《内蒙古自治区农作物种子条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农作物种子条例»

/- 原文
第二十六条　专业合作组织或者个人从事以营利为目的的代购、团购、统一供种等活动，应当依法办理农作物种子生产经营许可证或者经营备案。
-/

/- 经营许可或备案的适用。专业合作组织或个人以营利为目的从事代购、团购、统一供种等活动，应当依法办理许可或备案。 -/
def commercialServiceMeetsRule
    (coveredActor forProfit coveredActivity licensed filed : Bool) : Bool :=
  !(coveredActor && forProfit && coveredActivity) || licensed || filed

theorem commercialServiceAllowsEitherRoute (licensed filed : Bool) :
    commercialServiceMeetsRule true true true licensed filed = (licensed || filed) := by
  rfl

example : commercialServiceMeetsRule true true true true false = true := by decide
example : commercialServiceMeetsRule true true true false true = true := by decide
example : commercialServiceMeetsRule true true true false false = false := by decide
example : commercialServiceMeetsRule true false true false false = true := by decide

/- 原文
第三十一条　种子生产经营者不得故意关闭经营场所躲避执法检查，不得拒绝、阻挠执法人员检查生产经营场所，不得故意隐瞒或者拒绝提供种子生产经营信息。
-/

/- 生产经营者配合行政检查。禁止故意闭店躲避执法检查、拒绝阻挠检查，以及故意隐瞒或拒绝提供生产经营信息。 -/
def inspectionActProhibited
    (operator deliberateClosure refusalOrObstruction concealmentOrRefusal : Bool) : Bool :=
  operator && (deliberateClosure || refusalOrObstruction || concealmentOrRefusal)

theorem inspectionProhibitionTriggeredByAnyAct
    (closure obstruction information : Bool) :
    inspectionActProhibited true closure obstruction information = true ↔
      closure = true ∨ obstruction = true ∨ information = true := by
  cases closure <;> cases obstruction <;> cases information <;>
    simp [inspectionActProhibited]

example : inspectionActProhibited true false true false = true := by decide
example : inspectionActProhibited true false false true = true := by decide
example : inspectionActProhibited true false false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农作物种子条例»
