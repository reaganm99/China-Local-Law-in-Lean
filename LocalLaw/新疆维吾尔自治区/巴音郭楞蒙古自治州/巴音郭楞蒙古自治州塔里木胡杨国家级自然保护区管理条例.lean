import Std

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
巴音郭楞蒙古自治州人民代表大会 · 索引公布日 2019-07-15，施行日 2019-07-15
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例»

/- 原文
第二条　保护区位于自治州尉犁县、轮台县行政区域内。保护区内的森林、林木和林地为国家所有。
-/

/- 第二条首句。将尉犁县、轮台县列为保护区所在的行政区域。 -/
def reserveCountyRule (county : String) : Bool :=
  county == "尉犁县" || county == "轮台县"

theorem reserveCounty  : reserveCountyRule "尉犁县" = true ∧ reserveCountyRule "轮台县" = true := by
  decide

example : reserveCountyRule "轮台县" = true := by decide
example : reserveCountyRule "和静县" = false := by decide

/- 原文
第六条　保护区管理机构的主要职责:
（一）宣传、贯彻执行国家有关保护区法律、法规和方针政策；
（二）编制保护区总体规划、建设发展规划以及各项管理制度，并组织实施；
（三）开展保护区森林防火及森林病虫害防治工作；
（四）依法管理保护区内自然生态环境、自然资源，拯救、繁殖珍稀、濒危生物物种，建立自然资源档案；
（五）依法办理进入保护区手续，负责对进入保护区人员的管理；
（六）建立科普示范基地，组织开展教育、科学研究、生态环境监测等活动；
（七）依法查处破坏保护区自然生态环境和自然资源的违法行为；
（八）有关法律、法规规定及自治州人民政府赋予的其他职责。
-/

/- 第六条第二项。管理机构应编制总体规划、建设发展规划及管理制度，并组织实施。 -/
def planningDutyRule (generalPlan developmentPlan managementRules implementation : Bool) : Bool :=
  generalPlan && developmentPlan && managementRules && implementation

theorem planningDuty : planningDutyRule true true true false = false := by
  decide

example : planningDutyRule true true true true = true := by decide
example : planningDutyRule true false true true = false := by decide

/- 原文
第九条　保护区实行以下保护措施:
（一）未经依法批准任何单位和个人不得进入核心区及缓冲区；
（二）禁止在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动。但是，法律、法规另有规定的除外；
（三）在保护区建立机构、修筑设施、占用林地的，必须征得保护区管理机构同意后，按国家有关规定报批。重大建设项目应在编制环境影响评价报告的同时，编制保护区主要保护对象生态影响评价报告，并制订恢复补救方案和经济补偿措施；
（四）禁止向保护区内及对保护区有影响的外围违法排放废水、倾倒废弃物,禁止将任何外来有害物种引入到保护区。
-/

/- 第九条第三项。在保护区建立机构、修筑设施或占用林地时，须取得管理机构同意后依国家规定报批。 -/
def constructionFilingRule (consent obtainedBeforeFiling filedUnderNationalRules : Bool) : Bool :=
  consent && obtainedBeforeFiling && filedUnderNationalRules

theorem constructionFiling : constructionFilingRule true false true = false := by
  decide

example : constructionFilingRule true true true = true := by decide
example : constructionFilingRule true true false = false := by decide

/- 原文
第十四条　根据国家有关规定和需要，可以在保护区设置公安派出机构或者配备公安特派员，依法查处破坏保护区资源的各类案件，维护保护区内的治安秩序。
-/

/- 第十四条设置条件。依据国家规定和实际需要，可设置公安派出机构或配备公安特派员。 -/
def administrativeOptionRule (underNationalRules needed station envoy : Bool) : Bool :=
  underNationalRules && needed && (station || envoy)

theorem administrativeOption : administrativeOptionRule true true true false = true ∧ administrativeOptionRule true true false true = true := by
  decide

example : administrativeOptionRule true true false true = true := by decide
example : administrativeOptionRule true false true false = false := by decide

/- 原文
第十五条　对拒绝、阻碍行政执法人员依法执行公务的，依照《中华人民共和国治安管理处罚法》的有关规定给予处罚；情节严重构成犯罪的，依法追究刑事责任。
-/

/- 第十五条后半句。拒绝、阻碍依法执行公务，情节严重构成犯罪时，依法追究刑事责任。 -/
def criminalReferralRule (obstructedLawfulDuties serious constitutesCrime : Bool) : Bool :=
  obstructedLawfulDuties && serious && constitutesCrime

theorem criminalReferral : criminalReferralRule true true false = false := by
  decide

example : criminalReferralRule true true true = true := by decide
example : criminalReferralRule false true true = false := by decide

/- 原文
第十七条　违反本条例规定应当给予处罚的行为,依照有关法律、法规的规定予以处罚。
-/

/- 第十七条处罚依据。违反本条例且依法应受处罚的，依照有关法律法规予以处罚。 -/
def penaltyReferenceRule (violated punishable : Bool) : Bool :=
  violated && punishable

theorem penaltyReference : penaltyReferenceRule true false = false := by
  decide

example : penaltyReferenceRule true true = true := by decide
example : penaltyReferenceRule false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例»
