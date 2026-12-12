import Std

/-!
《乐山市海绵城市建设管理条例》 · 2025年4月28日通过，2025年5月28日四川省人大常委会批准，2025年5月30日公布
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212

第16条　海绵城市建设内容纳入建设工程竣工验收范围，未验收或验收不合格的不得交付使用。工程竣工验收合格后，建设单位应向城市建设档案管理机构移交符合规定的档案资料。

验收状态由外部核定。档案移交义务以工程竣工验收合格为触发条件。
-/

namespace LocalLaw.«四川省».«乐山市».«海绵城市建设管理»

/- 原文 · 第十六条（全文）
第十六条　海绵城市建设内容纳入建设工程竣工验收范围，未经验收或者验收不合格的，不得交付使用。
建设单位应当在工程竣工验收合格后，向城市建设档案管理机构移交符合规定的海绵城市建设工程档案资料。
-/
inductive Acceptance where
  | pending
  | failed
  | passed
  deriving DecidableEq

def meetsArticleDeliveryCondition (includedInAcceptance : Bool) (result : Acceptance) : Prop :=
  includedInAcceptance = true ∧ result = .passed

def mustTransferArchives (completionAcceptance : Acceptance) : Prop :=
  completionAcceptance = .passed

theorem delivery_requires_inclusion_and_passed_acceptance (includedInAcceptance : Bool)
    (result : Acceptance) (h : meetsArticleDeliveryCondition includedInAcceptance result) :
    includedInAcceptance = true ∧ result = .passed := h

example : meetsArticleDeliveryCondition true .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition false .passed := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .pending := by unfold meetsArticleDeliveryCondition; decide
example : ¬ meetsArticleDeliveryCondition true .failed := by unfold meetsArticleDeliveryCondition; decide
example : mustTransferArchives .passed := by unfold mustTransferArchives; decide
example : ¬ mustTransferArchives .pending := by unfold mustTransferArchives; decide

end LocalLaw.«四川省».«乐山市».«海绵城市建设管理»
