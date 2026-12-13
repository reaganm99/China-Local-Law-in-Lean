import Std

/- 《扬州市消防条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市消防条例»

/- 原文
第二十八条　扬州古城内道路沿线应当按照消防技术规范要求设置市政消火栓，其建设和维护管理由供水单位负责，所需资金由属地人民政府承担。
市政消火栓附近应当设置装有消火栓扳手、水枪、水带和手抬机动泵等消防器材的应急消防器材箱。
-/

/- 扬州古城内道路沿线市政消火栓的建设维护及经费责任。供水单位负责建设和维护管理，属地人民政府承担所需资金 -/
inductive HydrantActor where
  | waterSupplier | territorialGovernment | other
  deriving BEq

def article28Allocation (construction maintenance funding : HydrantActor) : Bool :=
  construction == .waterSupplier && maintenance == .waterSupplier &&
    funding == .territorialGovernment

theorem hydrantAllocationRequiresBothActors
    (construction maintenance funding : HydrantActor)
    (valid : article28Allocation construction maintenance funding = true) :
    construction = .waterSupplier ∧ maintenance = .waterSupplier ∧ funding = .territorialGovernment := by
  cases construction <;> cases maintenance <;> cases funding <;>
    first | exact ⟨rfl, rfl, rfl⟩ | cases valid

example : article28Allocation .waterSupplier .waterSupplier .territorialGovernment = true := by decide
example : article28Allocation .waterSupplier .territorialGovernment .waterSupplier = false := by decide

/- 原文
第三十二条　明清历史城区内应当按照规定设置应急避难场所，疏散通道应当设置应急导向标识系统，在街区主要出入口附近或者行人需要选择行进方向的主要路口附近设置街区导向图和避难场所导向图。
-/

/- 明清历史城区内街区导向图和避难场所导向图设置地点。该款要求在街区主要出入口附近或需要选择行进方向的主要路口附近设置两种导向图 -/
def article32MapPosting (nearMainEntrance nearDecisionJunction streetMap refugeMap : Bool) : Bool :=
  (nearMainEntrance || nearDecisionJunction) && streetMap && refugeMap

theorem mapPostingRequiresBothMaps
    (entrance junction streetMap refugeMap : Bool)
    (posting : article32MapPosting entrance junction streetMap refugeMap = true) :
    streetMap = true ∧ refugeMap = true := by
  simp [article32MapPosting] at posting
  exact ⟨posting.1.2, posting.2⟩

example : article32MapPosting false true true true = true := by decide
example : article32MapPosting true false true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市消防条例»


/- 《扬州市消防条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市消防条例».Extra18

/- 原文
第十八条　物业服务企业在物业管理区域内应当遵守下列消防安全管理规定：
（一）承接物业项目时，对共用消防设施、器材和疏散通道、安全出口、消防车通道、消防车登高操作场地完好状况等进行查验，做好查验、交接记录，并及时将物业承接查验情况在物业管理区域内醒目位置公示；
（二）为消防车通道、消防车登高操作场地等设置醒目的标线，并定期组织检查、维护，确保完好有效；
（三）制定并落实消防安全制度、操作规程，实行岗位消防安全责任制，组织对所属员工进行消防安全培训、消防疏散逃生演练；
（四）定期对共用部位、设施开展防火巡查、检查，发现火灾隐患的及时处理，无法处理的及时向有关部门或者单位报告；
（五）对共用消防设施、器材以及消防安全标志定期组织检查、维护保养，需要动用专项维修资金进行维修、更新的，按照规定及时向有关部门或者单位报告；
（六）制定灭火和应急疏散预案，落实消防控制室管理制度，发现火灾及时处置并报警，积极协助组织扑救并保护火灾现场，配合火灾事故调查；
（七）及时将建（构）筑物局部改造或者内部装修中的消防注意事项告知业主或者物业使用人；
（八）对违反消防法律、法规、规章规定的行为，及时采取合理措施制止，向有关部门或者单位报告并协助处理；
（九）开展经常性的消防安全宣传教育；
（十）配合乡镇人民政府（街道办事处）、村（居）民委员会开展消防工作；
（十一）法律、法规、规章规定的其他消防安全职责。
-/

/- 物业巡查与无法处理时报告。物业企业定期检查共用部位设施，发现无法处理的火灾隐患及时向有关部门或单位报告 -/
def propertyFireHazardReporting (propertyServiceEnterprise commonAreaOrFacility hazardFound cannotHandle : Bool) : Bool :=
  propertyServiceEnterprise && commonAreaOrFacility && hazardFound && cannotHandle

theorem propertyFireHazardReportingBoundary :
    propertyFireHazardReporting true true true true = true ∧ propertyFireHazardReporting true true true false = false := by decide

example : propertyFireHazardReporting true true true true = true := by decide
example : propertyFireHazardReporting true true true false = false := by decide

/- 原文
第四十条　大型商业综合体和生产、经营、储存易燃易爆危险品场所的集中区域，可以组建消防安全区域联防互助组织，负责建立完善区域联防制度和通讯联络、应急响应机制，共同开展消防安全检查、火灾隐患整改等活动，火灾发生后及时启动灭火和应急疏散预案，组织自防自救，实施初起火灾扑救。
-/

/- 区域联防组织的组建许可。大型商业综合体和集中分布的易燃易爆危险品场所区域可组建区域联防互助组织 -/
def jointSupportOrganizationAllowed (largeCommercialComplex hazardousGoodsSites concentratedArea : Bool) : Bool :=
  largeCommercialComplex || (hazardousGoodsSites && concentratedArea)

theorem jointSupportOrganizationAllowedBoundary :
    jointSupportOrganizationAllowed true true true = true ∧ jointSupportOrganizationAllowed false true false = false := by decide

example : jointSupportOrganizationAllowed true true true = true := by decide
example : jointSupportOrganizationAllowed false true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市消防条例».Extra18
