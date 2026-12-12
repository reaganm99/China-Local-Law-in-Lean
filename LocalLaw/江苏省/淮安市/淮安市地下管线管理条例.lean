import Std

/- 《淮安市地下管线管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2022-08-05，施行日 2022-08-05
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市地下管线管理条例»

/- 原文
第七条　城市新建区、旧城改造区、新建道路以及管线密集区等重点地段，应当同步规划并根据实际有计划地建设地下综合管廊。
-/

/- 所列举重点地段同步规划。城市新建区、旧城改造区、新建道路或者管线密集区应当同步规划地下综合管廊，建设应结合实际有计划地进行 -/
def listedAreaRequiresConcurrentPlanning
    (newUrbanArea oldCityRenewal newRoad pipelineDenseArea : Bool) : Bool :=
  newUrbanArea || oldCityRenewal || newRoad || pipelineDenseArea

theorem newRoadTriggersConcurrentPlanning (newUrbanArea oldCityRenewal pipelineDenseArea : Bool) :
    listedAreaRequiresConcurrentPlanning newUrbanArea oldCityRenewal true pipelineDenseArea =
      true := by
  simp [listedAreaRequiresConcurrentPlanning]

example : listedAreaRequiresConcurrentPlanning false false false true = true := by decide
example : listedAreaRequiresConcurrentPlanning false false false false = false := by decide

/- 原文
第十九条　建有综合管廊的区域，除因技术条件无法纳入综合管廊外，地下管线应当进入综合管廊。
-/

/- 管线入廊义务与技术例外。建有综合管廊且技术条件允许纳入时，地下管线应当进入综合管廊 -/
def undergroundPipelineMustEnter (corridorBuilt technicallyUnableToEnter : Bool) : Bool :=
  corridorBuilt && !technicallyUnableToEnter

theorem technicalImpossibilityExceptsEntry (corridorBuilt : Bool) :
    undergroundPipelineMustEnter corridorBuilt true = false := by
  cases corridorBuilt <;> decide

example : undergroundPipelineMustEnter true false = true := by decide
example : undergroundPipelineMustEnter false false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市地下管线管理条例»
