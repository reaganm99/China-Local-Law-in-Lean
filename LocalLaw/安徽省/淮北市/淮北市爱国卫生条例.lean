import Std

/- 《淮北市爱国卫生条例》
淮北市人民代表大会常务委员会 · 索引公布日 2024-06-12，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市爱国卫生条例»

/- 原文
第一条　为了加强爱国卫生工作，提高人民健康水平，推进健康淮北建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。识别加强爱国卫生工作、提高人民健康水平和推进健康淮北建设三项目的。 -/
def healthyCityIsPurposeRule (patrioticSanitation populationHealth healthyCity : Bool) : Bool :=
  patrioticSanitation || populationHealth || healthyCity

theorem healthyCityIsPurpose : healthyCityIsPurposeRule false false true = true := rfl

example : healthyCityIsPurposeRule false true false = true := by decide
example : healthyCityIsPurposeRule false false false = false := by decide

/- 原文
第七条　集贸市场应当建立健全环境卫生管理制度，实施标准化建设，规范功能分区设置，确保市场及周边环境卫生干净、整洁、有序。
集贸市场内经营畜禽的，要建立活禽管理制度，具备相关动物防疫条件，做好清洁消毒。
-/

/- 集贸市场环境管理。检查市场卫生制度、标准化建设、功能分区和市场及周边环境秩序。 -/
def marketZoningRequiredRule (hasSystem standardized zonesCompliant surroundingsOrderly : Bool) : Bool :=
  hasSystem && standardized && zonesCompliant && surroundingsOrderly

theorem marketZoningRequired : marketZoningRequiredRule true true false true = false := rfl

example : marketZoningRequiredRule true true true true = true := by decide
example : marketZoningRequiredRule true true true false = false := by decide

/- 原文
第八条　学校、托幼机构、托育机构应当定期组织开展爱国卫生运动，保证学习、生活和活动场所的环境卫生。
学校、托幼机构、托育机构向师生提供的膳食、饮用水、餐饮用具以及卫生设施应当符合国家安全卫生标准。
学校、托幼机构、托育机构应当开展健康教育宣传，加强心理辅导，促进未成年人身心健康发展。
学校应当按照规定设立校医院或者卫生室（保健室），配备专职或者兼职人员，负责学校卫生保健工作；建立传染病防控制度，校园内突发传染病或者疑似传染病疫情等公共卫生事件时，应当立即向有关部门报告，视情采取暂时性隔离、停课等措施，配合做好相关调查和防控等工作。
-/

/- 定期组织及环境管理。以第一款为范围检查定期组织爱国卫生运动和维持学习、生活及活动场所环境卫生。 -/
def activitySpaceMustBeSanitaryRule (holdsRegularActivities studySanitary livingSanitary activitySanitary : Bool) : Bool :=
  holdsRegularActivities && studySanitary && livingSanitary && activitySanitary

theorem activitySpaceMustBeSanitary : activitySpaceMustBeSanitaryRule true true true false = false := rfl

example : activitySpaceMustBeSanitaryRule true true true true = true := by decide
example : activitySpaceMustBeSanitaryRule false true true true = false := by decide

/- 原文
第十二条　爱卫会应当根据本区域病媒生物活动规律，组织指导病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行。
从事病媒生物预防控制的社会服务机构和个人应当依法提供科学规范有效的社会化服务，并接受辖区内爱国卫生组织的监督管理。
-/

/- 服务主体的监督管理。辖区内爱国卫生组织监督管理义务适用于条文所列社会服务机构和个人。 -/
def individualServiceUnderOversightRule (inJurisdiction eligibleOrganization eligibleIndividual : Bool) : Bool :=
  inJurisdiction && (eligibleOrganization || eligibleIndividual)

theorem individualServiceUnderOversight : individualServiceUnderOversightRule true false true = true := rfl

example : individualServiceUnderOversightRule true true false = true := by decide
example : individualServiceUnderOversightRule true false false = false := by decide

/- 原文
第十八条　对违反爱国卫生管理规定的单位，爱卫会应当督促其改正；拒不改正的，予以通报批评，并建议本级人民政府或者有关部门对其直接责任人给予处分。
-/

/- 拒不改正的处理。爱卫会对违反规定且拒不改正的单位启动通报批评和建议处分。 -/
def correctedUnitAvoidsEscalationRule (violated refusedToCorrect : Bool) : Bool :=
  violated && refusedToCorrect

theorem correctedUnitAvoidsEscalation : correctedUnitAvoidsEscalationRule true false = false := rfl

example : correctedUnitAvoidsEscalationRule true true = true := by decide
example : correctedUnitAvoidsEscalationRule false true = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市爱国卫生条例»
