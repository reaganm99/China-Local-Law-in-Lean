import Std

/- 《嘉兴市机动车停车场条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市机动车停车场条例»

/- 原文
第六条　市、县（市）住房和城乡建设部门应当按需组织编制停车场专项规划，经同级自然资源和规划部门开展国土空间规划一致性审查后，报本级人民政府批准实施，其主要内容纳入国土空间详细规划。
-/

/- 停车场专项规划编制、审批与纳入详细规划。住建部门按需组织编制，同级自然资源和规划部门开展一致性审查后报同级政府批准实施，主要内容纳入国土空间详细规划。以节点顺序和纳入状态表示已开展的规划流程。 -/
def article6PlanningStepsFollowed
    (reviewStep submissionStep : Nat) (approved mainContentInDetailedPlan : Bool) : Bool :=
  decide (reviewStep < submissionStep) && approved && mainContentInDetailedPlan

theorem article6_requires_review_before_submission
    (step : Nat) (approved included : Bool) :
    article6PlanningStepsFollowed step step approved included = false := by
  simp [article6PlanningStepsFollowed]

example : article6PlanningStepsFollowed 1 2 true true = true := by decide
example : article6PlanningStepsFollowed 2 1 true true = false := by decide
example : article6PlanningStepsFollowed 1 2 true false = false := by decide

/- 原文
第十三条　国家机关、事业单位、国有企业等专用停车场在具备安全条件、满足自身合理停车需求的前提下，应当向社会错时免费开放。
鼓励在国家法定节假日期间，公共停车场和道路停车泊位免收停车费。
-/

/- 第一款，专用停车场错时免费开放。国家机关、事业单位、国有企业等专用停车场具备安全条件且满足自身合理停车需求时，应当向社会错时免费开放。 -/
def article13MustOpenFreeAtStaggeredTimes
    (coveredDedicatedParking safe ownReasonableParkingNeedsMet : Bool) : Bool :=
  coveredDedicatedParking && safe && ownReasonableParkingNeedsMet

theorem article13_requires_own_parking_needs_met (covered safe : Bool) :
    article13MustOpenFreeAtStaggeredTimes covered safe false = false := by
  simp [article13MustOpenFreeAtStaggeredTimes]

example : article13MustOpenFreeAtStaggeredTimes true true true = true := by decide
example : article13MustOpenFreeAtStaggeredTimes true false true = false := by decide
example : article13MustOpenFreeAtStaggeredTimes false true true = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市机动车停车场条例»
