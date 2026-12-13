import Std

/- 《唐山市文明行为促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2021-04-06，施行日 2021-04-06
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市文明行为促进条例»

/- 原文
第二十条　乡（镇）人民政府、街道办事处和居民委员会、村民委员会应当将文明行为促进工作纳入各自工作日程，制定文明行为公约或者文明行为规范，推动基层精神文明建设。
-/

/- 基层主体的工作日程和文明行为规范。乡镇政府、街道办事处、居委会和村委会均应纳入工作日程并制定公约或行为规范。 -/
inductive GrassrootsActor where
  | townshipGovernment | subdistrictOffice | residentsCommittee | villagersCommittee | other

def grassrootsRequirementsMet (actor : GrassrootsActor)
    (onAgenda conventionAdopted codeAdopted : Bool) : Bool :=
  match actor with
  | .townshipGovernment | .subdistrictOffice | .residentsCommittee | .villagersCommittee =>
      onAgenda && (conventionAdopted || codeAdopted)
  | .other => true

theorem adoptingBothDoesNotReplaceAgenda (actor : GrassrootsActor)
    (covered : actor ≠ .other) :
    grassrootsRequirementsMet actor false true true = false := by
  cases actor <;> simp_all [grassrootsRequirementsMet]

example : grassrootsRequirementsMet .villagersCommittee true false true = true := by decide
example : grassrootsRequirementsMet .residentsCommittee true false false = false := by decide

/- 原文
第四十一条　违反本条例规定实施不文明行为的，按照本条例的规定予以处罚；本条例没有明确具体处罚规定，其他法律、法规已有规定的，从其规定。
行政执法部门作出的处罚决定，作为当事人个人信用信息予以记录。
实施本条例规定的不文明行为且拒不执行处罚决定的，有关行政执法部门可以将处罚决定告知违法行为人所在单位或者社区。
-/

/- 处罚依据与告知条件。本条例有具体处罚时优先适用，否则依已有其他法律法规；行政执法处罚决定记入个人信用信息，对规定的不文明行为且拒不执行处罚决定可告知所在单位或社区。 -/
inductive PenaltyBasis where
  | localRegulation | otherLaw
  deriving DecidableEq

def applicablePenaltyBasis (specifiedMisconduct specificLocalPenalty otherRule : Bool) :
    Option PenaltyBasis :=
  if !specifiedMisconduct then none
  else if specificLocalPenalty then some .localRegulation
  else if otherRule then some .otherLaw
  else none

def creditRecordRequired (administrativePenaltyDecision : Bool) : Bool :=
  administrativePenaltyDecision

def mayNotifyEmployerOrCommunity
    (specifiedMisconduct refusesPenaltyDecision : Bool) : Bool :=
  specifiedMisconduct && refusesPenaltyDecision

theorem specificLocalPenaltyTakesPriority (otherRule : Bool) :
    applicablePenaltyBasis true true otherRule = some .localRegulation := rfl

example : applicablePenaltyBasis true false true = some .otherLaw := by decide
example : applicablePenaltyBasis true false false = none := by decide
example : mayNotifyEmployerOrCommunity true true = true := by decide
example : mayNotifyEmployerOrCommunity true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市文明行为促进条例»
