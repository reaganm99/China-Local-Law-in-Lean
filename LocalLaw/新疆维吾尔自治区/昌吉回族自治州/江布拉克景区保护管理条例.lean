import Std

/- 《江布拉克景区保护管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2018-10-24，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«江布拉克景区保护管理条例»

/- 原文
第八条　景区专项保护规划或详细规划由奇台县人民政府组织编制，经自治州人民政府批准后实施。
专项保护规划或详细规划应当纳入城乡规划进行管理。
依法批准的专项保护规划或详细规划不得擅自改变。
-/

/- 景区专项保护规划或详细规划的编制与实施。由奇台县人民政府组织编制，经自治州人民政府批准后实施 -/
def planningProcedureComplete (preparedByCounty approvedByPrefecture : Bool) : Bool :=
  preparedByCounty && approvedByPrefecture

theorem countyPreparationWithoutPrefectureApprovalInsufficient
    (preparedByCounty : Bool) :
    planningProcedureComplete preparedByCounty false = false := by
  cases preparedByCounty <;> rfl

example : planningProcedureComplete true true = true := rfl
example : planningProcedureComplete false true = false := rfl
example : planningProcedureComplete true false = false := rfl

/- 原文
第十七条　公民、法人或者其他组织在景区内开展有关活动依法应当取得行政许可的，可以直接向景区管委会提出申请，由景区管委会转送有关主管部门审批。
-/

/- 景区内依法须取得行政许可的活动。申请人可直接向景区管委会申请，由管委会转送有关主管部门审批 -/
def committeeForwardingRequired (inScenicArea permitRequired filedWithCommittee : Bool) : Bool :=
  inScenicArea && permitRequired && filedWithCommittee

theorem directApplicationForInScenicAreaPermitTriggersForwarding
    (inScenicArea permitRequired filedWithCommittee : Bool)
    (hArea : inScenicArea = true) (hPermit : permitRequired = true)
    (hFiled : filedWithCommittee = true) :
    committeeForwardingRequired inScenicArea permitRequired filedWithCommittee = true := by
  simp [committeeForwardingRequired, hArea, hPermit, hFiled]

example : committeeForwardingRequired true true true = true := rfl
example : committeeForwardingRequired true false true = false := rfl
example : committeeForwardingRequired true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«江布拉克景区保护管理条例»


/- 《江布拉克景区保护管理条例》
昌吉回族自治州人民代表大会常务委员会 · 索引公布日 2018-10-24，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«江布拉克景区保护管理条例».Extra3

/- 原文
第三条　景区的范围为依法批准的《奇台县城乡总体规划》（以下简称总体规划）确定的范围。
-/

/- 景区范围依据。景区范围以依法批准的奇台县城乡总体规划确定范围为准 -/
def jiangbulakePlanningBoundary (lawfullyApprovedQitaiMasterPlan includedInDesignatedScenicRange : Bool) : Bool :=
  lawfullyApprovedQitaiMasterPlan && includedInDesignatedScenicRange

theorem jiangbulakePlanningBoundaryBoundary :
    jiangbulakePlanningBoundary true true = true ∧ jiangbulakePlanningBoundary true false = false := by decide

example : jiangbulakePlanningBoundary true true = true := by decide
example : jiangbulakePlanningBoundary true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«江布拉克景区保护管理条例».Extra3
