import Std

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
按索引 2025-08-20 公布版本，2025-08-20 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«河源市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«河源市».«草案征求意见»


/- 《河源市制定地方性法规条例》
河源市人民代表大会 · 索引公布日 2025-08-20，施行日 2025-08-20
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
-/

namespace LocalLaw.«广东省».«河源市».«河源市制定地方性法规条例».Extra43

/- 原文
第四十三条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见。由常务委员会会议对法规草案的必要性、可行性、合法性、法规案主要问题等进行初步审议。
-/

/- 第一次审议地方性法规案的常务委员会会议。全体会议听取提案说明及专门委员会审议意见或工作机构初步审查意见，常务委员会会议初步审议草案必要性、可行性、合法性和主要问题等。 -/
structure FirstReview where
  proposerExplanation : Bool
  specialCommitteeOpinion : Bool
  workingBodyPreliminaryOpinion : Bool
  necessity : Bool
  feasibility : Bool
  legality : Bool
  mainIssues : Bool

def FirstReview.coversListedRequirements (review : FirstReview) : Bool :=
  review.proposerExplanation &&
    (review.specialCommitteeOpinion || review.workingBodyPreliminaryOpinion) &&
    review.necessity && review.feasibility && review.legality && review.mainIssues

theorem firstReviewWithEitherOpinion (committee workingBody : Bool) :
    (FirstReview.mk true committee workingBody true true true true).coversListedRequirements =
      (committee || workingBody) := by
  cases committee <;> cases workingBody <;> rfl

example :
    (FirstReview.mk true false true true true true true).coversListedRequirements = true := rfl

example :
    (FirstReview.mk true false false true true true true).coversListedRequirements = false := rfl

example :
    (FirstReview.mk true true false true true false true).coversListedRequirements = false := rfl

end LocalLaw.«广东省».«河源市».«河源市制定地方性法规条例».Extra43
