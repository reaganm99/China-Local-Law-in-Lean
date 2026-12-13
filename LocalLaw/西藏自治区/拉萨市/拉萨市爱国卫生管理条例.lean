import Std

/- 《拉萨市爱国卫生管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市爱国卫生管理条例»

/- 原文
第一条　为了继承和发扬爱国卫生运动优良传统，全面改善人居环境，提升人民群众健康素养和健康水平，推进健康拉萨建设，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举爱国卫生传统、人居环境、健康素养和健康拉萨建设方面的目的。 -/
def sanitationPurpose (item : String) : Bool :=
  ["继承和发扬爱国卫生运动优良传统", "全面改善人居环境", "提升人民群众健康素养和健康水平", "推进健康拉萨建设"].contains item

theorem sanitationPurposeRecognizes : sanitationPurpose "全面改善人居环境" = true := by decide

example : sanitationPurpose "全面改善人居环境" = true := by decide
example : sanitationPurpose "审批建设用地" = false := by decide

/- 原文
第六条　每年四月“全国爱国卫生月”期间，本市集中组织开展爱国卫生系列活动。
-/

/- 年度集中活动。全国爱国卫生月期间，本市集中组织爱国卫生系列活动。 -/
def annualCampaignMonth (month : Nat) : Bool :=
  month == 4

theorem annualCampaignMonthApplies : annualCampaignMonth 4 = true := by decide

example : annualCampaignMonth 4 = true := by decide
example : annualCampaignMonth 5 = false := by decide

/- 原文
第十八条　市、县（区）人民政府应当制定和实施健康教育与健康促进工作规划，加强健康教育与健康促进人才和网络建设，组织全社会开展健康教育与健康促进活动。
市、县（区）卫生健康主管部门应当组织开展健康教育与健康促进工作，加强对传染病、慢性病等疾病防治的宣传教育，普及卫生健康知识，及时向公众发布疾病及相关防治信息。
-/

/- 健康教育职责。列举市、县（区）政府及卫生健康主管部门的公共教育、规划与发布职责。 -/
def healthEducationDuty (item : String) : Bool :=
  ["政府制定和实施健康教育与健康促进工作规划", "政府加强人才和网络建设", "政府组织全社会开展活动", "卫生健康主管部门组织健康教育与健康促进", "卫生健康主管部门加强疾病防治宣传教育", "卫生健康主管部门普及卫生健康知识", "卫生健康主管部门及时发布疾病及相关防治信息"].contains item

theorem healthEducationDutyRecognizes : healthEducationDuty "政府加强人才和网络建设" = true := by decide

example : healthEducationDuty "政府加强人才和网络建设" = true := by decide
example : healthEducationDuty "政府审批医疗器械" = false := by decide

/- 原文
第二十条　健康教育和健康促进包括以下活动：
（一）市、县（区）人民政府应当加强健康公园、健康步道、健康场馆等场所的建设、管理和维护，提高公共健身设施利用率，组织开展形式多样的健身活动；
（二）国家机关、企业事业单位、社会团体和其他组织应当组织开展符合人群特点的健身和体育竞赛活动，培养职工自我保健能力，鼓励用人单位开展健康知识普及、健康检查和健康指导；
（三）村（居）民委员会应当定期组织开展卫生大扫除、清洁家园、清洁村庄（社区）等活动，发动群众做好家庭及周边环境卫生，推动爱国卫生运动融入群众日常生活；
（四）医疗卫生机构应当组织医务人员学习掌握健康科普知识，在提供医疗卫生服务时，对患者开展健康教育；
（五）学校、托育机构应当开展健康教育活动，普及健康知识，培养学生、幼儿健康的行为习惯和生活方式；
（六）报刊、广播、电视、网络等媒体应当开设健康知识和健康教育栏目，发布健康公益广告，开展健康知识宣传；
（七）车站、广场、公园、商场、集贸市场等人员密集的公共场所应当通过设置宣传栏、电子屏等多种形式开展健康知识宣传。
-/

/- 活动分类。列举各组织和各场所的健康促进与公共教育活动。 -/
def healthPromotionActivity (item : String) : Bool :=
  ["政府建设管理维护公共健身场所并组织健身活动", "单位组织健身及体育竞赛", "村居委会定期组织清洁活动", "医疗卫生机构面向患者开展健康教育", "学校和托育机构开展健康教育", "媒体开设健康知识和教育栏目", "人员密集公共场所宣传健康知识"].contains item

theorem healthPromotionActivityRecognizes : healthPromotionActivity "村居委会定期组织清洁活动" = true := by decide

example : healthPromotionActivity "村居委会定期组织清洁活动" = true := by decide
example : healthPromotionActivity "商场开展行政处罚" = false := by decide

/- 原文
第二十一条　公民应当树立自己是健康第一责任人意识，尊重他人的健康权利和利益，不得损害他人健康和社会公共利益，并遵守下列行为规范：
（一）保持个人和家庭卫生，维护公共场所卫生，不随地吐痰、不乱扔垃圾；
（二）增强节约意识，养成简约适度、绿色低碳的生活方式；
（三）推行文明用餐，合理膳食，公筷分餐；
（四）法律、法规规定应当遵守的其他行为规范。
-/

/- 公民行为规范。列举卫生、节约、文明用餐及其他法定行为规范。 -/
def citizenHealthConduct (item : String) : Bool :=
  ["保持个人和家庭卫生", "维护公共场所卫生", "不随地吐痰", "不乱扔垃圾", "养成简约适度绿色低碳生活方式", "合理膳食", "公筷分餐", "遵守其他法定行为规范"].contains item

theorem citizenHealthConductRecognizes : citizenHealthConduct "公筷分餐" = true := by decide

example : citizenHealthConduct "公筷分餐" = true := by decide
example : citizenHealthConduct "随地吐痰" = false := by decide

/- 原文
第二十五条　市、县（区）人民政府应当组织落实本辖区病媒生物防控工作，将其纳入环境卫生综合整治范畴。
-/

/- 政府组织职责。市、县（区）政府组织落实防控工作并纳入环境卫生综合整治。 -/
def environmentalGovernanceDuty (item : String) : Bool :=
  ["组织落实辖区工作", "纳入环境卫生综合整治"].contains item

theorem environmentalGovernanceDutyRecognizes : environmentalGovernanceDuty "纳入环境卫生综合整治" = true := by decide

example : environmentalGovernanceDuty "纳入环境卫生综合整治" = true := by decide
example : environmentalGovernanceDuty "转交媒体审批" = false := by decide

/- 原文
第二十六条　市、县（区）卫生健康主管部门应当根据当地病媒生物活动规律，定期开展密度控制水平监测与评估，组织集中、统一的病媒生物防控活动。
病媒生物防控采取以环境治理为主、药物防制为辅的综合防控措施，消除病媒生物孳生环境。
-/

/- 卫生健康主管部门职责。形式化市、县（区）卫生健康主管部门的定期监测评估和组织活动职责。 -/
def vectorControlAdministrativeDuty (activity : String) : Bool :=
  ["定期监测", "定期评估", "组织集中统一防控活动"].contains activity

theorem periodicAssessmentRequired : vectorControlAdministrativeDuty "定期评估" = true := by decide

example : vectorControlAdministrativeDuty "定期监测" = true := by decide
example : vectorControlAdministrativeDuty "一次性评估" = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市爱国卫生管理条例»


/- 《拉萨市爱国卫生管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市爱国卫生管理条例».Extra32

/- 原文
第三十二条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传播给人的生物，如鼠、蚊、蝇、蟑等。
-/

/- 全文。病媒生物是能从人或其他动物传播病原体给人的生物。 -/
def statutoryVector32 (organism sourceHuman sourceOtherAnimal carriesPathogen toHuman : Bool) : Bool := organism && (sourceHuman || sourceOtherAnimal) && carriesPathogen && toHuman
theorem statutoryVector32Positive : statutoryVector32 true false true true true = true := rfl
example : statutoryVector32 true false true true true = true := rfl
example : statutoryVector32 true true false true false = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市爱国卫生管理条例».Extra32
