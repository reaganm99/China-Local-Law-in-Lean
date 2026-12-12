import Std

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-03-31，施行日 2016-03-31
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第十二条　县级以上人民代表大会会议期间，十分之一以上代表书面联名，可以向本级人民代表大会提议组织特定问题的调查委员会，由主席团提请全体会议决定。
-/

/- 提议组织特定问题调查委员会。县级以上人民代表大会会议期间，至少十分之一的代表可以书面联名向本级人民代表大会提议组织特定问题调查委员会。 -/
def canProposeInvestigationCommittee
    (atLeastCounty duringMeeting inWriting : Bool) (total signers : Nat) : Prop :=
  atLeastCounty = true ∧ duringMeeting = true ∧ inWriting = true ∧
    0 < total ∧ signers ≤ total ∧ total ≤ 10 * signers

theorem oneOfTenMeetsInvestigationThreshold :
    canProposeInvestigationCommittee true true true 10 1 := by
  unfold canProposeInvestigationCommittee
  decide

example : canProposeInvestigationCommittee true true true 11 2 := by
  unfold canProposeInvestigationCommittee
  decide
example : ¬ canProposeInvestigationCommittee true true true 11 1 := by
  unfold canProposeInvestigationCommittee
  decide
example : ¬ canProposeInvestigationCommittee false true true 10 1 := by
  unfold canProposeInvestigationCommittee
  decide

/- 原文
第十四条　在人民代表大会闭会期间，代表可以按照便于组织和开展活动的原则组成代表小组，每个代表小组推选一至三名召集人，负责召集本小组的活动。其主要活动内容：
（一）学习、宣传宪法、法律、法规，以及上级和本级人民代表大会及其常务委员会的决议、决定；
（二）进行调查研究；
（三）开展视察和其他形式的代表活动；
（四）联系人民群众，听取他们的意见和要求，及时向有关部门反映；
（五）交流代表活动经验。
-/

/- 闭会期间代表小组的召集人数。闭会期间组成代表小组，每组推选一至三名召集人。本模型仅检验适用期间和召集人数。 -/
def validConvenerCount (duringRecess : Bool) (conveners : Nat) : Prop :=
  duringRecess = true ∧ 1 ≤ conveners ∧ conveners ≤ 3

theorem threeConvenersPermittedDuringRecess : validConvenerCount true 3 := by
  unfold validConvenerCount
  decide

example : validConvenerCount true 1 := by
  unfold validConvenerCount
  decide
example : ¬ validConvenerCount true 0 := by
  unfold validConvenerCount
  decide
example : ¬ validConvenerCount true 4 := by
  unfold validConvenerCount
  decide
example : ¬ validConvenerCount false 2 := by
  unfold validConvenerCount
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
