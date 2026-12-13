import Std

/- 《商洛市陕南民歌保护传承发展条例》
商洛市人民代表大会常务委员会 · 索引公布日 2024-12-04，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市陕南民歌保护传承发展条例»

/- 原文
第四条　陕南民歌保护传承发展坚持党的领导、政府主导、社会参与、区域协作、依法保障的原则。
-/

/- 保护传承发展原则。保护传承发展须坚持党的领导、政府主导、社会参与、区域协作、依法保障。 -/
def followsProtectionPrinciples (partyLeadership governmentLeadership participation regionalCollaboration legalSafeguards : Bool) : Bool :=
  partyLeadership && governmentLeadership && participation && regionalCollaboration && legalSafeguards

theorem principles_require_regional_collaboration (p g s l : Bool) :
    followsProtectionPrinciples p g s false l = false := by
  simp [followsProtectionPrinciples]
example : followsProtectionPrinciples true true true true true = true := by decide
example : followsProtectionPrinciples true false true true true = false := by decide

/- 原文
第十一条　市文化主管部门应当建立陕南民歌资源数据库和信息共享交流平台，采用文字、图片、音频、视频、数字化多媒体等形式，对陕南民歌进行真实、系统、全面的保存、展示和传播。
陕南民歌档案及相关数据信息应当公开，便于公众查阅，依法应当保密的除外。
-/

/- 数据库和档案公开。市文化主管部门须建立资源数据库及共享交流平台。档案和相关数据原则上公开，依法保密的除外。 -/
def infrastructureEstablished (database sharingPlatform : Bool) : Bool :=
  database && sharingPlatform

def archiveDisclosureRequired (archiveOrRelatedData legallyConfidential : Bool) : Bool :=
  archiveOrRelatedData && !legallyConfidential

theorem confidential_archive_is_exempt (covered : Bool) :
    archiveDisclosureRequired covered true = false := by cases covered <;> decide
example : archiveDisclosureRequired true false = true := by decide
example : archiveDisclosureRequired false false = false := by decide

/- 原文
第十三条　市、县（区）教育主管部门应当会同文化主管部门开展陕南民歌普及活动，推动开展陕南民歌进校园活动，鼓励学校成立陕南民歌社团，开设兴趣班（课），与陕南民歌演出团体、代表性传承人合作开展普及活动。
市、县（区）教育主管部门可以根据实际情况，将陕南民歌列入音乐教师岗前培训内容，推动陕南民歌后备人才培养。
支持相关高等学校、职业学校建设陕南民歌人才培养基地。鼓励陕南民歌表演团体和高等学校、职业学校开展人才联合培养。支持有条件的陕南民歌表演团体开展培训活动。
-/

/- 教育普及与教师培训。市、县（区）教育主管部门应会同文化主管部门开展普及，并可根据实际情况将民歌列入音乐教师岗前培训。 -/
structure EducationProgram where
  culturalDepartmentParticipates : Bool
  outreachConducted : Bool
  includedInTeacherTraining : Bool

def jointOutreachFulfilled (program : EducationProgram) : Bool :=
  program.culturalDepartmentParticipates && program.outreachConducted

theorem joint_outreach_can_be_met_without_training :
    jointOutreachFulfilled ⟨true, true, false⟩ = true := by decide
example : jointOutreachFulfilled ⟨true, true, true⟩ = true := by decide
example : jointOutreachFulfilled ⟨false, true, true⟩ = false := by decide

/- 原文
第十八条　公民、法人和其他组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与陕南民歌保护传承发展的，依法享受税收优惠。
-/

/- 参与及税收优惠。公民、法人和其他组织以捐赠、资助等方式参与保护传承发展的，税收优惠依法适用。 -/
def eligibleForTaxBenefit (participates satisfiesTaxLaw : Bool) : Bool :=
  participates && satisfiesTaxLaw

theorem tax_benefit_requires_legal_conditions (participates : Bool) :
    eligibleForTaxBenefit participates false = false := by cases participates <;> decide
example : eligibleForTaxBenefit true true = true := by decide
example : eligibleForTaxBenefit false true = false := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市陕南民歌保护传承发展条例»
