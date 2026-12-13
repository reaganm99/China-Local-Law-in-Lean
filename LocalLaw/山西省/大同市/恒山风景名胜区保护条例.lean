import Std

/- 《恒山风景名胜区保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
-/

namespace LocalLaw.«山西省».«大同市».«恒山风景名胜区保护条例»

/- 原文
第十一条　在恒山风景名胜区建设施工，应当严格按照文明施工的有关规定进行，采取有效措施保护景物、植被、水体、野生动物资源和地形地貌，不得造成污染与破坏。工程结束后及时清理场地，恢复环境原貌。
-/

/- 景区施工结束后的场地恢复。区内施工结束后应及时清场并恢复环境原貌 -/
def postConstructionCompliance (inScenicArea workEnded promptCleanup restored : Bool) : Bool :=
  !(inScenicArea && workEnded) || (promptCleanup && restored)

theorem completedWorkRequiresCleanupAndRestoration (promptCleanup restored : Bool) :
    postConstructionCompliance true true promptCleanup restored =
      (promptCleanup && restored) := rfl

example : postConstructionCompliance true true true true = true := rfl
example : postConstructionCompliance true true true false = false := rfl

/- 原文
第二十条　恒山风景名胜区保护区内进行下列活动，应当经恒山风景名胜区管理机构审核后，依照有关法律、法规的规定报有关部门批准：
（一）设置、张贴商业广告；
（二）举办大型集会、游乐、文化、体育活动；
（三）改变水资源、水环境自然状态的活动；
（四）采集野生药材；
（五）捶拓碑碣石刻；
（六）其他影响生态和景观的活动。
-/

/- 保护区内的商业广告与大型活动。所列两类活动应先经管理机构审核，再依有关规定取得部门批准 -/
def activityProcedureCompliance
    (inProtectedArea commercialAdvertising largeEvent priorReview approval : Bool) : Bool :=
  !(inProtectedArea && (commercialAdvertising || largeEvent)) || (priorReview && approval)

theorem coveredActivityRequiresPriorReviewAndApproval
    (commercialAdvertising largeEvent priorReview approval : Bool)
    (covered : (commercialAdvertising || largeEvent) = true) :
    activityProcedureCompliance true commercialAdvertising largeEvent priorReview approval =
      (priorReview && approval) := by
  simp [activityProcedureCompliance, covered]

example : activityProcedureCompliance true true false true true = true := rfl
example : activityProcedureCompliance true false true false true = false := rfl

end LocalLaw.«山西省».«大同市».«恒山风景名胜区保护条例»
