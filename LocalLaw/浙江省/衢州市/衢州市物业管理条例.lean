import Std

/- 《衢州市物业管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2026-04-09，施行日 2026-04-09
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市物业管理条例»

/- 原文
第三十条　物业服务用房的配置应当在开发用地出让条件中明确。建设单位应当按照建设工程规划许可证载明的地上总建筑面积不低于千分之七的比例配置物业服务用房；但物业管理区域内的物业均为非住宅的，按建设工程规划许可证载明的地上总建筑面积的千分之三配置物业服务用房。自然资源和规划部门批建为商业或者办公用途的地下部分建筑面积应当计入地上总建筑面积计算基数。
物业服务用房应当集中配置。每处物业服务用房建筑面积不得少于二十平方米。业主委员会办公用房可以从物业服务用房中安排。
物业服务用房应当是地面以上的房屋，安排在物业管理区域中心区域或者主要出入口附近。物业服务用房所在楼层一般不得高于三层。
-/

/- 第一款配置比例和计算基数。商业或办公用途的获批地下建筑面积计入基数，全非住宅按千分之三配置，其他情形至少千分之七 -/
def serviceRoomAllocation (allNonresidential : Bool)
    (aboveGround approvedUnderground allocated : Nat) : Prop :=
  let base := aboveGround + approvedUnderground
  if allNonresidential then 1000 * allocated = 3 * base
  else 7 * base ≤ 1000 * allocated

theorem nonresidentialAreaExact (aboveGround approvedUnderground allocated : Nat) :
    serviceRoomAllocation true aboveGround approvedUnderground allocated ↔
      1000 * allocated = 3 * (aboveGround + approvedUnderground) := by
  rfl

example : serviceRoomAllocation false 9000 1000 70 := by
  unfold serviceRoomAllocation
  decide

example : ¬ serviceRoomAllocation false 9000 1000 69 := by
  unfold serviceRoomAllocation
  decide

example : serviceRoomAllocation true 9000 1000 30 := by
  unfold serviceRoomAllocation
  decide

example : ¬ serviceRoomAllocation true 9000 1000 27 := by
  unfold serviceRoomAllocation
  decide

/- 原文
第三十五条　业主委员会和物业服务人签订物业服务合同时，可以约定设立物业服务费专门账户，或者第三方平台代收代付。
按照前款方式签订物业服务合同的，可以约定由业主委员会组织全体业主对物业服务人进行服务质量评价，并做好评价结果的运用。县（市、区）物业主管部门、街道办事处、乡（镇）人民政府应当对服务质量评价进行指导。
-/

/- 两款关于合同约定的衔接。物业服务合同采取设立专门账户或由第三方平台代收代付的方式之一时，可以约定由业主委员会组织服务质量评价 -/
def evaluationClauseAvailable (dedicatedAccount thirdPartyCollectionAndPayment : Bool) :
    Bool :=
  dedicatedAccount || thirdPartyCollectionAndPayment

theorem evaluationContractRoute (dedicatedAccount thirdPartyCollectionAndPayment : Bool) :
    evaluationClauseAvailable dedicatedAccount thirdPartyCollectionAndPayment = true ↔
      dedicatedAccount = true ∨ thirdPartyCollectionAndPayment = true := by
  simp [evaluationClauseAvailable]

example : evaluationClauseAvailable true false = true := by decide
example : evaluationClauseAvailable false true = true := by decide
example : evaluationClauseAvailable false false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市物业管理条例»
