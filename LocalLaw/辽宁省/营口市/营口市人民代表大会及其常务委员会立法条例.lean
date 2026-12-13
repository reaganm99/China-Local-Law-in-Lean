import Std

/- 《营口市人民代表大会及其常务委员会立法条例》
营口市人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-08-15
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市人民代表大会及其常务委员会立法条例»

/- 原文
第十二条　除依法应当由市人民代表大会制定地方性法规以外的事项，常务委员会可以制定地方性法规。市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 常务委员会部分补充或修改市人民代表大会制定的地方性法规。市人民代表大会闭会、变动的部分性及其与基本原则的关系均由外部认定 -/
def partialAmendmentBranch (inRecess cityAssemblyEnacted isPartial conflictsWithPrinciples : Prop) :
    Prop :=
  inRecess ∧ cityAssemblyEnacted ∧ isPartial ∧ ¬ conflictsWithPrinciples

theorem recessDoesNotPermitPrincipleConflict {r a p c : Prop} (conflict : c) :
    ¬ partialAmendmentBranch r a p c :=
  fun allowed => allowed.2.2.2 conflict

example : partialAmendmentBranch True True True False := ⟨trivial, trivial, trivial, id⟩
example : ¬ partialAmendmentBranch True True True True :=
  recessDoesNotPermitPrincipleConflict trivial

/- 原文
第七十二条　交付市人民代表大会及常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 市人民代表大会全体会议表决未获通过的法规案再次提出。全体会议表决结果、提案人的判断及重新提出程序是否符合规定由外部认定，路由仅记录提交审议的机关 -/
inductive ReviewBody where
  | assembly
  | standingCommittee

def returnedAssemblyBill (failedInAssembly sponsorConsidersNecessary procedureFollowed : Prop)
    (destination : ReviewBody) : Prop :=
  failedInAssembly ∧ sponsorConsidersNecessary ∧ procedureFollowed ∧ destination = .assembly

theorem returnedAssemblyBillGoesToAssembly {f n p : Prop} {destination : ReviewBody}
    (route : returnedAssemblyBill f n p destination) : destination = .assembly :=
  route.2.2.2

example : returnedAssemblyBill True True True .assembly := ⟨trivial, trivial, trivial, rfl⟩
example : ¬ returnedAssemblyBill True True True .standingCommittee := by
  intro route
  cases returnedAssemblyBillGoesToAssembly route

end LocalLaw.«辽宁省».«营口市».«营口市人民代表大会及其常务委员会立法条例»


/- 《营口市人民代表大会及其常务委员会立法条例》
营口市人民代表大会常务委员会 · 索引公布日 2024-08-15，施行日 2024-08-15
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市人民代表大会及其常务委员会立法条例».Extra65

/- 原文
第六十五条　列入常务委员会会议议程的地方性法规解释草案，由法制委员会在全体会议上作地方性法规解释的说明，由分组会议对地方性法规解释草案进行审议。
-/

/- 全文。草案列入常委会议程后须由法制委员会在全体会议作说明并在分组会议审议。 -/
def interpretationDraftProcedure65 (localInterpretationDraft onAgenda legalCommitteeExplains plenary groupDeliberation : Bool) : Bool := localInterpretationDraft && onAgenda && legalCommitteeExplains && plenary && groupDeliberation
theorem interpretationDraftProcedure65Positive : interpretationDraftProcedure65 true true true true true = true := rfl
example : interpretationDraftProcedure65 true true true true true = true := rfl
example : interpretationDraftProcedure65 true true true false true = false := rfl

end LocalLaw.«辽宁省».«营口市».«营口市人民代表大会及其常务委员会立法条例».Extra65
