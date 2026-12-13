import Std

/- 《黄南藏族自治州城乡社区治理促进条例》
黄南藏族自治州人民代表大会 · 索引公布日 2022-09-06，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州城乡社区治理促进条例»

/- 原文
第六条　州、县（市）人民政府发展改革、财政、民政、卫生健康、教育、民族宗教、公安、应急、司法行政、自然资源、生态环境、住房和城乡建设、文体旅游广电、市场监督管理、农业农村、乡村振兴、林业和草原、信访等部门，应当按照各自职责和本条例规定做好城乡社区治理相关工作。
-/

/- 州、县（市）人民政府部门的职责。有关部门按各自职责和本条例规定办理城乡社区治理工作。 -/
def departmentGovernanceCompliance (withinDuties compliesWithRegulation : Bool) : Bool :=
  withinDuties && compliesWithRegulation

theorem departmentGovernanceComplianceApplies (withinDuties compliesWithRegulation : Bool) :
    departmentGovernanceCompliance withinDuties compliesWithRegulation = (withinDuties && compliesWithRegulation) := by
  rfl

example : departmentGovernanceCompliance true true = true := by decide
example : departmentGovernanceCompliance false true = false := by decide

/- 原文
第十九条　城乡社区应当组织开展平安村庄、平安社区创建活动，加强治安防控网建设，建立治安联防队伍，推行治安联防、平安联创工作机制，建设平安和谐幸福城乡社区。
-/

/- 社区创建活动的组织职责。城乡社区应组织开展平安村庄、平安社区创建活动。 -/
def communityInitiativeDuty (isUrbanOrRuralCommunity isCreationActivity : Bool) : Bool :=
  isUrbanOrRuralCommunity && isCreationActivity

theorem communityInitiativeDutyApplies (isUrbanOrRuralCommunity isCreationActivity : Bool) :
    communityInitiativeDuty isUrbanOrRuralCommunity isCreationActivity = (isUrbanOrRuralCommunity && isCreationActivity) := by
  rfl

example : communityInitiativeDuty true true = true := by decide
example : communityInitiativeDuty true false = false := by decide

/- 原文
第二十条　城乡社区应当协助公安、司法行政、民政、卫生健康等部门开展禁毒戒毒、社区矫正、安置帮教和易肇事肇祸精神障碍患者、流动人口、出租房屋管理等工作。
-/

/- 出租房屋和流动人口管理协助。城乡社区应协助有关部门开展流动人口和出租房屋管理工作。 -/
def communityManagementAssistance (isCommunity floatingPopulation rentalHousing : Bool) : Bool :=
  isCommunity && (floatingPopulation || rentalHousing)

theorem communityManagementAssistanceApplies (isCommunity floatingPopulation rentalHousing : Bool) :
    communityManagementAssistance isCommunity floatingPopulation rentalHousing = (isCommunity && (floatingPopulation || rentalHousing)) := by
  rfl

example : communityManagementAssistance true false true = true := by decide
example : communityManagementAssistance true false false = false := by decide

/- 原文
第二十二条　城乡社区应当教育引导村(居)民不得以"赔命价、赔血价"等方式自行化解矛盾纠纷，阻碍司法机关执行公务。
-/

/- 社区教育引导职责。城乡社区应就条款所列方式自行化解矛盾纠纷、阻碍司法机关执行公务的行为教育引导村（居）民。 -/
def communityEducationDuty (isCommunity concernsSpecifiedConduct : Bool) : Bool :=
  isCommunity && concernsSpecifiedConduct

theorem communityEducationDutyApplies (isCommunity concernsSpecifiedConduct : Bool) :
    communityEducationDuty isCommunity concernsSpecifiedConduct = (isCommunity && concernsSpecifiedConduct) := by
  rfl

example : communityEducationDuty true true = true := by decide
example : communityEducationDuty true false = false := by decide

/- 原文
第三十五条　城乡社区可以依托社区综合服务设施建立志愿者服务站点，搭建志愿者、服务对象和服务项目对接平台，引导社会力量开展以家政服务、文体活动、心理疏导、医疗保健、法律服务、安全宣传教育等内容的社区志愿服务。
-/

/- 社区志愿服务站点建设。城乡社区可以依托社区综合服务设施建立志愿者服务站点。 -/
def volunteerStationAuthorization (isCommunity usesCommunityFacilities : Bool) : Bool :=
  isCommunity && usesCommunityFacilities

theorem volunteerStationAuthorizationApplies (isCommunity usesCommunityFacilities : Bool) :
    volunteerStationAuthorization isCommunity usesCommunityFacilities = (isCommunity && usesCommunityFacilities) := by
  rfl

example : volunteerStationAuthorization true true = true := by decide
example : volunteerStationAuthorization true false = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州城乡社区治理促进条例»
