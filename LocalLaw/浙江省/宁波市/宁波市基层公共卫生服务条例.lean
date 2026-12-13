import Std

/- 《宁波市基层公共卫生服务条例》
宁波市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市基层公共卫生服务条例»

/- 原文
第八条　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织和志愿者协会、社会工作者协会、慈善组织等社会组织应当在各自章程规定的业务范围内，参与基层公共卫生服务相关工作。
-/

/- 群团组织和社会组织的参与义务。参与事项须与基层公共卫生服务有关且在组织章程的业务范围内 -/
inductive CivicOrganization where
  | massOrganization | socialOrganization | other
  deriving DecidableEq
def participationDuty (organization : CivicOrganization)
    (serviceRelated withinCharter : Bool) : Bool :=
  (decide (organization = .massOrganization) || decide (organization = .socialOrganization))
    && serviceRelated && withinCharter

theorem participationDuty_iff (organization : CivicOrganization)
    (serviceRelated withinCharter : Bool) :
    participationDuty organization serviceRelated withinCharter = true ↔
      (organization = .massOrganization ∨ organization = .socialOrganization) ∧
        serviceRelated = true ∧ withinCharter = true := by
  cases organization <;> simp [participationDuty, Bool.and_eq_true]

example : participationDuty .socialOrganization true true = true := by decide
example : participationDuty .massOrganization true false = false := by decide

/- 原文
第三十八条　市和区（县、市）人民政府应当根据基层公共卫生事业发展和城乡居民公共卫生服务需要，合理配置基层医疗卫生机构中儿童保健、孕产保健、预防保健等公共卫生服务专业技术人员。
市和区（县、市）卫生健康、机构编制、人力资源和社会保障、财政等部门应当采取措施，加强基层医疗卫生机构队伍建设与保障：
（一）按照规定标准落实基层医疗卫生机构编制配备并动态调整，盘活用好存量编制，优先保障基层医疗卫生机构中从事公共卫生服务的人员需求；
（二）完善农村医疗卫生人才培养机制，支持农村定向医学生培养工作，对定向培养的医学生落实补助，做好就业安置以及履约管理；
（三）在符合执业准入要求的前提下，可以放宽基层医疗卫生人员招聘报名条件；招聘全科、公共卫生、精神卫生等紧缺专业人员，难以形成竞争比例的，在报经有关部门审批核准后，可以按照实际报名人数组织招聘；
（四）建立健全县乡村上下贯通的职业发展机制，支持区（县、市）对招聘引进的医疗卫生人员实行县管乡用、乡聘村用；推进市级医疗机构与基层医疗卫生机构医务人员双向流动，建立定期向乡村派驻医务人员工作机制，将基层医疗卫生机构服务经历纳入医务人员职称评定条件，并按照规定适当提高基层医疗卫生机构的中高级专业技术岗位比例；
（五）建立健全基层医疗卫生机构医疗卫生人员培训制度，加大对村卫生室、社区卫生服务站医疗卫生人员的培训力度；
（六）完善基层医疗卫生机构补偿补助机制，加大对基层医疗卫生人员激励力度，保障基层医疗卫生人员薪酬水平与县域医共体内部其他同等医疗卫生人员薪酬水平相衔接，在职称评定、职业发展、人才项目、评奖评优等方面给予扶持、倾斜。
-/

/- 第二款第三项中按实际报名人数组织招聘。紧缺专业人员招聘难以形成竞争比例的，报经有关部门审批核准后可以按照实际报名人数组织招聘 -/
def actualApplicantCountPermitted (shortageSpecialty ratioHardToReach approved : Bool) : Bool :=
  shortageSpecialty && ratioHardToReach && approved

theorem actualApplicantCountPermitted_iff (shortageSpecialty ratioHardToReach approved : Bool) :
    actualApplicantCountPermitted shortageSpecialty ratioHardToReach approved = true ↔
      shortageSpecialty = true ∧ ratioHardToReach = true ∧ approved = true := by
  simp [actualApplicantCountPermitted, Bool.and_eq_true, and_assoc]

example : actualApplicantCountPermitted true true true = true := by decide
example : actualApplicantCountPermitted true true false = false := by decide
example : actualApplicantCountPermitted true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市基层公共卫生服务条例»


/- 《宁波市基层公共卫生服务条例》
宁波市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市基层公共卫生服务条例».Extra35

/- 原文
第三十五条　突发公共卫生事件发生时，基层医疗卫生机构应当在相关专业公共卫生机构指导下，按照职责参与公共卫生事件应急处理，采取必要的治疗、卫生防护和控制传播措施，并对被传染病病原体污染的场所、物品以及医疗废物，按照规定实施消毒和无害化处置。
-/

/- 突发公卫事件行政职责。基层机构受专业机构指导，按职责应急处置，落实所需措施及污染物、医疗废物依法处理。模型核对职责合规。 -/
def primaryCareEmergencyGovernance (publicHealthEmergency primaryCareInstitution professionalPublicHealthGuidance participatesWithinMandate necessaryCareProtectionAndTransmissionControls lawfulDisinfectionAndHarmlessWasteHandling : Bool) : Bool :=
  !(publicHealthEmergency && primaryCareInstitution) || (professionalPublicHealthGuidance && participatesWithinMandate && necessaryCareProtectionAndTransmissionControls && lawfulDisinfectionAndHarmlessWasteHandling)
theorem primaryCareEmergencyGovernanceRequired (professionalPublicHealthGuidance participatesWithinMandate necessaryCareProtectionAndTransmissionControls lawfulDisinfectionAndHarmlessWasteHandling : Bool) :
    primaryCareEmergencyGovernance true true professionalPublicHealthGuidance participatesWithinMandate necessaryCareProtectionAndTransmissionControls lawfulDisinfectionAndHarmlessWasteHandling = true ↔ professionalPublicHealthGuidance = true ∧ participatesWithinMandate = true ∧ necessaryCareProtectionAndTransmissionControls = true ∧ lawfulDisinfectionAndHarmlessWasteHandling = true := by
  simp [primaryCareEmergencyGovernance, Bool.and_eq_true, and_assoc]
example : primaryCareEmergencyGovernance true true true true true true = true := by decide
example : primaryCareEmergencyGovernance true true false true true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市基层公共卫生服务条例».Extra35
