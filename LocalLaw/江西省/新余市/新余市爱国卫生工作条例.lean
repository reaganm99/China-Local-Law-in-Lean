import Std

/- 《新余市爱国卫生工作条例》
新余市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
-/

namespace LocalLaw.«江西省».«新余市».«新余市爱国卫生工作条例»

/- 原文
第一条　为加强爱国卫生工作，推进健康新余建设，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。目的条同时列出加强爱国卫生工作和推进健康新余建设。 -/
def recordsStatedPurposes (strengthensPatrioticHealthWork advancesHealthyXinyu : Bool) : Bool := strengthensPatrioticHealthWork && advancesHealthyXinyu
theorem recordsStatedPurposesBoth : recordsStatedPurposes true true = true := rfl
example : recordsStatedPurposes false true = false := rfl
example : recordsStatedPurposes true false = false := rfl

/- 原文
第三条　爱国卫生工作坚持以人民健康为中心，遵循党委领导、政府组织、部门协调、属地管理、单位负责、全民参与、科学治理、预防为主、群防群控的原则。
-/

/- 治理分工原则。治理分工的明示原则包括政府组织和部门协调。 -/
def recordsCoordinationPrinciples (governmentOrganizes departmentsCoordinate : Bool) : Bool := governmentOrganizes && departmentsCoordinate
theorem recordsCoordinationPrinciplesBoth : recordsCoordinationPrinciples true true = true := rfl
example : recordsCoordinationPrinciples false true = false := rfl
example : recordsCoordinationPrinciples true false = false := rfl

/- 原文
第十五条　个人应当尊重他人的健康权益，并遵守下列行为规范：
（一）保持个人和家庭卫生，维护公共场所卫生；
（二）增强节约意识，养成简约适度、绿色低碳的生活方式；
（三）文明用餐，推行合理膳食、公勺公筷，倡导光盘行动；
（四）遵守防疫规定，依法接受、配合相关调查、检验、采集样本、医学观察、隔离治疗等应急处置措施，如实提供相关信息；
（五）法律、法规规定应当遵守的其他行为规范。
-/

/- 第一项公共和家庭卫生。卫生行为规范同时要求保持个人与家庭卫生以及维护公共场所卫生。 -/
def meetsHygieneNorm (maintainsPersonalAndHouseholdHygiene maintainsPublicHygiene : Bool) : Bool := maintainsPersonalAndHouseholdHygiene && maintainsPublicHygiene
theorem meetsHygieneNormBoth : meetsHygieneNorm true true = true := rfl
example : meetsHygieneNorm false true = false := rfl
example : meetsHygieneNorm true false = false := rfl

/- 原文
第十六条　下列场所禁止吸烟：
（一）中小学校、幼儿园、托儿机构、青少年宫、青少年活动中心、教育培训机构、儿童福利院及妇幼保健院等未成年人集中活动的公共场所；
（二）医疗卫生机构、影剧院、图书馆、博物馆、候车室、科技馆、室内体育健身场馆、电梯轿厢、公共交通工具内等公共场所；
（三）法律、法规和县级以上人民政府确定的其他禁止吸烟的场所。
禁止吸烟的场所，其管理者或者经营者应当设置醒目的禁止吸烟标识和监管电话，确定专（兼）职人员对吸烟者进行劝阻，不得在禁止吸烟场所摆放吸烟器具。
-/

/- 第二款告示义务。禁烟场所的管理者或经营者须设置醒目禁烟标识和监管电话。 -/
def meetsNoSmokingDisplayDuty (prominentSign supervisionPhone : Bool) : Bool := prominentSign && supervisionPhone
theorem meetsNoSmokingDisplayDutyBoth : meetsNoSmokingDisplayDuty true true = true := rfl
example : meetsNoSmokingDisplayDuty false true = false := rfl
example : meetsNoSmokingDisplayDuty true false = false := rfl

/- 原文
第十九条　市、县（区）人民政府应当根据国家、省有关规定，结合本地实际，制定病媒生物预防控制管理办法。
市、县（区）人民政府卫生健康主管部门应当根据当地病媒生物活动规律和预防控制工作的需要，制定病媒生物预防控制工作计划，组织全社会开展以环境治理为主、药物防制为辅的病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行。
乡镇人民政府、街道办事处应当建立日常的病媒生物预防控制制度，组织本区域内的单位和个人开展卫生清洁，消除病媒生物的孳生条件，预防控制疾病发生。
-/

/- 第一款制定办法。市、县（区）政府制定办法应依据国家和省有关规定并结合本地实际。 -/
def meetsRulemakingBasis (followsNationalAndProvincialRules accountsForLocalFacts : Bool) : Bool := followsNationalAndProvincialRules && accountsForLocalFacts
theorem meetsRulemakingBasisBoth : meetsRulemakingBasis true true = true := rfl
example : meetsRulemakingBasis false true = false := rfl
example : meetsRulemakingBasis true false = false := rfl

/- 原文
第二十条　医疗卫生机构、学校、宾馆、住宅小区、旅游景区、交通场站、商场超市、粮食储备场所、食品生产经营场所、家畜家禽饲养场所、建筑工地、农（集）贸市场、废品收购站、垃圾转运站、市政管井、下水道等重点场所和设施的经营者或者管理者应当完善病媒生物预防控制措施，指定人员或者委托第三方经常性开展病媒生物的预防控制工作，将病媒生物密度控制在国家规定标准范围内。
-/

/- 重点场所组织责任。经营者或管理者可指定人员或委托第三方，承担经常性工作。 -/
def assignsRegularWork (designatesPersonnel commissionsThirdParty : Bool) : Bool := designatesPersonnel || commissionsThirdParty
theorem assignsRegularWorkSecond : assignsRegularWork false true = true := rfl
example : assignsRegularWork true false = true := rfl
example : assignsRegularWork false false = false := rfl

/- 原文
第二十一条　病媒生物预防控制工作实行单位责任制。机关、团体、企业事业单位和其他组织应当组织开展病媒生物预防控制活动，采取以环境治理为主、药物防治为辅的综合防控措施，将病媒生物密度控制在国家规定的标准范围内。
物业服务人应当负责其管理区域内公共场所、公用设施的病媒生物预防控制。
个人应当做好住宅内的病媒生物预防控制工作。
-/

/- 物业服务人责任范围。物业服务人对管理区域内的公共场所和公用设施承担责任。 -/
def coversManagedCommonAreas (coversPublicPlaces coversCommonFacilities : Bool) : Bool := coversPublicPlaces && coversCommonFacilities
theorem coversManagedCommonAreasBoth : coversManagedCommonAreas true true = true := rfl
example : coversManagedCommonAreas false true = false := rfl
example : coversManagedCommonAreas true false = false := rfl

/- 原文
第二十二条　市、县（区）疾病预防控制机构应当提供病媒生物预防控制技术指导和专业培训，制定并完善病媒生物预防控制应急预案，建立病媒生物监测网络，定期将监测结果报告本级卫生健康主管部门和上级疾病预防控制机构。
-/

/- 定期报告的接收方。定期监测报告应同时报送本级卫生健康主管部门和上级疾病预防控制机构。 -/
def reportsToRequiredRecipients (reportsToPeerHealthAuthority reportsToSuperiorAgency : Bool) : Bool := reportsToPeerHealthAuthority && reportsToSuperiorAgency
theorem reportsToRequiredRecipientsBoth : reportsToRequiredRecipients true true = true := rfl
example : reportsToRequiredRecipients false true = false := rfl
example : reportsToRequiredRecipients true false = false := rfl

/- 原文
第二十三条　从事病媒生物预防控制服务的专业机构提供的服务应当符合操作规程，保障人身安全。
从事病媒生物防制作业的专业人员应当具备防止病媒生物传播疾病的知识和技能。
-/

/- 专业服务的一般义务。专业机构提供服务应符合操作规程并保障人身安全。 -/
def meetsServiceDuties (observesProcedures protectsPersonalSafety : Bool) : Bool := observesProcedures && protectsPersonalSafety
theorem meetsServiceDutiesBoth : meetsServiceDuties true true = true := rfl
example : meetsServiceDuties false true = false := rfl
example : meetsServiceDuties true false = false := rfl

/- 原文
第二十七条　市、县（区）人民政府卫生健康主管部门应当协调相关部门加强对城乡饮用水卫生、改造厕所等工作的监督。
市、县（区）人民政府卫生健康主管部门应当每年定期组织开展杀灭病媒生物工作专项检查，市、县（区）人民政府农业农村等部门应当依法加强对病媒生物预防控制相关药物生产经营活动的管理。
-/

/- 第一款城乡卫生协调监督。协调有关部门的监督范围包括饮用水卫生和改造厕所。 -/
def coversCoordinationSubjects (drinkingWaterHygiene toiletRenovation : Bool) : Bool := drinkingWaterHygiene && toiletRenovation
theorem coversCoordinationSubjectsBoth : coversCoordinationSubjects true true = true := rfl
example : coversCoordinationSubjects false true = false := rfl
example : coversCoordinationSubjects true false = false := rfl

end LocalLaw.«江西省».«新余市».«新余市爱国卫生工作条例»


/- 《新余市爱国卫生工作条例》
新余市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
-/

namespace LocalLaw.«江西省».«新余市».«新余市爱国卫生工作条例».Extra32

/- 原文
第三十二条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传染给人的生物，如鼠、蚊、蝇、蟑螂等。
-/

/- 病媒生物定义。能将病原体从人或其他动物传染给人的生物属于该定义。鼠、蚊、蝇和蟑螂是例示。 -/
def definedDiseaseVector (fromHuman fromOtherAnimal canTransmitToHuman : Bool) : Bool :=
  (fromHuman || fromOtherAnimal) && canTransmitToHuman
theorem definedDiseaseVectorIff (fromHuman fromOtherAnimal canTransmitToHuman : Bool) :
    definedDiseaseVector fromHuman fromOtherAnimal canTransmitToHuman = true ↔
    (fromHuman = true ∨ fromOtherAnimal = true) ∧ canTransmitToHuman = true := by
  simp [definedDiseaseVector, Bool.or_eq_true, Bool.and_eq_true]
example : definedDiseaseVector false true true = true := by decide
example : definedDiseaseVector true false false = false := by decide

end LocalLaw.«江西省».«新余市».«新余市爱国卫生工作条例».Extra32
