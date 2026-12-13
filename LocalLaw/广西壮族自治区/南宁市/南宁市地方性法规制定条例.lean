import Std

/- 《南宁市地方性法规制定条例》
南宁市人民代表大会 · 索引公布日 2026-04-03，施行日 2026-04-03
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市地方性法规制定条例»

/- 原文
第五条　立法经费列入市本级预算。
-/

/- 立法经费的预算层级。检查预算编列事项是否为立法经费，并且预算层级是否为市本级。 -/
inductive BudgetItem where
  | legislativeExpenses | other

inductive BudgetLevel where
  | municipal | districtOrCounty | other

def providesRequiredLegislativeFunding (level : BudgetLevel) (item : BudgetItem) : Bool :=
  match level, item with
  | .municipal, .legislativeExpenses => true
  | _, _ => false

theorem municipalBudgetEntryMustCoverLegislativeExpenses :
    providesRequiredLegislativeFunding .municipal .other = false := rfl

example : providesRequiredLegislativeFunding .municipal .legislativeExpenses = true := rfl
example : providesRequiredLegislativeFunding .districtOrCounty .legislativeExpenses =
    false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市地方性法规制定条例»
