import Std

/-
《北京市外商投资条例》 · 2024年5月31日通过，2024年7月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
-/

namespace LocalLaw.«北京市».«外商投资»

/- 原文
第四条　本市依法实行外商投资准入前国民待遇加负面清单管理制度。

外商投资准入负面清单规定禁止投资的领域，外国投资者不得投资；负面清单规定限制投资的领域，外国投资者进行投资，应当符合负面清单规定的限制性准入特别管理措施。

外商投资准入负面清单规定禁止投资和限制投资以外的领域，按照内外资一致的原则实施管理。
-/

-- 仅判断外国投资者的负面清单准入要求。其他法定要求另行判断。
inductive EntryCategory where
  | prohibited | restricted | outsideList

@[reducible]
def passesNegativeList (category : EntryCategory) (meetsSpecialMeasures : Bool) : Prop :=
  match category with
  | .prohibited => False
  | .restricted => meetsSpecialMeasures = true
  | .outsideList => True

theorem restrictedEntryNeedsSpecialMeasures {compliant : Bool}
    (h : passesNegativeList .restricted compliant) : compliant = true := h

example : passesNegativeList .restricted true := by decide
example : ¬ passesNegativeList .restricted false := by decide
example : ¬ passesNegativeList .prohibited true := by decide
example : passesNegativeList .outsideList false := by decide

/- 原文
第九条　本市制定与外商投资有关的地方性法规、规章、规范性文件，应当根据实际情况，采取书面、网上征求意见或者召开座谈会、论证会、听证会等多种形式，听取外商投资企业和有关商会、协会等方面的意见和建议；对反映集中或者涉及外商投资企业重大权利义务问题的意见建议，征求意见的单位应当通过适当方式反馈采纳的情况。

与外商投资有关的规范性文件应当依法及时公布，未经公布的不得作为行政管理依据。与外商投资企业生产经营活动密切相关的规范性文件，应当结合实际，合理确定公布到施行之间的时间。

制定机关公布与外商投资有关的地方性法规、规章、规范性文件应当进行解读，并根据需要公布实施指引或者案例指引。
-/

-- 限于本市制定与外商投资有关的地方性法规、规章和规范性文件时收到的意见建议。
@[reducible]
def adoptionFeedbackRequired (widelyRaised majorRightsOrDuties : Bool) : Prop :=
  widelyRaised = true ∨ majorRightsOrDuties = true

theorem eitherKindOfCommentRequiresFeedback (widelyRaised : Bool) :
    adoptionFeedbackRequired widelyRaised true := Or.inr rfl

example : adoptionFeedbackRequired true false := by decide
example : adoptionFeedbackRequired false true := by decide
example : ¬ adoptionFeedbackRequired false false := by decide

/- 原文
第四十条　本市依法实施外商投资安全审查制度。实施投资前，外国投资者或者境内相关当事人应当按照规定的主动申报范围向国家有关部门申报。市发展改革部门会同有关部门配合开展安全审查工作。
-/

-- 限于本市外商投资及外国投资者或者境内相关当事人。范围由相关规定确定。
@[reducible]
def meetsAdvanceFilingDuty (withinRequiredScope filedBeforeWithNationalAuthority : Bool) : Prop :=
  withinRequiredScope = true → filedBeforeWithNationalAuthority = true

theorem preInvestmentFilingForCoveredInvestment {advanceFiling : Bool}
    (h : meetsAdvanceFilingDuty true advanceFiling) : advanceFiling = true := h rfl

example : meetsAdvanceFilingDuty true true := by decide
example : ¬ meetsAdvanceFilingDuty true false := by decide
example : meetsAdvanceFilingDuty false false := by decide

/- 原文
第四十三条　香港特别行政区、澳门特别行政区、台湾地区投资者以及定居在国外的中国公民在本市投资的，参照本条例执行；法律、行政法规或者国务院有规定的，从其规定。
-/

-- 限于在本市投资。covered 表示港澳台投资者或定居国外的中国公民。
@[reducible]
def appliesByReference (covered specialProvision : Bool) : Prop :=
  covered = true ∧ specialProvision = false

theorem higherRuleControlsCoveredInvestors (covered : Bool) :
    ¬ appliesByReference covered true := by
  simp [appliesByReference]

example : appliesByReference true false := by decide
example : ¬ appliesByReference true true := by decide
example : ¬ appliesByReference false false := by decide

end LocalLaw.«北京市».«外商投资»
