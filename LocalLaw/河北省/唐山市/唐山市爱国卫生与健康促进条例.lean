import Std

/- 《唐山市爱国卫生与健康促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2024-07-29，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市爱国卫生与健康促进条例»

/- 原文
第六条　每年四月全国爱国卫生月期间，本市集中组织开展环境卫生整治、病媒生物预防控制、健康知识和技能普及等爱国卫生与健康促进活动。
对在爱国卫生与健康促进工作中成绩显著的单位和个人，应当依据国家和省、市有关规定给予表彰和奖励。
-/

/- 第二款表彰和奖励。单位和个人在规定工作中成绩显著的，应依国家和省、市有关规定予以表彰和奖励。 -/
inductive RecognitionRecipient where
  | organization
  | individual
  | other
  deriving DecidableEq

def recognitionRequired (recipient : RecognitionRecipient) (distinguished : Bool) : Bool :=
  distinguished && (decide (recipient = .organization) || decide (recipient = .individual))

theorem recognitionRequiresDistinguishedResults (recipient : RecognitionRecipient) :
    recognitionRequired recipient false = false := by
  simp [recognitionRequired]

example : recognitionRequired .individual true = true := by decide
example : recognitionRequired .organization false = false := by decide

/- 原文
第十五条　推动农村卫生户厕、城乡公共厕所和学校、旅游景点、农贸市场、医疗卫生机构、交通场站等重点场所厕所的改造建设，强化运营维护管理和厕所粪污治理，促进人民群众健康文明习惯养成和生活品质提升。
公共厕所改造建设应当按照国家有关标准科学设置男女厕位比例。
-/

/- 第二款公共厕所改造建设的厕位比例。公共厕所改造建设应按国家有关标准设置男女厕位比例。 -/
def ratioStandardApplies (publicRestroom construction renovation : Bool) : Bool :=
  publicRestroom && (construction || renovation)

theorem eitherPublicRestroomProjectTriggersStandard (construction renovation : Bool) :
    ratioStandardApplies true construction renovation = (construction || renovation) := by
  simp [ratioStandardApplies]

example : ratioStandardApplies true false true = true := by decide
example : ratioStandardApplies false false true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市爱国卫生与健康促进条例»


/- 《唐山市爱国卫生与健康促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2024-07-29，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市爱国卫生与健康促进条例».Extra21

/- 原文
第二十一条　加快推进健康村（社区）、健康单位、健康学校、健康家庭等健康细胞建设，全面推进健康乡镇、健康县区、健康城市建设，针对本地居民突出的健康问题，在健康生活、健康环境、健康服务等方面实施重点健康治理项目，开展健康干预行动。
-/

/- 地方健康促进。推进健康单元和各级地域建设，围绕本地突出健康问题开展生活环境服务治理及干预。 -/
def localHealthPromotion (buildsHealthyCommunityOrganizationsSchoolsAndFamilies buildsHealthyTownshipsCountiesAndCity targetsLocalProminentHealthIssues coversHealthyLivingEnvironmentAndServices implementsInterventions : Bool) : Bool :=
  buildsHealthyCommunityOrganizationsSchoolsAndFamilies && buildsHealthyTownshipsCountiesAndCity && targetsLocalProminentHealthIssues && coversHealthyLivingEnvironmentAndServices && implementsInterventions

theorem localHealthPromotionIff (buildsHealthyCommunityOrganizationsSchoolsAndFamilies buildsHealthyTownshipsCountiesAndCity targetsLocalProminentHealthIssues coversHealthyLivingEnvironmentAndServices implementsInterventions : Bool) :
    localHealthPromotion buildsHealthyCommunityOrganizationsSchoolsAndFamilies buildsHealthyTownshipsCountiesAndCity targetsLocalProminentHealthIssues coversHealthyLivingEnvironmentAndServices implementsInterventions = true ↔ buildsHealthyCommunityOrganizationsSchoolsAndFamilies = true ∧ buildsHealthyTownshipsCountiesAndCity = true ∧ targetsLocalProminentHealthIssues = true ∧ coversHealthyLivingEnvironmentAndServices = true ∧ implementsInterventions = true := by
  simp [localHealthPromotion, Bool.and_eq_true, and_assoc]

example : localHealthPromotion true true true true true = true := by decide
example : localHealthPromotion false true true true true = false := by decide
example : localHealthPromotion true false true true true = false := by decide
example : localHealthPromotion true true false true true = false := by decide
example : localHealthPromotion true true true false true = false := by decide
example : localHealthPromotion true true true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市爱国卫生与健康促进条例».Extra21
