import Std

/- 《景德镇市高岭-瑶里风景名胜区条例》
景德镇市人民代表大会常务委员会 · 索引公布日 2019-08-21，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市高岭-瑶里风景名胜区条例»

/- 原文
第五条　景德镇市高岭-瑶里风景名胜区管理委员会（以下简称风景名胜区管委会）为市人民政府的派出机构，负责风景名胜区的保护、利用和统一管理工作。
-/

/- 管委会的机构性质与职责。管委会为市政府派出机构，承担保护、利用和统一管理职责。 -/
def committeeMandate (municipalDispatchedBody protectionUseUnifiedManagement : Bool) : Bool :=
  municipalDispatchedBody && protectionUseUnifiedManagement

theorem committeeMandateRequiresBoth (municipalDispatchedBody protectionUseUnifiedManagement : Bool)
    (h : committeeMandate municipalDispatchedBody protectionUseUnifiedManagement = true) : municipalDispatchedBody = true ∧ protectionUseUnifiedManagement = true := by
  exact Bool.and_eq_true_iff.mp h

example : committeeMandate true true = true := by decide
example : committeeMandate true false = false := by decide

/- 原文
第三十五条　风景名胜区的门票收入和风景名胜资源有偿使用费，实行收支两条线管理。
风景名胜区的门票收入和风景名胜资源有偿使用费，应当专门用于风景名胜资源的保护和管理以及风景名胜区内财产的所有权人、使用权人损失的补偿。
-/

/- 景区两类收入管理。门票收入和资源有偿使用费实行收支两条线管理，并专用于条文规定的管理、保护和损失补偿。 -/
def scenicRevenueControls (separateReceiptsAndSpending earmarkedUses : Bool) : Bool :=
  separateReceiptsAndSpending && earmarkedUses

theorem scenicRevenueControlsRequiresBoth (separateReceiptsAndSpending earmarkedUses : Bool)
    (h : scenicRevenueControls separateReceiptsAndSpending earmarkedUses = true) : separateReceiptsAndSpending = true ∧ earmarkedUses = true := by
  exact Bool.and_eq_true_iff.mp h

example : scenicRevenueControls true true = true := by decide
example : scenicRevenueControls true false = false := by decide

/- 原文
第四十条　违反本条例第十四条第二款、第三款规定的，由有关主管部门按照《中华人民共和国森林法》《江西省古树名木保护条例》等相关法律、法规的规定进行处罚。
-/

/- 处罚机关与依据。违反第十四条第二款或第三款时，由有关主管部门按条文援引的相关法律法规处罚。 -/
inductive ScenicPenaltyReferral where
  | applies
  | outsideClause
  deriving DecidableEq

def competentAuthorityPenalty (violatesArticle14Paragraph2Or3 : Bool) : ScenicPenaltyReferral :=
  if violatesArticle14Paragraph2Or3 then .applies else .outsideClause

theorem competentAuthorityPenaltyWhenTriggered : competentAuthorityPenalty true = .applies := rfl

example : competentAuthorityPenalty true = .applies := by decide
example : competentAuthorityPenalty false = .outsideClause := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市高岭-瑶里风景名胜区条例»
