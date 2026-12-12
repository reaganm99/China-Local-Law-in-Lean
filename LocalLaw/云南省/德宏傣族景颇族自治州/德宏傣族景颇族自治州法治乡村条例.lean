import Std

/- 《德宏傣族景颇族自治州法治乡村条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2025-11-29，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0717a494400d
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州法治乡村条例»

/- 原文
第十一条　村规民约应当在通过后10日内报乡（镇）人民政府备案。村规民约不符合本条例第九条规定的，乡（镇）人民政府应当在其备案后的30日内责令改正。
村民委员会应当及时以张榜、印发、微信、短信等方式公布村规民约，开展经常性宣传教育，促进村规民约的遵守和落实。
-/

/- 第一款备案及责令改正期限。通过后十日内报乡镇政府备案，不符合第九条的在备案后三十日内责令改正。 -/
def villageRulesDeadlinesMet (conformsToArticleNine : Bool)
    (daysToFiling : Nat) (daysFromFilingToCorrectionOrder : Option Nat) : Prop :=
  daysToFiling ≤ 10 ∧
    (conformsToArticleNine = true ∨
      match daysFromFilingToCorrectionOrder with
      | some days => days ≤ 30
      | none => False)

theorem nonconformingVillageRulesDeadlines (filingDays orderDays : Nat) :
    villageRulesDeadlinesMet false filingDays (some orderDays) ↔
      filingDays ≤ 10 ∧ orderDays ≤ 30 := by
  simp [villageRulesDeadlinesMet]

example : villageRulesDeadlinesMet false 10 (some 30) := by unfold villageRulesDeadlinesMet; decide
example : ¬ villageRulesDeadlinesMet false 10 (some 31) := by unfold villageRulesDeadlinesMet; decide
example : ¬ villageRulesDeadlinesMet true 11 none := by unfold villageRulesDeadlinesMet; decide

/- 原文
第十九条　自治州各级人民政府和有关部门不得随意增加村级组织工作负担。对村民委员会协助政府开展工作的，应当提供必要的经费和条件；依法委托村民委员会开展相关工作的，应当提供必要的经费保障；符合政府购买服务相关规定的，可以依法向村民委员会购买服务。
-/

/- 协助及依法委托工作所需保障。村民委员会协助政府开展工作时须获得必要经费和条件，依法受委托工作时须获得必要经费保障。 -/
def villageWorkSupportMet (assists lawfullyCommissioned assistanceFunds
    assistanceConditions commissionedFunds : Bool) : Prop :=
  (assists = true → assistanceFunds = true ∧ assistanceConditions = true) ∧
    (lawfullyCommissioned = true → commissionedFunds = true)

theorem combinedVillageWorkSupport (assistanceFunds assistanceConditions commissionedFunds : Bool) :
    villageWorkSupportMet true true assistanceFunds assistanceConditions commissionedFunds ↔
      (assistanceFunds = true ∧ assistanceConditions = true) ∧ commissionedFunds = true := by
  simp [villageWorkSupportMet]

example : villageWorkSupportMet true true true true true := by unfold villageWorkSupportMet; decide
example : ¬ villageWorkSupportMet true false true false false := by unfold villageWorkSupportMet; decide
example : villageWorkSupportMet false true false false true := by unfold villageWorkSupportMet; decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州法治乡村条例»
