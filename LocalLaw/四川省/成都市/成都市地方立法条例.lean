import Std

/- 《成都市地方立法条例》
成都市人民代表大会 · 索引公布日 2024-04-17，施行日 2024-04-17
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
-/

namespace LocalLaw.«四川省».«成都市».«成都市地方立法条例»

/- 原文
第七十一条　常务委员会办公厅加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
-/

/- 常委会办公厅的立法宣传责任。办公厅以多种形式发布信息介绍情况回应关切 -/
def legislativeCommunicationComplete (informationPublished situationExplained concernsAnswered : Bool) : Bool :=
  informationPublished && situationExplained && concernsAnswered

theorem legislativeCommunicationDuty :
    legislativeCommunicationComplete true true true = true := by decide

example : legislativeCommunicationComplete true true true = true := by decide
example : legislativeCommunicationComplete true true false = false := by decide

/- 原文
第七十二条　法规的名称为条例、规定、实施办法、决定等。
-/

/- 地方性法规的列举称谓。名称可为条例、规定、实施办法或决定等 -/
inductive LegislativeName where
  | ordinance | provision | implementingMeasure | decision | unlisted

def explicitlyListedLegislativeName : LegislativeName → Bool
  | .unlisted => false
  | _ => true

theorem localRegulationListedNames :
    explicitlyListedLegislativeName .ordinance = true ∧ explicitlyListedLegislativeName .decision = true := by decide

example : explicitlyListedLegislativeName .implementingMeasure = true := by decide
example : explicitlyListedLegislativeName .unlisted = false := by decide

/- 原文
第七十六条　本条例中十日以内期限的规定是指工作日，不含法定节假日。
-/

/- 短期法定期限的工作日规则。本条例规定的10日以内期限为工作日，法定节假日不计入 -/
def legislationDeadlineUsesWorkingDays (prescribedDays : Nat) : Bool :=
  decide (prescribedDays ≤ 10)

theorem legislationDeadlineWorkingDayBoundary :
    legislationDeadlineUsesWorkingDays 10 = true ∧ legislationDeadlineUsesWorkingDays 11 = false := by decide

example : legislationDeadlineUsesWorkingDays 1 = true := by decide
example : legislationDeadlineUsesWorkingDays 12 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市地方立法条例»
