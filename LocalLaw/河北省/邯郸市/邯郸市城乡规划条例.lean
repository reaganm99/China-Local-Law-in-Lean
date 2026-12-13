import Std

/- 《邯郸市城乡规划条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612815d0255696
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城乡规划条例»

/- 原文
第四十四条　个人新建、扩建、改建房屋应当遵守下列规定:
（一）屋顶排水朝向本院的，房后可以不留滴水地；双向或者多向排水的，滴水地应在本主地界内；
（二）房屋的挑廊、阳台、楼梯、台阶以及其他房屋凸出部分必须在本主地界内。
退地界距离和相邻建筑间距按市人民政府批准的技术规定执行。
-/

/- 个人新建、扩建、改建房屋时的屋顶排水和用地边界。屋顶朝本院排水时，房后可以不留滴水地。双向或多向排水时，滴水地须在本主地界内，房屋凸出部分始终须在本主地界内，间距依技术规定执行。 -/
def personalHouseBoundaryConditions (drainsInMultipleDirections dripLandWithinBoundary
    projectionsWithinBoundary spacingComplies : Bool) : Prop :=
  (drainsInMultipleDirections = true → dripLandWithinBoundary = true) ∧
    projectionsWithinBoundary = true ∧ spacingComplies = true

theorem outOfBoundsDripLandViolates (projectionsWithinBoundary spacingComplies : Bool) :
    ¬ personalHouseBoundaryConditions true false projectionsWithinBoundary spacingComplies := by
  intro complies
  have dripLandInside : false = true := complies.1 rfl
  cases dripLandInside

example : personalHouseBoundaryConditions true true true true := by
  unfold personalHouseBoundaryConditions
  decide

example : ¬ personalHouseBoundaryConditions false false false true := by
  unfold personalHouseBoundaryConditions
  decide

/- 原文
第五十三条　分期实施的建设工程可以分期进行规划核实，但应当在建设工程规划许可证附图中明确分期同步配套建设的基础设施、公共服务设施。同步配套建设的基础设施、公共服务设施，应当与首期建设工程同时竣工。未同时竣工的，城乡规划主管部门不予分期核实。
-/

/- 分期实施工程的分期规划核实。分期核实要求规划许可证附图明确分期同步配套建设的基础设施及公共服务设施，两类配套设施均须与首期工程同时竣工。 -/
def phasedVerificationConditions (isPhased infrastructureIdentified
    publicServicesIdentified infrastructureCompletedWithFirstPhase
    publicServicesCompletedWithFirstPhase : Bool) : Prop :=
  isPhased = true ∧ infrastructureIdentified = true ∧ publicServicesIdentified = true ∧
    infrastructureCompletedWithFirstPhase = true ∧ publicServicesCompletedWithFirstPhase = true

theorem latePublicServicesPrecludePhasedVerification
    (isPhased infrastructureIdentified publicServicesIdentified
      infrastructureCompletedWithFirstPhase : Bool) :
    ¬ phasedVerificationConditions isPhased infrastructureIdentified publicServicesIdentified
      infrastructureCompletedWithFirstPhase false := by
  intro eligible
  have servicesCompleted : false = true := eligible.2.2.2.2
  cases servicesCompleted

example : phasedVerificationConditions true true true true true := by
  unfold phasedVerificationConditions
  decide

example : ¬ phasedVerificationConditions true true false true true := by
  unfold phasedVerificationConditions
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市城乡规划条例»
