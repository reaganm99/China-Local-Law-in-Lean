import Std

/- 《呼和浩特市烟花爆竹安全管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市烟花爆竹安全管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，预防爆炸、火灾等事故发生，防治环境污染，保障公共安全和人身、财产安全，营造文明、和谐、健康的社会风尚，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的环境与社会风尚。防治环境污染及营造文明和谐健康的社会风尚均列入目的 -/
def art1CivicPurposes (pollutionPrevention civicCulture : Bool) : Bool :=
  pollutionPrevention && civicCulture

theorem art1NeedsSocialPurpose (pollutionPrevention : Bool) :
    art1CivicPurposes pollutionPrevention false = false := by
  cases pollutionPrevention <;> decide

example : art1CivicPurposes true true = true := by decide
example : art1CivicPurposes false true = false := by decide

/- 原文
第四条　市、旗县区人民政府应当加强对烟花爆竹安全管理工作的领导，建立健全协调机制，所需经费列入本级财政预算。
-/

/- 本级财政预算。所需经费应列入本级财政预算 -/
def art4BudgetCovers (required appropriatedAtSameLevel : Nat) : Bool :=
  decide (required ≤ appropriatedAtSameLevel)

theorem art4BudgetShortfall (required appropriatedAtSameLevel : Nat)
    (shortfall : appropriatedAtSameLevel < required) :
    art4BudgetCovers required appropriatedAtSameLevel = false := by
  exact decide_eq_false (Nat.not_le_of_lt shortfall)

example : art4BudgetCovers 10 10 = true := by decide
example : art4BudgetCovers 10 9 = false := by decide

/- 原文
第七条　任何单位和个人有权对违法生产、经营、运输、储存、燃放烟花爆竹的行为进行举报，有关机关接到举报后应当及时处理并向举报人反馈，对举报人的信息应当予以保密。
-/

/- 机关接报后的程序。机关接到举报后及时处理、向举报人反馈并保护举报人信息 -/
def art7ReportResponse (received timely feedback confidential : Bool) : Bool :=
  !received || (timely && feedback && confidential)

theorem art7FeedbackRequired (timely confidential : Bool) :
    art7ReportResponse true timely false confidential = false := by
  cases timely <;> cases confidential <;> decide

example : art7ReportResponse true true true true = true := by decide
example : art7ReportResponse true true true false = false := by decide

/- 原文
第二十条　市、旗县区人民政府可以根据实际情况确定禁止燃放烟花爆竹的时段和区域，并可以根据本行政区域的实际情况予以调整。
土默特左旗、托克托县、和林格尔县、清水河县、武川县禁止燃放的时段和区域由旗县人民政府确定，并及时向市人民政府报告。
新城区、回民区、玉泉区、赛罕区禁止燃放的时段和区域可以由市人民政府确定。重大庆典活动或者春节等传统节日期间，经市人民政府确定，可以在指定的时段和区域内燃放烟花爆竹。
确定和调整禁止燃放时段和区域应当向社会公布。
-/

/- 末款的向社会公布义务。确定或调整相关安排均须向社会公布 -/
def art20PublicationSatisfied (determined adjusted published : Bool) : Bool :=
  !(determined || adjusted) || published

theorem art20AdjustmentRequiresPublication (determined : Bool) :
    art20PublicationSatisfied determined true false = false := by
  cases determined <;> decide

example : art20PublicationSatisfied true false true = true := by decide
example : art20PublicationSatisfied true false false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市烟花爆竹安全管理条例»


/- 《呼和浩特市烟花爆竹安全管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市烟花爆竹安全管理条例».Extra3

/- 原文
第三条　烟花爆竹安全管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持安全第一、预防为主、综合治理，政府主导、属地管理、部门联动，企业主责、公众参与、社会共治的原则。
-/

/- 安全管理原则。条文规定领导、工作主线、风险治理和政府、部门、企业、公众的治理安排。 -/
def fireworksGovernance (partyLeadership nationalCommunityAwareness safetyFirst preventionFirst comprehensiveGovernance governmentLeadership territorialManagement agencyCoordination enterprisePrimaryResponsibility publicParticipation socialCoGovernance : Bool) : Bool :=
  partyLeadership && nationalCommunityAwareness && safetyFirst && preventionFirst && comprehensiveGovernance && governmentLeadership && territorialManagement && agencyCoordination && enterprisePrimaryResponsibility && publicParticipation && socialCoGovernance

theorem fireworksGovernanceIff (partyLeadership nationalCommunityAwareness safetyFirst preventionFirst comprehensiveGovernance governmentLeadership territorialManagement agencyCoordination enterprisePrimaryResponsibility publicParticipation socialCoGovernance : Bool) :
    fireworksGovernance partyLeadership nationalCommunityAwareness safetyFirst preventionFirst comprehensiveGovernance governmentLeadership territorialManagement agencyCoordination enterprisePrimaryResponsibility publicParticipation socialCoGovernance = true ↔ partyLeadership = true ∧ nationalCommunityAwareness = true ∧ safetyFirst = true ∧ preventionFirst = true ∧ comprehensiveGovernance = true ∧ governmentLeadership = true ∧ territorialManagement = true ∧ agencyCoordination = true ∧ enterprisePrimaryResponsibility = true ∧ publicParticipation = true ∧ socialCoGovernance = true := by
  simp [fireworksGovernance, Bool.and_eq_true, and_assoc]

example : fireworksGovernance true true true true true true true true true true true = true := by decide
example : fireworksGovernance false true true true true true true true true true true = false := by decide
example : fireworksGovernance true false true true true true true true true true true = false := by decide
example : fireworksGovernance true true false true true true true true true true true = false := by decide
example : fireworksGovernance true true true false true true true true true true true = false := by decide
example : fireworksGovernance true true true true false true true true true true true = false := by decide
example : fireworksGovernance true true true true true false true true true true true = false := by decide
example : fireworksGovernance true true true true true true false true true true true = false := by decide
example : fireworksGovernance true true true true true true true false true true true = false := by decide
example : fireworksGovernance true true true true true true true true false true true = false := by decide
example : fireworksGovernance true true true true true true true true true false true = false := by decide
example : fireworksGovernance true true true true true true true true true true false = false := by decide

/- 原文
第九条　禁止任何单位和个人在本市行政区域内非法生产烟花爆竹。
-/

/- 非法生产禁止范围。本市内任何单位或个人均不得非法生产烟花爆竹。 -/
def fireworksManufactureBanned (insideCity unlawfulManufacture : Bool) : Bool :=
  insideCity && unlawfulManufacture
theorem unlawfulFireworksManufactureBan (insideCity unlawfulManufacture : Bool) :
    fireworksManufactureBanned insideCity unlawfulManufacture = true ↔
    insideCity = true ∧ unlawfulManufacture = true := by simp [fireworksManufactureBanned, Bool.and_eq_true]
example : fireworksManufactureBanned true true = true := by decide
example : fireworksManufactureBanned false true = false := by decide

/- 原文
第十八条　禁止携带烟花爆竹搭乘公共交通工具。
禁止托运、邮寄、快递烟花爆竹或者在托运、邮寄、快递的行李、包裹和邮件中夹带烟花爆竹。
-/

/- 交通和托寄禁止。禁止携带烟花爆竹乘公共交通，禁止托运、邮寄、快递或在相关行李、包裹、邮件中夹带。 -/
inductive TransportMode where
  | carriedOnPublicTransport | consign | mail | express | includedInConsignedLuggage
  | includedInMail | includedInExpressParcel | other
  deriving DecidableEq
def fireworksCarriageBanned (containsFireworks : Bool) (mode : TransportMode) : Bool :=
  containsFireworks && (mode != .other)
theorem fireworksCarriageBanIff (containsFireworks : Bool) (mode : TransportMode) :
    fireworksCarriageBanned containsFireworks mode = true ↔ containsFireworks = true ∧ mode ≠ .other := by
  cases containsFireworks <;> cases mode <;> decide
example : fireworksCarriageBanned true .includedInMail = true := by decide
example : fireworksCarriageBanned false .mail = false := by decide

/- 原文
第十九条　下列地点禁止燃放烟花爆竹：
（一）文物保护单位、博物馆、档案馆安全保护区内；
（二）车站、码头、机场、轨道交通等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、销售、储存单位以及周边距离100米范围内；
（四）大型能源动力设施，水利设施，水、电、燃气、热力供应设施以及输变电设施安全保护区内；
（五）医疗机构、幼儿园、中小学校、敬老院；
（六）军事禁区、军事设施保护区；
（七）山林、草原、苗圃等重点防火区；
（八）隧道、立交桥、过街天桥、地下管道、地下行人道、防空洞、竖井；
（九）建筑物内、屋顶、阳台、窗台、楼道等场所；
（十）市、旗县区人民政府规定的禁止燃放烟花爆竹的其他地点。
前款规定禁止燃放烟花爆竹的地点，由有关单位设置明显的禁止燃放警示标志，并负责管理。
-/

/- 禁放地点和管理义务。模型按原文分类核对禁放地点；有关单位设置明显禁放警示标志并负责管理。 -/
inductive DischargeSite where
  | heritageMuseumOrArchiveProtectedArea | transportHubOrRailProtectedArea
  | flammableOrExplosiveGoodsOperator | aroundFlammableOrExplosiveGoodsOperator (metres : Nat)
  | infrastructureProtectedArea | healthSchoolChildcareOrEldercare
  | militaryProhibitedOrProtectedArea | keyFirePreventionArea | listedTransitStructure
  | buildingRoofBalconyWindowsillOrCorridor | governmentDesignated | other

def fireworksDischargeBanned : DischargeSite → Bool
  | .aroundFlammableOrExplosiveGoodsOperator metres => decide (metres ≤ 100)
  | .other => false
  | _ => true

def fireworksSiteManagement (site : DischargeSite) (conspicuousSign managed : Bool) : Bool :=
  !fireworksDischargeBanned site || (conspicuousSign && managed)

theorem fireworksRadiusBoundary (metres : Nat) :
    fireworksDischargeBanned (.aroundFlammableOrExplosiveGoodsOperator metres) = true ↔ metres ≤ 100 := by
  simp [fireworksDischargeBanned]

example : fireworksDischargeBanned (.aroundFlammableOrExplosiveGoodsOperator 100) = true := by decide
example : fireworksDischargeBanned (.aroundFlammableOrExplosiveGoodsOperator 101) = false := by decide
example : fireworksSiteManagement .governmentDesignated true false = false := by decide

/- 原文
第二十五条　鼓励村（居）民委员会和业主委员会依法将燃放烟花爆竹的相关内容纳入村规民约、居民公约、管理规约，倡导不燃放、少燃放或者指定地点燃放，劝阻违法燃放行为，引导村民、居民、业主依法、安全、文明燃放烟花爆竹。
-/

/- 基层自治倡导。鼓励有关委员会依法纳入自治规约，倡导少放、不放或定点燃放，劝阻违法并引导合法、安全、文明燃放。 -/
def fireworksLocalGovernance (eligibleCommittee lawfulInclusionInLocalRules advocatesReducedOrDesignatedUse discouragesUnlawfulUse promotesLawfulSafeCivilUse : Bool) : Bool :=
  eligibleCommittee && lawfulInclusionInLocalRules && advocatesReducedOrDesignatedUse && discouragesUnlawfulUse && promotesLawfulSafeCivilUse

theorem fireworksLocalGovernanceIff (eligibleCommittee lawfulInclusionInLocalRules advocatesReducedOrDesignatedUse discouragesUnlawfulUse promotesLawfulSafeCivilUse : Bool) :
    fireworksLocalGovernance eligibleCommittee lawfulInclusionInLocalRules advocatesReducedOrDesignatedUse discouragesUnlawfulUse promotesLawfulSafeCivilUse = true ↔ eligibleCommittee = true ∧ lawfulInclusionInLocalRules = true ∧ advocatesReducedOrDesignatedUse = true ∧ discouragesUnlawfulUse = true ∧ promotesLawfulSafeCivilUse = true := by
  simp [fireworksLocalGovernance, Bool.and_eq_true, and_assoc]

example : fireworksLocalGovernance true true true true true = true := by decide
example : fireworksLocalGovernance false true true true true = false := by decide
example : fireworksLocalGovernance true false true true true = false := by decide
example : fireworksLocalGovernance true true false true true = false := by decide
example : fireworksLocalGovernance true true true false true = false := by decide
example : fireworksLocalGovernance true true true true false = false := by decide

/- 原文
第二十七条　违反本条例规定的行为，《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 具体处罚优先适用。已有相关法律法规具体处罚规定的，从其规定。 -/
def followsExistingFireworksPenalty (localViolation environmentalCode safetyRegulation otherLaw : Bool) : Bool :=
  localViolation && (environmentalCode || safetyRegulation || otherLaw)
theorem fireworksPenaltyReferenceIff (localViolation environmentalCode safetyRegulation otherLaw : Bool) :
    followsExistingFireworksPenalty localViolation environmentalCode safetyRegulation otherLaw = true ↔
    localViolation = true ∧ (environmentalCode = true ∨ safetyRegulation = true ∨ otherLaw = true) := by
  simp [followsExistingFireworksPenalty, Bool.and_eq_true, Bool.or_eq_true, or_assoc]
example : followsExistingFireworksPenalty true false true false = true := by decide
example : followsExistingFireworksPenalty true false false false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市烟花爆竹安全管理条例».Extra3
