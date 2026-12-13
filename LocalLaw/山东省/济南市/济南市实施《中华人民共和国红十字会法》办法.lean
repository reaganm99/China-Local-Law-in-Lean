import Std

/- 《济南市实施《中华人民共和国红十字会法》办法》
济南市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
-/

namespace LocalLaw.«山东省».«济南市».«济南市实施《中华人民共和国红十字会法》办法»

/- 原文
第一条　根据《中华人民共和国红十字会法》，结合本市实际，制定本办法。
-/

/- 制定依据及本市实际。该细则条文列明红十字会法为制定依据，并结合本市实际。 -/
def localLegislativeBasis (basedOnRedCrossLaw : Bool) (reflectsLocalConditions : Bool) : Prop :=
  basedOnRedCrossLaw = true ∧ reflectsLocalConditions = true

theorem localLegislativeBasisCharacterization (basedOnRedCrossLaw : Bool) (reflectsLocalConditions : Bool) :
    localLegislativeBasis basedOnRedCrossLaw reflectsLocalConditions ↔ basedOnRedCrossLaw = true ∧ reflectsLocalConditions = true := by
  rfl

example : localLegislativeBasis true true := by
  unfold localLegislativeBasis
  decide

example : ¬ localLegislativeBasis true false := by
  unfold localLegislativeBasis
  decide

/- 原文
第二条　市、县（市、区）红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体。
-/

/- 地方组织的行政层级。选取市级与县级两类红十字会作为中国红十字会地方组织。 -/
def localRedCrossTier (municipalTier : Bool) (countyTier : Bool) : Prop :=
  municipalTier = true ∨ countyTier = true

theorem localRedCrossTierCharacterization (municipalTier : Bool) (countyTier : Bool) :
    localRedCrossTier municipalTier countyTier ↔ municipalTier = true ∨ countyTier = true := by
  rfl

example : localRedCrossTier false true := by
  unfold localRedCrossTier
  decide

example : ¬ localRedCrossTier false false := by
  unfold localRedCrossTier
  decide

/- 原文
第三条　本市红十字会发扬人道主义精神，保护人的生命和健康，为促进和平进步事业服务。
-/

/- 人道主义及和平进步宗旨。条文列明发扬人道主义精神及服务和平进步事业。 -/
def humanitarianPurposes (promotesHumanitarianSpirit : Bool) (servesPeaceAndProgress : Bool) : Prop :=
  promotesHumanitarianSpirit = true ∧ servesPeaceAndProgress = true

theorem humanitarianPurposesCharacterization (promotesHumanitarianSpirit : Bool) (servesPeaceAndProgress : Bool) :
    humanitarianPurposes promotesHumanitarianSpirit servesPeaceAndProgress ↔ promotesHumanitarianSpirit = true ∧ servesPeaceAndProgress = true := by
  rfl

example : humanitarianPurposes true true := by
  unfold humanitarianPurposes
  decide

example : ¬ humanitarianPurposes true false := by
  unfold humanitarianPurposes
  decide

/- 原文
第八条　市红十字会积极发展同国（境）内、外地方红十字和红新月组织的友好合作关系。
-/

/- 友好合作对象。市红十字会的合作对象包含境内外地方红十字与红新月组织。 -/
def friendlyCooperationPartner (localRedCrossOrganization : Bool) (localRedCrescentOrganization : Bool) : Prop :=
  localRedCrossOrganization = true ∨ localRedCrescentOrganization = true

theorem friendlyCooperationPartnerCharacterization (localRedCrossOrganization : Bool) (localRedCrescentOrganization : Bool) :
    friendlyCooperationPartner localRedCrossOrganization localRedCrescentOrganization ↔ localRedCrossOrganization = true ∨ localRedCrescentOrganization = true := by
  rfl

example : friendlyCooperationPartner false true := by
  unfold friendlyCooperationPartner
  decide

example : ¬ friendlyCooperationPartner false false := by
  unfold friendlyCooperationPartner
  decide

/- 原文
第十条　本市红十字会经费的主要来源：
（一）红十字会会员缴纳的会费；
（二）接受国内外组织和个人捐赠的款物；
（三）红十字会的动产和不动产收入；
（四）同级人民政府的拨款。
-/

/- 会费及同级政府拨款。从列举来源中取会费和同级政府拨款两项。 -/
def duesOrGovernmentFunding (memberDues : Bool) (sameLevelGovernmentFunding : Bool) : Prop :=
  memberDues = true ∨ sameLevelGovernmentFunding = true

theorem duesOrGovernmentFundingCharacterization (memberDues : Bool) (sameLevelGovernmentFunding : Bool) :
    duesOrGovernmentFunding memberDues sameLevelGovernmentFunding ↔ memberDues = true ∨ sameLevelGovernmentFunding = true := by
  rfl

example : duesOrGovernmentFunding false true := by
  unfold duesOrGovernmentFunding
  decide

example : ¬ duesOrGovernmentFunding false false := by
  unfold duesOrGovernmentFunding
  decide

/- 原文
第十七条　在自然灾害和突发事件中，标有红十字标志执行救助任务的交通、运输工具，通过收费的道路、桥梁、渡口等交通设施时，免交费用，并优先通行；佩戴红十字标志执行救助任务的人员，免费优先使用公用通讯工具。
-/

/- 救助交通运输工具通行待遇条件。在自然灾害或突发事件背景下，通过收费设施的交通运输工具须具有红十字标志并执行救助任务。 -/
def reliefVehiclePassage (hasRedCrossMark : Bool) (onReliefAssignment : Bool) : Prop :=
  hasRedCrossMark = true ∧ onReliefAssignment = true

theorem reliefVehiclePassageCharacterization (hasRedCrossMark : Bool) (onReliefAssignment : Bool) :
    reliefVehiclePassage hasRedCrossMark onReliefAssignment ↔ hasRedCrossMark = true ∧ onReliefAssignment = true := by
  rfl

example : reliefVehiclePassage true true := by
  unfold reliefVehiclePassage
  decide

example : ¬ reliefVehiclePassage true false := by
  unfold reliefVehiclePassage
  decide

/- 原文
第二十条　对红十字工作做出显著成绩的先进集体和先进会员、志愿工作者，由市红十字会给予表彰。
对本市红十字救助事业和其他人道主义服务活动做出重大贡献者，由市红十字会授予荣誉会员称号，并颁发证书、证章。
-/

/- 荣誉会员授予的贡献条件。重大贡献可以针对本市红十字救助事业或其他人道主义服务活动。 -/
def honoraryMembershipContribution (majorReliefContribution : Bool) (majorHumanitarianContribution : Bool) : Prop :=
  majorReliefContribution = true ∨ majorHumanitarianContribution = true

theorem honoraryMembershipContributionCharacterization (majorReliefContribution : Bool) (majorHumanitarianContribution : Bool) :
    honoraryMembershipContribution majorReliefContribution majorHumanitarianContribution ↔ majorReliefContribution = true ∨ majorHumanitarianContribution = true := by
  rfl

example : honoraryMembershipContribution false true := by
  unfold honoraryMembershipContribution
  decide

example : ¬ honoraryMembershipContribution false false := by
  unfold honoraryMembershipContribution
  decide

end LocalLaw.«山东省».«济南市».«济南市实施《中华人民共和国红十字会法》办法»
