import Std

/- 《宁波市韭山列岛海洋生态自然保护区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2017-12-16，施行日 2017-12-16
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市韭山列岛海洋生态自然保护区条例»

/- 原文
第二条　韭山列岛海洋生态自然保护区（以下简称保护区），是指北纬29°32.4′、东经122°3.3′，北纬29°32.4′、
东经122°29.2′，北纬29°16.2′、东经122°3.3′，北纬29°16.2′、东经122°23.5′四点连线之间的陆域和海域，总面积114950公顷。
保护区范围和界线需要调整的，经由有权限的人民政府批准后予以公布。
-/

/- 保护区范围与界线调整的公布条件。范围或者界线需要调整时，公布前须经有权限的人民政府批准。 -/
def boundaryPublicationConditions (adjustmentNeeded competentGovernmentApproved : Bool) : Bool :=
  adjustmentNeeded && competentGovernmentApproved

theorem boundaryPublication_needs_competent_approval (needed approved : Bool)
    (publicationConditions : boundaryPublicationConditions needed approved = true) :
    approved = true := by
  cases needed <;> cases approved <;> simp_all [boundaryPublicationConditions]

example : boundaryPublicationConditions true true = true := by decide
example : boundaryPublicationConditions true false = false := by decide

/- 原文
第十四条　经批准在核心区和缓冲区从事科学研究、教学实习等活动的单位和个人，应当在活动结束之日起六个月内将其活动成果（包括照片、录像、资料、论文、图表等）的副本提交保护区管理机构；因特殊情况不能按期提交的，可以适当延长提交期限，并将延长期限的理由告知保护区管理机构。
-/

/- 经批准开展活动后的成果副本报送。应向管理机构在活动结束后六个月内提交成果副本。因特殊情况不能如期提交时，可适当延长期限，并须告知理由。 -/
def resultsSubmissionComplies
    (submittedToManagement specialCircumstances appropriateExtension reasonNotified
      withinExtendedDeadline : Bool) (monthsAfterEnd : Nat) : Prop :=
  submittedToManagement = true ∧
    (monthsAfterEnd ≤ 6 ∨
      (specialCircumstances = true ∧ appropriateExtension = true ∧
        reasonNotified = true ∧ withinExtendedDeadline = true))

theorem lateResults_require_extension_conditions (submitted special extended notified inTime : Bool)
    (months : Nat) (late : 6 < months) :
    resultsSubmissionComplies submitted special extended notified inTime months ↔
      submitted = true ∧ special = true ∧ extended = true ∧ notified = true ∧ inTime = true := by
  simp [resultsSubmissionComplies, Nat.not_le.mpr late]

example : resultsSubmissionComplies true false false false false 6 := by
  unfold resultsSubmissionComplies
  decide

example : resultsSubmissionComplies true true true true true 7 := by
  unfold resultsSubmissionComplies
  decide

example : ¬ resultsSubmissionComplies true true true false true 7 := by
  unfold resultsSubmissionComplies
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市韭山列岛海洋生态自然保护区条例»


/- 《宁波市韭山列岛海洋生态自然保护区条例》
宁波市人民代表大会常务委员会 · 索引公布日 2017-12-16，施行日 2017-12-16
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市韭山列岛海洋生态自然保护区条例».Extra8

/- 原文
第八条　保护区重点保护江豚、大黄鱼、曼氏无针乌贼、珍稀鸟类等生物资源和海洋生态环境。
-/

/- 重点保护范围。保护区内重点保护点名生物资源、同类纳入资源及海洋生态环境。 -/
inductive MarineResource where
  | finlessPorpoise | largeYellowCroaker | spinelessCuttlefish | rareBirds | similarProtectedResource
  | marineEcosystem | unrelated
  deriving DecidableEq
def priorityMarineProtection (resource : MarineResource) : Bool := resource != .unrelated
theorem marineProtectedResources :
    priorityMarineProtection .finlessPorpoise = true ∧ priorityMarineProtection .marineEcosystem = true := by decide
example : priorityMarineProtection .rareBirds = true := by decide
example : priorityMarineProtection .unrelated = false := by decide

/- 原文
第二十二条　因海上救助或者紧急避险，不适用本条例有关保护区禁入的规定。但在停留期间，超过救助或者紧急避险必需限度，违反本条例规定的行为，应当依照本条例的有关规定予以处罚。
-/

/- 救助避险与处罚。海上救助、紧急避险不受禁入规定；停留期间超过必要限度且有违法行为时依条例处罚。 -/
def exemptFromReserveEntryBan (seaRescue urgentAvoidance : Bool) : Bool := seaRescue || urgentAvoidance
def rescueStayPenalty (duringStay exceedsNecessaryLimit violatesRegulation : Bool) : Bool :=
  duringStay && exceedsNecessaryLimit && violatesRegulation
theorem rescueStayExcessPenaltyIff (exceedsNecessaryLimit violatesRegulation : Bool) :
    rescueStayPenalty true exceedsNecessaryLimit violatesRegulation = true ↔
    exceedsNecessaryLimit = true ∧ violatesRegulation = true := by
  simp [rescueStayPenalty, Bool.and_eq_true]
example : exemptFromReserveEntryBan true false = true := by decide
example : rescueStayPenalty true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市韭山列岛海洋生态自然保护区条例».Extra8
