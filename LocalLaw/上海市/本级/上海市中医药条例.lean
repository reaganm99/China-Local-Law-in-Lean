import Std

/- 《上海市中医药条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-03-24，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
-/

namespace LocalLaw.«上海市».«上海市中医药条例»

/- 原文
第十三条　市、区人民政府应当将中医医疗机构建设纳入医疗机构设置等卫生健康相关规划，根据区域功能、人口分布、健康服务需求等因素，举办数量相当、规模适宜的中医医疗机构。各区行政区域内政府举办的独立的中医类医院不少于一所。
合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药管理部门的意见。
-/

/- 第十三条第一款的区内最低数量要求。独立、政府举办的中医类医院按区计数，每区至少一所 -/
def meetsDistrictHospitalMinimum (eligibleHospitals : Nat) : Prop :=
  1 ≤ eligibleHospitals

theorem minimumDistrictHospitalsPreserved (count added : Nat)
    (h : meetsDistrictHospitalMinimum count) :
    meetsDistrictHospitalMinimum (count + added) := by
  exact Nat.le_trans h (Nat.le_add_right count added)

example : meetsDistrictHospitalMinimum 1 := by
  unfold meetsDistrictHospitalMinimum
  decide

example : ¬ meetsDistrictHospitalMinimum 0 := by
  unfold meetsDistrictHospitalMinimum
  decide

end LocalLaw.«上海市».«上海市中医药条例»


/- 《上海市中医药条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-03-24，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
-/

namespace LocalLaw.«上海市».«本级».«上海市中医药条例».Extra14

/- 原文
第十四条　政府举办的综合医院、妇幼保健机构、社区卫生服务中心以及传染病等专科医院，应当将中医药学科建设和人才发展纳入医疗机构整体规划，设置中医药科室，建立中西医协同机制，开展跨医院、跨专业的医疗服务和研究。
-/

/- 行政组织。法定公立机构须将中医药纳入规划，设科室并建立协同机制。 -/
def tcmInstitutionOrganization14 (governmentHospitalOrHealthCenter planningIncludesTcm establishedDepartment cooperativeMechanism : Bool) : Bool := governmentHospitalOrHealthCenter && planningIncludesTcm && establishedDepartment && cooperativeMechanism
theorem tcmInstitutionOrganization14Positive : tcmInstitutionOrganization14 true true true true = true := rfl
example : tcmInstitutionOrganization14 true true true true = true := rfl
example : tcmInstitutionOrganization14 true true false true = false := rfl

/- 原文
第三十三条　本市支持医疗机构根据临床用药需要配制和使用中药制剂。医疗机构配制的中药制剂品种，应当依法取得制剂批准文号；仅应用传统工艺配制的中药制剂品种，按照规定向市药品监管部门备案后即可配制，不需要取得制剂批准文号。
医疗机构委托配制中药制剂的，应当委托取得药品生产许可证的药品生产企业或者取得医疗机构制剂许可证的其他医疗机构。
经市药品监管部门批准，医疗机构配制的中药制剂可以在指定的医疗机构之间调剂使用。
-/

/- 审批备案。传统工艺品种按规定备案，其他法定制剂依法取得批准文号。 -/
def tcmAdministrativeApproval33 (institutionalPreparation traditionalOnly filed approvedNumber : Bool) : Bool := institutionalPreparation && ((traditionalOnly && filed) || (!traditionalOnly && approvedNumber))
theorem tcmAdministrativeApproval33Positive : tcmAdministrativeApproval33 true true true false = true := rfl
example : tcmAdministrativeApproval33 true true true false = true := rfl
example : tcmAdministrativeApproval33 true true false true = false := rfl

/- 原文
第四十三条　本市支持企业自主研发创新中药以及基于古代经典名方、名老中医经验方、医疗机构制剂的中药新药，运用新技术、新工艺、新剂型改进已上市中药品种，开展中医医疗器械和中药制药设备研发。
-/

/- 政策扶持对象。本市支持企业开展规定的产品和设备研发工作。 -/
def tcmInnovationPolicy43 (municipalSupport eligibleEnterprise coveredDevelopmentCategory : Bool) : Bool := municipalSupport && eligibleEnterprise && coveredDevelopmentCategory
theorem tcmInnovationPolicy43Positive : tcmInnovationPolicy43 true true true = true := rfl
example : tcmInnovationPolicy43 true true true = true := rfl
example : tcmInnovationPolicy43 true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市中医药条例».Extra14
