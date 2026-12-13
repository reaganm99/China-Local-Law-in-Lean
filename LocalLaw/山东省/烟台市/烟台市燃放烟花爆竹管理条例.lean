import Std

/- 《烟台市燃放烟花爆竹管理条例》
烟台市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2021-12-08
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产的安全，减少环境污染，维护社会秩序，根据《烟花爆竹安全管理条例》和有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。立法目的为加强管理、保障公共安全及人身财产安全、减少环境污染和维护社会秩序。 -/
inductive FireworksObjective where
  | strengthenManagement
  | protectPublicSafety
  | protectPersonsAndProperty
  | reduceEnvironmentalPollution
  | maintainSocialOrder
  | raiseRevenue

def recognizedObjective : FireworksObjective → Bool
  | .raiseRevenue => false
  | _ => true

theorem pollutionIsAnObjective : recognizedObjective .reduceEnvironmentalPollution = true := rfl
example : recognizedObjective .maintainSocialOrder = true := by decide
example : recognizedObjective .raiseRevenue = false := by decide

/- 原文
第三条　本市燃放烟花爆竹管理分为禁止燃放区和一般管理区。
-/

/- 分区。管理区域分为禁止燃放区和一般管理区。 -/
def recognizedZone (zone : Nat) : Bool := zone == 0 || zone == 1
theorem prohibitionIsManagementZone : recognizedZone 0 = true := by decide
example : recognizedZone 1 = true := by decide
example : recognizedZone 2 = false := by decide

/- 原文
第四条　禁止燃放区范围内，禁止销售、储存、燃放烟花爆竹。
禁止燃放区为：
（一）芝罘区、福山区、莱山区、牟平区、蓬莱区、烟台经济技术开发区、烟台高新技术产业开发区、长岛海洋生态文明综合试验区、昆嵛山国家级自然保护区；
（二）海阳市、莱阳市、栖霞市、龙口市、招远市、莱州市的建成区。建成区的具体范围由各市人民政府划定，并向社会公布。
-/

/- 第二款第二项。六市建成区的具体范围由各市人民政府划定并公布。 -/
def builtUpAreaProcedure (delineatedByCity published : Bool) : Bool := delineatedByCity && published
theorem publicationRequiredForDelineation (delineatedByCity : Bool) : builtUpAreaProcedure delineatedByCity false = false := by cases delineatedByCity <;> rfl
example : builtUpAreaProcedure true true = true := by decide
example : builtUpAreaProcedure true false = false := by decide

/- 原文
第五条　禁止燃放区以外的区域为一般管理区。
一般管理区内，禁止在下列区域或者场所燃放烟花爆竹：
（一）文物保护单位、党政机关、医疗机构、民政服务机构、幼儿园、中小学校;
（二）高架路、过街天桥、立交桥、隧道、地下管道、窨井、建筑施工工地;
（三）民用建筑的公共走廊、楼梯、屋顶、阳台、窗口；
（四）车站、码头、飞机场、宾馆、酒店、商场、集贸市场、公共文化设施、宗教活动场所;
（五）输变电、燃气、燃油等能源设施安全保护区内;
（六）大型仓库、停车场；
（七）景区、林地、绿地；
（八）法律、法规规定的其他区域或者场所。
有关单位可以在前款规定的禁止燃放烟花爆竹区域或者场所，设置警示标志，并做好防护工作。
-/

/- 第一款。一般管理区为禁止燃放区外的区域。 -/
def generalManagementArea (inProhibitedZone : Bool) : Bool := !inProhibitedZone
theorem prohibitedZoneExcludedFromGeneral : generalManagementArea true = false := by decide
example : generalManagementArea false = true := by decide
example : generalManagementArea true = false := by decide

/- 原文
第八条　市、区（市）人民政府应当加强依法燃放烟花爆竹的宣传教育。
广播、电视、报刊、网络等新闻媒体，应当做好依法燃放烟花爆竹的公益宣传。
-/

/- 宣传义务。市政府及区市政府负责宣传教育，新闻媒体负责公益宣传。 -/
def publicityDuty (actor : Nat) : Bool := actor == 0 || actor == 1 || actor == 2
theorem mediaHasPublicityDuty : publicityDuty 2 = true := by decide
example : publicityDuty 1 = true := by decide
example : publicityDuty 3 = false := by decide

/- 原文
第九条　重污染天气禁止燃放烟花爆竹。
-/

/- 重污染天气。重污染天气适用本条禁止规定。 -/
def heavyPollutionRestriction (weatherClass : Nat) : Bool := weatherClass == 2
theorem heavyPollutionRuleNotTriggered : heavyPollutionRestriction 1 = false := by decide
example : heavyPollutionRestriction 2 = true := by decide
example : heavyPollutionRestriction 0 = false := by decide

/- 原文
第十条　重大节庆活动需举办焰火晚会的，主办单位应当向区（市）公安机关提出申请，经区（市）公安机关审核批准后，在指定的时间、地点燃放。
-/

/- 申请和审批。主办单位向区市公安机关申请，由该机关审核批准。 -/
def festivalApprovalProcedure (filedWithLocalPolice approvedByLocalPolice : Bool) : Bool := filedWithLocalPolice && approvedByLocalPolice
theorem localApplicationRequired (approved : Bool) : festivalApprovalProcedure false approved = false := rfl
example : festivalApprovalProcedure true true = true := by decide
example : festivalApprovalProcedure false true = false := by decide

/- 原文
第十一条　燃放烟花爆竹不得有下列行为：
（一）向人群、车辆、建筑物抛掷;
（二）在建筑物内、屋顶、阳台向外抛掷;
（三）妨碍行人、车辆安全通行;
（四）其他危害公共安全和他人人身、财产安全的行为。
限制民事行为能力人和无民事行为能力人燃放烟花爆竹，应当在监护人监护下进行。
-/

/- 第二款监护义务。限制民事行为能力人和无民事行为能力人在监护人监护下进行。 -/
def guardianRequired (capacity : Nat) : Bool := capacity == 0 || capacity == 1
theorem limitedCapacityRequiresGuardian : guardianRequired 1 = true := by decide
example : guardianRequired 0 = true := by decide
example : guardianRequired 2 = false := by decide

/- 原文
第十二条　从事烟花爆竹批发经营，应当按照国家有关规定，取得《烟花爆竹经营（批发）许可证》。
从事烟花爆竹零售经营，应当按照国家有关规定，取得《烟花爆竹经营（零售）许可证》。
-/

/- 经营许可证。批发经营和零售经营分别取得对应许可证。 -/
def matchingLicense (business license : Nat) : Bool := business ≤ 1 && business == license
theorem wholesaleLicenseDoesNotCoverRetail : matchingLicense 1 0 = false := by decide
example : matchingLicense 1 1 = true := by decide
example : matchingLicense 0 1 = false := by decide

/- 原文
第十三条　一般管理区内，村民委员会、居民委员会、业主委员会和物业服务企业，可以在属地管理或者责任范围内划定安全燃放烟花爆竹的地点，并制定公约，组织监督实施。
-/

/- 公约制定主体。村民委员会、居民委员会、业主委员会和物业服务企业在一般管理区及各自范围内可制定公约。 -/
def conventionAuthorized (actor : Nat) (generalArea withinJurisdiction : Bool) : Bool := actor ≤ 3 && generalArea && withinJurisdiction
theorem conventionRequiresJurisdiction (actor : Nat) (generalArea : Bool) : conventionAuthorized actor generalArea false = false := by simp [conventionAuthorized]
example : conventionAuthorized 3 true true = true := by decide
example : conventionAuthorized 3 true false = false := by decide

/- 原文
第十五条　对违反本条例第四条第一款、第五条第二款、第十一条第一款规定，违法燃放烟花爆竹的，由公安机关责令停止燃放，处五百元的罚款；构成违反治安管理行为的，依法给予治安管理处罚。
-/

/- 责令停止和罚款。第四条第一款、第五条第二款、第十一条第一款所指违法燃放，由公安机关责令停止并罚款五百元。 -/
def specifiedDischargeFine (article paragraph : Nat) : Option Nat := if (article == 4 && paragraph == 1) || (article == 5 && paragraph == 2) || (article == 11 && paragraph == 1) then some 500 else none
theorem listedViolationFine : specifiedDischargeFine 5 2 = some 500 := by decide
example : specifiedDischargeFine 11 1 = some 500 := by decide
example : specifiedDischargeFine 11 2 = none := by decide

/- 原文
第十八条　教育、公安、民政、生态环境、城管、应急、市场监管等部门的工作人员，在燃放烟花爆竹管理工作中滥用职权、玩忽职守、徇私舞弊的，依法追究相关责任。
-/

/- 履职责任。相关部门工作人员在管理工作中滥用职权、玩忽职守或徇私舞弊，依法追责。 -/
def accountabilityTriggered (duringManagement : Bool) (conduct : Nat) : Bool := duringManagement && conduct ≤ 2
theorem neglectTriggersAccountability : accountabilityTriggered true 1 = true := by decide
example : accountabilityTriggered true 2 = true := by decide
example : accountabilityTriggered false 1 = false := by decide

/- 原文
第十九条　本条例自公布之日起施行。
-/

/- 施行日。原文题注载明原条例于2017年1月18日公告公布施行，第十九条规定自公布之日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def atOrAfterPublication (date : Nat) : Bool := 20170118 ≤ date
theorem startsOnPublicationDate : atOrAfterPublication 20170118 = true := by decide
example : atOrAfterPublication 20170119 = true := by decide
example : atOrAfterPublication 20170117 = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市燃放烟花爆竹管理条例»
