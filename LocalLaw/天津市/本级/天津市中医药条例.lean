import Std

/- 《天津市中医药条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
-/

namespace LocalLaw.«天津市».«天津市中医药条例»

/- 原文
第五十二条　开展下列与中医药有关的评审、评估、鉴定活动时，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参与：
（一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
（二）中医医疗服务收费项目和价格标准的制定、调整；
（三）中医药专业技术职务任职资格评审；
（四）中医药医疗、教学、科研机构评审、评估；
（五）中医药科研项目评审、成果鉴定；
（六）其他与中医药评审、评估、鉴定有关的活动。
-/

/- 第五十二条列举活动的组织要求。开展条文所列活动，须成立相应专门组织或者有中医药专家参与。 -/
def reviewOrganizationSatisfied (listedActivity hasPanel hasExpert : Prop) : Prop :=
  listedActivity → hasPanel ∨ hasExpert

theorem listedReviewWithoutPanelRequiresExpert {listedActivity hasPanel hasExpert : Prop}
    (satisfied : reviewOrganizationSatisfied listedActivity hasPanel hasExpert)
    (listed : listedActivity) (noPanel : ¬ hasPanel) : hasExpert :=
  (satisfied listed).resolve_left noPanel

example : reviewOrganizationSatisfied True False True := by
  intro _
  exact Or.inr trivial

example : ¬ reviewOrganizationSatisfied True False False := by
  intro satisfied
  exact (satisfied trivial).elim id id

end LocalLaw.«天津市».«天津市中医药条例»


/- 《天津市中医药条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
-/

namespace LocalLaw.«天津市».«本级».«天津市中医药条例».Extra10

/- 原文
第十条　本市健全与北京市、河北省等地区中医药发展合作交流机制，共建中医药传承创新发展平台，推进区域中医药服务、产业、教育、科研等协同发展。
-/

/- 京津冀等地区中医药发展的交流合作。建立区域合作机制并推动传统医药传承平台及服务产业教育科研协同 -/
def regionalTraditionalMedicineCooperation (regionalPartner traditionalMedicineCooperation jointPlatform coordinatedSectorDevelopment : Bool) : Bool :=
  regionalPartner && traditionalMedicineCooperation && jointPlatform && coordinatedSectorDevelopment

theorem regionalTraditionalMedicineCooperationBoundary :
    regionalTraditionalMedicineCooperation true true true true = true ∧ regionalTraditionalMedicineCooperation true true true false = false := by decide

example : regionalTraditionalMedicineCooperation true true true true = true := by decide
example : regionalTraditionalMedicineCooperation true true true false = false := by decide

/- 原文
第二十七条　本市鼓励医疗机构根据临床用药需要依法配制和使用中药制剂，支持以中药制剂为基础研制中药新药。
市药监部门应当优化中药制剂注册和备案管理，促进中药制剂研发和合理使用。医疗机构配制的中药制剂品种，应当依法取得制剂批准文号。仅应用传统工艺配制的中药制剂品种，向市药监部门备案后即可配制，不需要取得制剂批准文号。
医疗机构委托配制中药制剂的，应当委托取得药品生产许可证并通过药品生产质量管理规范符合性检查的药品生产企业，或者取得医疗机构制剂许可证的其他医疗机构。委托配制中药制剂，应当向市药监部门备案。
-/

/- 中药制剂的行政准入和委托备案。原则依法获得批准，法定例外履行备案；委托须符合法定资质并向市药监部门备案 -/
def traditionalPreparationAdministrativeFiling (medicalInstitution nonEntrusted approvalNumber traditionalProcessException filedWithMunicipalRegulator entrusted qualifiedProvider : Bool) : Bool :=
  medicalInstitution && ((nonEntrusted && (approvalNumber || (traditionalProcessException && filedWithMunicipalRegulator))) || (entrusted && qualifiedProvider && filedWithMunicipalRegulator))

theorem traditionalPreparationAdministrativeFilingBoundary :
    traditionalPreparationAdministrativeFiling true true true true true true true = true ∧ traditionalPreparationAdministrativeFiling false true true true true true true = false := by decide

example : traditionalPreparationAdministrativeFiling true true true true true true true = true := by decide
example : traditionalPreparationAdministrativeFiling false true true true true true true = false := by decide

/- 原文
第四十条　本市鼓励科研机构、高等学校、医疗机构等运用现代科学技术和传统中医药研究方法，加强对中医药文献、中医药专家的学术思想和诊疗经验以及民间中医药技术方法的整理、研究和利用。
本市支持企业基于经典名方、名中医经验方、医疗机构中药制剂的新药研发，运用新技术、新工艺、新剂型改进已上市中药品种，开展中医医疗器械和中药制药设备研发。
-/

/- 中医药文献和经验研究的鼓励。鼓励条列科研高校医疗机构对文献理论经验及民间传统资料整理研究利用 -/
def traditionalMedicineArchivalResearch (researchUniversityOrMedicalInstitution historicalLiterature expertExperience folkTraditionArchive organizes studies uses : Bool) : Bool :=
  researchUniversityOrMedicalInstitution && (historicalLiterature || expertExperience || folkTraditionArchive) && (organizes || studies || uses)

theorem traditionalMedicineArchivalResearchBoundary :
    traditionalMedicineArchivalResearch true true true true true true true = true ∧ traditionalMedicineArchivalResearch false true true true true true true = false := by decide

example : traditionalMedicineArchivalResearch true true true true true true true = true := by decide
example : traditionalMedicineArchivalResearch false true true true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市中医药条例».Extra10
