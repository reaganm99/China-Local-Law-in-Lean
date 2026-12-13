import Std

/- 《漳州古城保护条例》
漳州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
-/

namespace LocalLaw.«福建省».«漳州市».«漳州古城保护条例»

/- 原文
第十六条　漳州古城核心保护范围内倡导步行为主的慢行交通，对机动车、非机动车通行进行必要管控，适度禁行或者限行。
-/

/- 古城核心保护范围内慢行交通。核心区倡导步行，对机动车和非机动车实行必要管控，适度采取禁行或限行 -/
inductive TravelMode where
  | pedestrian | motorVehicle | nonMotorVehicle

def walkingEncouraged (inCoreArea : Bool) (mode : TravelMode) : Bool :=
  match mode with
  | .pedestrian => inCoreArea
  | _ => false

def subjectToPassageControl (inCoreArea : Bool) (mode : TravelMode) : Bool :=
  match mode with
  | .motorVehicle | .nonMotorVehicle => inCoreArea
  | .pedestrian => false

inductive PassageMeasure where
  | prohibition | restriction

def measureWithinArticle (inCoreArea necessary proportionate : Bool)
    (mode : TravelMode) (measure : PassageMeasure) : Bool :=
  match measure with
  | .prohibition | .restriction =>
    subjectToPassageControl inCoreArea mode && necessary && proportionate

theorem bothVehicleModesSubjectToControl :
    subjectToPassageControl true .motorVehicle = true ∧
    subjectToPassageControl true .nonMotorVehicle = true := by decide

example : walkingEncouraged true .pedestrian = true := by decide
example : measureWithinArticle true true true .motorVehicle .restriction = true := by decide
example : measureWithinArticle true true false .nonMotorVehicle .prohibition = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州古城保护条例»
