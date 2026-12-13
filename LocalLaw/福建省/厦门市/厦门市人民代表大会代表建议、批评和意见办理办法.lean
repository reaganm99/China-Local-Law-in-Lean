import Std

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
厦门市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-08-04
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市人民代表大会代表建议、批评和意见办理办法»

/- 原文
第二十三条　承办单位对于内容相同的代表建议、批评和意见，经市人大常委会代表工作机构同意，可以合并办理，但应当分别答复每位代表。
-/

/- 相同内容的代表建议、批评和意见。内容相同且经代表工作机构同意可以合并办理，合并办理时仍逐一答复 -/
def MayConsolidate (sameContent approved : Bool) : Prop :=
  sameContent = true ∧ approved = true

def RequiresIndividualReplies (consolidated : Bool) : Prop :=
  consolidated = true

theorem sameContentMayBeConsolidated (sameContent approved consolidated : Bool)
    (same : sameContent = true) (consent : approved = true) :
    MayConsolidate sameContent approved ∧
      (consolidated = true → RequiresIndividualReplies consolidated) := by
  exact ⟨⟨same, consent⟩, fun merged => merged⟩

example : MayConsolidate true true ∧ RequiresIndividualReplies true := by
  unfold MayConsolidate RequiresIndividualReplies
  decide

example : ¬ MayConsolidate true false := by
  unfold MayConsolidate
  decide

end LocalLaw.«福建省».«厦门市».«厦门市人民代表大会代表建议、批评和意见办理办法»


/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
厦门市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-08-04
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市人民代表大会代表建议、批评和意见办理办法».Extra4

/- 原文
第四条　代表提出建议、批评和意见，是代表依法执行代表职务，参加管理国家事务、经济文化事业和社会事务的一项重要工作。
认真研究办理代表建议、批评和意见并负责答复，是有关机关、组织的法定职责，是加强同人大代表、人民群众联系的重要方式，是为人民服务、对人民负责、受人民监督的重要体现。
-/

/- 代表及有关机关、组织。提出代表建议、批评和意见属于依法执行代表职务的工作，有关机关、组织负有认真研究办理和答复的法定职责 -/
inductive RepresentativeActivity where
  | suggestion
  | criticism
  | opinion
  | other

def isRepresentativeWorkUnderArticle (activity : RepresentativeActivity) (byRepresentative : Bool) : Bool :=
  match activity with
  | .suggestion | .criticism | .opinion => byRepresentative
  | .other => false

def handlingDutyApplies (representativeSubmission relevantOrganOrOrganization : Bool) : Bool :=
  representativeSubmission && relevantOrganOrOrganization

def handlingDutyFulfilled (carefullyStudiedAndHandled replied : Bool) : Bool :=
  carefullyStudiedAndHandled && replied

theorem reply_without_study_insufficient : handlingDutyApplies true true = true ∧ handlingDutyFulfilled false true = false := by decide

example : isRepresentativeWorkUnderArticle .criticism true = true ∧ handlingDutyFulfilled true true = true := by decide
example : isRepresentativeWorkUnderArticle .opinion false = false ∧ handlingDutyApplies true false = false ∧ handlingDutyFulfilled true false = false := by decide

/- 原文
第八条　代表提出建议、批评和意见以及参加建议、批评和意见办理工作的情况，记入代表履职档案。
-/

/- 代表履职档案。提出建议、批评和意见及参加相关办理工作的情况分别属于履职记录范围 -/
def performanceEntries (submitted participatedInHandling : Bool) : List String :=
  (if submitted then ["提出代表建议、批评或意见"] else []) ++
  (if participatedInHandling then ["参加相关办理工作"] else [])

theorem participation_recorded_without_submission :
    performanceEntries false true = ["参加相关办理工作"] := by decide

example : performanceEntries true true = ["提出代表建议、批评或意见", "参加相关办理工作"] := by decide
example : performanceEntries false false = [] := by decide

end LocalLaw.«福建省».«厦门市».«厦门市人民代表大会代表建议、批评和意见办理办法».Extra4
