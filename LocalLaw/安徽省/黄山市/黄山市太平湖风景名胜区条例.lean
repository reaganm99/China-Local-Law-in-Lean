import Std

/- 《黄山市太平湖风景名胜区条例》
黄山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市太平湖风景名胜区条例»

/- 原文
第八条　禁止违反规划，在太平湖风景区内设立各类开发区和在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建筑物。
-/

/- 违反规划的开发区设立及核心景区列明建设。禁止违反规划在太平湖风景区内设立各类开发区，或在核心景区内进行本条列明的建设。 -/
def prohibitedByArticleEight
    (contraryToPlan inScenicArea establishesDevelopmentZone
      inCoreArea constructsListedBuilding : Bool) : Bool :=
  contraryToPlan &&
    ((inScenicArea && establishesDevelopmentZone) || (inCoreArea && constructsListedBuilding))

theorem contraryListedCoreConstructionProhibited
    (inScenicArea establishesDevelopmentZone : Bool) :
    prohibitedByArticleEight true inScenicArea establishesDevelopmentZone true true = true := by
  simp [prohibitedByArticleEight]

example : prohibitedByArticleEight true true true false false = true := by decide
example : prohibitedByArticleEight false true false true true = false := by decide
example : prohibitedByArticleEight true true false false true = false := by decide

/- 原文
第九条　太平湖风景区内建设房屋或者其他工程等，应当经管委会按照规划审核后，依照有关法律、法规的规定办理审批手续。
-/

/- 风景区内房屋或其他工程的审批顺序。管委会应先按照规划审核，其后依照有关法律、法规办理审批手续。用自然数表示两步骤的时序。 -/
def satisfiesProjectReviewSequence
    (inArea constructionProject : Bool) (review approval : Nat) : Prop :=
  (inArea = true ∧ constructionProject = true) → review < approval

theorem approvalCannotPrecedeOrCoincideWithReview
    (review approval : Nat) (tooEarly : approval ≤ review) :
    ¬ satisfiesProjectReviewSequence true true review approval := by
  intro sequence
  exact Nat.not_lt_of_ge tooEarly (sequence ⟨rfl, rfl⟩)

example : satisfiesProjectReviewSequence true true 2 3 := by
  unfold satisfiesProjectReviewSequence
  decide
example : ¬ satisfiesProjectReviewSequence true true 3 3 := by
  unfold satisfiesProjectReviewSequence
  decide

/- 原文
第十一条　确因保护管理及工程需要进行临时建设的，应当经管委会同意，临时建设应当在批准的使用期限内自行拆除。
-/

/- 确因保护管理及工程需要的临时建设。临时建设应经管委会同意，并在批准的使用期限内自行拆除。以同一起点计量批准期限和自行拆除时间。 -/
def satisfiesTemporaryConstructionRequirements
    (committeeConsent : Bool) (approvedDuration removalTime : Nat) : Prop :=
  committeeConsent = true ∧ removalTime ≤ approvedDuration

theorem lateRemovalFailsDespiteConsent (approvedDuration removalTime : Nat)
    (late : approvedDuration < removalTime) :
    ¬ satisfiesTemporaryConstructionRequirements true approvedDuration removalTime := by
  intro compliant
  exact Nat.not_le_of_lt late compliant.2

example : satisfiesTemporaryConstructionRequirements true 10 10 := by
  unfold satisfiesTemporaryConstructionRequirements
  decide
example : ¬ satisfiesTemporaryConstructionRequirements true 10 11 := by
  unfold satisfiesTemporaryConstructionRequirements
  decide
example : ¬ satisfiesTemporaryConstructionRequirements false 10 9 := by
  unfold satisfiesTemporaryConstructionRequirements
  decide

end LocalLaw.«安徽省».«黄山市».«黄山市太平湖风景名胜区条例»
