import Std

/- 《运城市电梯安全管理条例》
运城市人民代表大会常务委员会 · 索引公布日 2026-04-17，施行日 2026-04-17
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
-/

namespace LocalLaw.«山西省».«运城市».«运城市电梯安全管理条例»

/- 原文
第十一条　新建、改建、扩建项目，建设单位应当委托具有相应资质的单位，按照法律、法规和安全技术规范要求，开展电梯井道、底坑、机房和层站等电梯土建工程的设计、施工、监理。
设计单位应当根据建筑物的用途、使用需求以及功能要求，按照有关规定和标准对电梯安装、运行所涉及的井道、底坑、机房和层站等建筑结构进行合理设计，并提出电梯选型配置意见。
-/

/- 新建、改建、扩建项目的电梯土建工程委托。建设单位应委托具备相应资质的单位，依有关法律、法规及安全技术规范要求开展设计、施工和监理。 -/
def civilWorksEntrustmentComplies
    (coveredProject qualified compliantDesign compliantConstruction compliantSupervision : Bool) : Bool :=
  !coveredProject || (qualified && compliantDesign && compliantConstruction && compliantSupervision)

theorem civilWorksEntrustmentConditions (qualified design construction supervision : Bool) :
    civilWorksEntrustmentComplies true qualified design construction supervision = true ↔
      qualified = true ∧ design = true ∧ construction = true ∧ supervision = true := by
  cases qualified <;> cases design <;> cases construction <;> cases supervision <;> decide

example : civilWorksEntrustmentComplies true true true true true = true := by decide
example : civilWorksEntrustmentComplies true true true true false = false := by decide

/- 原文
第二十八条　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。电梯维护保养单位应当按照法律、法规、安全技术规范、相关标准和合同的约定进行维护保养，保证维护保养质量，对所维护保养的电梯安全性能负责。
-/

/- 电梯维护保养主体资格。电梯维护保养可以由电梯制造单位进行，也可以由依法取得许可的安装、改造、修理单位进行。 -/
def eligibleMaintenanceProvider (manufacturer licensedServiceUnit : Bool) : Bool :=
  manufacturer || licensedServiceUnit

theorem maintenanceProviderConditions (manufacturer licensedServiceUnit : Bool) :
    eligibleMaintenanceProvider manufacturer licensedServiceUnit = true ↔
      manufacturer = true ∨ licensedServiceUnit = true := by
  cases manufacturer <;> cases licensedServiceUnit <;> decide

example : eligibleMaintenanceProvider false true = true := by decide
example : eligibleMaintenanceProvider false false = false := by decide

end LocalLaw.«山西省».«运城市».«运城市电梯安全管理条例»
