import Std

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
山西省人民代表大会 · 索引公布日 2021-01-23，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第十六条　县级以上的各级人民代表大会会议期间，十分之一以上代表书面联名，可以向本级人民代表大会提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。
-/

/- 书面联名提议组织调查委员会。县级以上人大会议期间，十分之一以上代表书面联名可以向本级人大提出关于特定问题的提议 -/
def article16Proposal (countyOrAbove inSession writtenJoint atOwnLevel specificIssue : Bool)
    (signers total : Nat) : Prop :=
  countyOrAbove = true ∧ inSession = true ∧ writtenJoint = true ∧ atOwnLevel = true ∧
    specificIssue = true ∧ 0 < total ∧ signers ≤ total ∧ total ≤ 10 * signers

theorem article16_written_proposal (countyOrAbove inSession atOwnLevel specificIssue : Bool)
    (signers total : Nat) :
    ¬ article16Proposal countyOrAbove inSession false atOwnLevel specificIssue signers total := by
  intro h
  cases h.2.2.1

example : article16Proposal true true true true true 10 100 := by
  unfold article16Proposal
  decide
example : ¬ article16Proposal true true true true true 9 100 := by
  unfold article16Proposal
  decide

/- 原文
第三十五条　代表联络站（点）应当跟踪意见建议办理情况，及时、主动向进站代表和群众反馈。除涉及国家秘密外，群众反映的问题以及相关部门的处理情况应当予以公示。
-/

/- 公示义务的例外。对群众反映的问题及相关部门的处理情况，除涉及国家秘密外应当公示 -/
def article35PublicationRequired (coveredMatter involvesStateSecret : Bool) : Prop :=
  coveredMatter = true ∧ involvesStateSecret = false

theorem article35_publication_exception (coveredMatter : Bool) :
    ¬ article35PublicationRequired coveredMatter true := by
  intro h
  cases h.2

example : article35PublicationRequired true false := ⟨rfl, rfl⟩
example : ¬ article35PublicationRequired true true := article35_publication_exception true

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
