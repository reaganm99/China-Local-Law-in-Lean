import Std

/- 《龙岩市烟花爆竹燃放管理条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，防治噪声污染、大气污染，保障公共安全和人身、财产安全，营造良好的生产生活环境，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 污染防治目的。烟花爆竹燃放管理目的包括防治噪声污染和大气污染。 -/
def pollutionControlPurpose (targetsNoise targetsAir : Bool) : Bool := targetsNoise && targetsAir

theorem pollutionControlPurposePasses : pollutionControlPurpose true true = true := by decide

example : pollutionControlPurpose true true = true := by decide
example : pollutionControlPurpose true false = false := by decide

/- 原文
第三条　本条例所称烟花爆竹，是指以烟火药为主要原料制成，引燃后能产生光、声、色、型、烟雾等效果，用于观赏，具有易燃易爆危险的物品。
-/

/- 定义中的观赏用途与危险属性。观赏用途和易燃易爆危险是定义中的必要属性。 -/
def fireworkDefinitionFeatures (forDisplay flammable explosive : Bool) : Bool := forDisplay && flammable && explosive

theorem fireworkDefinitionFeaturesPasses : fireworkDefinitionFeatures true true true = true := by decide

example : fireworkDefinitionFeatures true true true = true := by decide
example : fireworkDefinitionFeatures false true true = false := by decide

/- 原文
第四条　烟花爆竹的燃放应当坚持移风易俗、安全环保、文明节俭的原则。
-/

/- 燃放管理原则。所列原则包括移风易俗、安全环保和文明节俭。 -/
def fireworkPrinciples (changesCustoms safeAndGreen civilAndFrugal : Bool) : Bool := changesCustoms && safeAndGreen && civilAndFrugal

theorem fireworkPrinciplesPasses : fireworkPrinciples true true true = true := by decide

example : fireworkPrinciples true true true = true := by decide
example : fireworkPrinciples true false true = false := by decide

/- 原文
第八条　禁止生产、销售或者燃放不符合质量标准的烟花爆竹。
禁止从事烟花爆竹批发的经营者向从事烟花爆竹零售的经营者供应按照国家标准规定应当由专业燃放人员燃放的烟花爆竹。
禁止从事烟花爆竹零售的经营者销售按照国家标准规定应当由专业燃放人员燃放的烟花爆竹。
-/

/- 质量标准与销售。销售不符合质量标准的烟花爆竹属于禁止行为。 -/
def nonstandardSaleProhibited (sale meetsQualityStandard : Bool) : Bool := sale && !meetsQualityStandard

theorem nonstandardSaleProhibitedPasses : nonstandardSaleProhibited true false = true := by decide

example : nonstandardSaleProhibited true false = true := by decide
example : nonstandardSaleProhibited true true = false := by decide

/- 原文
第九条　下列地点和区域任何时段禁止燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）输变电设施安全保护区内；
（五）医疗机构、幼儿园、学校、敬（养）老院、图书馆、档案馆、博物馆；
（六）城市主次干道（含人行道）及高架路、立交桥、人行天桥及地下通道；
（七）风景名胜区和公共绿地、苗圃等重点防火区；
（八）林地、自然保护区等重点防火区；
（九）住宅小区的公共走廊、楼梯、电梯、屋顶、阳台、窗口等区域以及建筑物、构筑物室内；
（十）商场、集贸市场、文化娱乐场所等人员密集场所；
（十一）法律、法规以及县级以上地方人民政府规定的禁止燃放烟花爆竹的其他地点和区域。
-/

/- 公共文化设施的全天禁止规则。图书馆和博物馆均属于任何时段禁止燃放的地点。 -/
def culturalVenueProhibition (library museum : Bool) : Bool := library || museum

theorem culturalVenueProhibitionPasses : culturalVenueProhibition false true = true := by decide

example : culturalVenueProhibition false true = true := by decide
example : culturalVenueProhibition false false = false := by decide

/- 原文
第十一条　永定区、上杭县、武平县、连城县、长汀县、漳平市限制或者禁止燃放烟花爆竹的时间、地点和种类，由各县（市、区）人民政府确定并公布。
-/

/- 限禁规定的发布程序。列举地区的限禁时间、地点及种类由该地政府确定并公布。 -/
def localRestrictionPublication (listedDistrict decidedByLocalGovernment published : Bool) : Bool := listedDistrict && decidedByLocalGovernment && published

theorem localRestrictionPublicationPasses : localRestrictionPublication true true true = true := by decide

example : localRestrictionPublication true true true = true := by decide
example : localRestrictionPublication true true false = false := by decide

/- 原文
第十二条　龙岩中心城区不得设置烟花爆竹批发场所及常设的零售点。
龙岩中心城区的烟花爆竹临时销售点，由新罗区应急管理主管部门会同公安、城市管理等部门合理确定。临时销售点允许零售烟花爆竹的时间为农历十二月二十三至正月十五，其他时间不得销售。
-/

/- 临时销售点的确定程序。中心城区临时销售点由新罗应急管理主管部门会同有关部门确定。 -/
def temporarySiteDesignation (centralUrbanArea xinluoEmergencyManagement relevantDepartments : Bool) : Bool := centralUrbanArea && xinluoEmergencyManagement && relevantDepartments

theorem temporarySiteDesignationPasses : temporarySiteDesignation true true true = true := by decide

example : temporarySiteDesignation true true true = true := by decide
example : temporarySiteDesignation true true false = false := by decide

/- 原文
第十五条　居民委员会、村民委员会、业主委员会，可以就烟花爆竹燃放事项依法制定公约，并组织监督实施。
-/

/- 制定公约的主体。居民委员会、村民委员会、业主委员会均可依法制定燃放事项公约。 -/
def fireworkCovenantAuthority (residentsCommittee villagersCommittee ownersCommittee : Bool) : Bool := residentsCommittee || villagersCommittee || ownersCommittee

theorem fireworkCovenantAuthorityPasses : fireworkCovenantAuthority false false true = true := by decide

example : fireworkCovenantAuthority false false true = true := by decide
example : fireworkCovenantAuthority false false false = false := by decide

/- 原文
第十六条　在禁止、限制燃放烟花爆竹区域举办婚丧嫁娶事务，鼓励移风易俗，倡导使用电子鞭炮、礼花筒等安全环保的替代品。
禁止、限制燃放烟花爆竹区域的居民委员会、村民委员会，应当做好居民、村民在婚丧嫁娶事务中不得违法燃放烟花爆竹的事前提醒、劝导和监督工作。
禁止、限制燃放烟花爆竹区域内的宗教活动场所管理组织的管理人员，应当做好信教人员不得违法燃放烟花爆竹的提醒、劝导和监督工作。
-/

/- 婚丧嫁娶的社区提醒程序。限禁区域居民委员会和村民委员会负有事前提醒、劝导、监督职责。 -/
def ceremonyCommunityDuties (restrictedArea committee reminded counseled supervised : Bool) : Bool := !(restrictedArea && committee) || (reminded && counseled && supervised)

theorem ceremonyCommunityDutiesPasses : ceremonyCommunityDuties true true true true true = true := by decide

example : ceremonyCommunityDuties true true true true true = true := by decide
example : ceremonyCommunityDuties true true false true true = false := by decide

/- 原文
第十七条　燃放烟花爆竹应当遵守社会公德，燃放后应当及时清理现场残留物。
-/

/- 燃放残留物清理。燃放后应当及时清理现场残留物。 -/
def cleanupAfterDischarge (discharged timelyCleanup : Bool) : Bool := !discharged || timelyCleanup

theorem cleanupAfterDischargePasses : cleanupAfterDischarge true true = true := by decide

example : cleanupAfterDischarge true true = true := by decide
example : cleanupAfterDischarge true false = false := by decide

/- 原文
第十八条　在禁止、限制燃放烟花爆竹区域从事婚庆、殡仪等服务的单位或者个人，不得为顾客提供违法燃放烟花爆竹的服务。
-/

/- 婚庆殡仪服务限制。限禁区域婚庆殡仪等服务者不得向顾客提供违法燃放服务。 -/
def illegalCeremonyServiceProhibited (restrictedArea coveredProvider unlawfulService : Bool) : Bool := restrictedArea && coveredProvider && unlawfulService

theorem illegalCeremonyServiceProhibitedPasses : illegalCeremonyServiceProhibited true true true = true := by decide

example : illegalCeremonyServiceProhibited true true true = true := by decide
example : illegalCeremonyServiceProhibited true true false = false := by decide

/- 原文
第十九条　物业服务企业应当督促业主遵守本条例的有关规定，并做好燃放安全提醒和相关防范工作；对于违法燃放烟花爆竹的，应当予以劝阻，劝阻无效的，及时向公安机关举报。
-/

/- 物业劝阻无效后的报告。物业劝阻违法燃放无效后应及时向公安机关举报。 -/
def propertyMustReport (propertyProvider unlawfulDischarge failedDiscouragement : Bool) : Bool := propertyProvider && unlawfulDischarge && failedDiscouragement

theorem propertyMustReportPasses : propertyMustReport true true true = true := by decide

example : propertyMustReport true true true = true := by decide
example : propertyMustReport true true false = false := by decide

/- 原文
第二十条　在禁止、限制燃放烟花爆竹区域承办宴席服务的饭店、酒店、宾馆等经营者，应当告知消费者不得违法燃放烟花爆竹，同时对宴席活动违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，及时向公安机关举报。
-/

/- 宴席经营者劝阻无效后的报告。限禁区域内宴席经营者对违法燃放劝阻无效后应及时向公安机关举报。 -/
def banquetMustReport (restrictedArea banquetOperator unlawfulDischarge failedDiscouragement : Bool) : Bool := restrictedArea && banquetOperator && unlawfulDischarge && failedDiscouragement

theorem banquetMustReportPasses : banquetMustReport true true true true = true := by decide

example : banquetMustReport true true true true = true := by decide
example : banquetMustReport true true true false = false := by decide

/- 原文
第二十四条　各级国家机关、人民团体、国有企业、事业单位的公职人员应当带头遵守本条例的有关规定，违反规定的，除接受行政处罚外，根据情节轻重，由有关部门依照职责权限给予批评教育、责令作出检查、诫勉谈话、通报批评等处理。
-/

/- 公职人员违规的行政处罚与部门处理。所列单位公职人员违规时，除行政处罚外，有关部门按职责权限和情节作出处理。 -/
def officialDepartmentHandling (coveredPublicOfficial violatedRegulation : Bool) : Bool :=
  coveredPublicOfficial && violatedRegulation

theorem officialDepartmentHandlingRequired (violatedRegulation : Bool) :
    officialDepartmentHandling true violatedRegulation = violatedRegulation := by
  cases violatedRegulation <;> decide

example : officialDepartmentHandling true true = true := by decide
example : officialDepartmentHandling false true = false := by decide

/- 原文
第三十二条　本条例自2017年3月1日起施行。
-/

/- 施行日。按年月日有序整数判断是否达到原文载明的2017年3月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworkCommencementReached (date : Nat) : Bool := 20170301 ≤ date

theorem fireworkCommencementBoundary : fireworkCommencementReached 20170301 = true := by decide

example : fireworkCommencementReached 20170301 = true := by decide
example : fireworkCommencementReached 20170228 = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市烟花爆竹燃放管理条例»
