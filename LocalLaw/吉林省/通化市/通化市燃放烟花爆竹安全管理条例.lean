import Std

/- 《通化市燃放烟花爆竹安全管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
-/

namespace LocalLaw.«吉林省».«通化市».«通化市燃放烟花爆竹安全管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，保障公共安全和人身财产安全，保护环境，根据《烟花爆竹安全管理条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例列出加强管理、保障公共及人身财产安全、保护环境等目的。 -/
inductive FireworksPurpose where
  | strongerManagement | publicSafety | personalPropertySafety | environmentalProtection | revenue
def article1Purpose : FireworksPurpose → Bool
  | .revenue => false
  | _ => true

theorem article1_environment : article1Purpose .environmentalProtection = true := by decide

example : article1Purpose .publicSafety = true := by decide
example : article1Purpose .revenue = false := by decide

/- 原文
第三条　本市市区内燃放烟花爆竹及相关安全管理活动，适用本条例。
集安市、辉南县、柳河县、通化县人民政府可以根据本行政区域实际情况确定禁止或者限制燃放烟花爆竹的时间、地点和种类。
-/

/- 第二款所列政府权限。集安市、辉南县、柳河县和通化县人民政府可以根据当地实际确定禁限放时间、地点和种类。 -/
inductive FireworksLocalGovernment where
  | jian | huinan | liuhe | tonghuaCounty | dongchang
def article3ListedGovernment : FireworksLocalGovernment → Bool
  | .dongchang => false
  | _ => true

theorem article3_tonghua_county : article3ListedGovernment .tonghuaCounty = true := by decide

example : article3ListedGovernment .liuhe = true := by decide
example : article3ListedGovernment .dongchang = false := by decide

/- 原文
第五条　东昌区、二道江区人民政府及其乡（镇）人民政府、街道办事处应当做好烟花爆竹的安全管理工作。
居（村）民委员会、业主委员会、物业服务人应当协助做好烟花爆竹的安全管理工作。
-/

/- 管理与协助职责。两区及所属乡镇和街道承担管理职责，居村民委员会、业主委员会和物业服务人承担协助职责。 -/
inductive FireworksRole where
  | districtGovernment | townshipGovernment | subdistrictOffice
  | residentsCommittee | ownersCommittee | propertyService
def article5Assists : FireworksRole → Bool
  | .residentsCommittee | .ownersCommittee | .propertyService => true
  | _ => false

theorem article5_property_service_assists : article5Assists .propertyService = true := by decide

example : article5Assists .ownersCommittee = true := by decide
example : article5Assists .subdistrictOffice = false := by decide

/- 原文
第六条　国家机关、社会团体、企业事业单位、学校和其他组织应当开展烟花爆竹安全管理相关法律法规的宣传教育。
广播电视、报刊等新闻媒体应当做好烟花爆竹安全管理相关法律法规的宣传。
-/

/- 宣传责任。法定组织开展宣传教育，新闻媒体做好相关法规宣传。 -/
inductive FireworksPublicityActor where
  | broadcastTelevision | newspaper | school
def article6MediaPublicity : FireworksPublicityActor → Bool
  | .broadcastTelevision | .newspaper => true
  | .school => false

theorem article6_broadcast_media : article6MediaPublicity .broadcastTelevision = true := by decide

example : article6MediaPublicity .newspaper = true := by decide
example : article6MediaPublicity .school = false := by decide

/- 原文
第七条　下列地点，禁止燃放烟花爆竹：
（一）文物保护单位、文物保护点、历史建筑保护范围；
（二）易燃易爆物品生产、经营、储存、运输单位；
（三）山林、草原等重点防火区；
（四）医疗机构、幼儿园、学校、养老机构；
（五）输变电设施安全防护区；
（六）车站、码头、机场等交通枢纽，轨道交通以及铁路线路安全保护区；
（七）市、县两级人民政府规定的其他地点。
-/

/- 学校和幼儿园禁放。以学校、幼儿园这两类场所分别作为法定禁放场所。 -/
def article7EducationSiteProhibited (isSchool isKindergarten : Bool) : Bool :=
  isSchool || isKindergarten

theorem article7_school_prohibited : article7EducationSiteProhibited true false = true := by decide

example : article7EducationSiteProhibited false true = true := by decide
example : article7EducationSiteProhibited false false = false := by decide

/- 原文
第八条　本市市区内除第七条规定禁止燃放烟花爆竹的地点外，其他区域为限制燃放区。限制燃放区的具体范围由市人民政府依法合理划定，并向社会公布；限制燃放区范围应当根据城市发展实际依法合理调整。
在限制燃放区内，自腊月二十三至正月十五期间经应急管理部门依法审批，可以销售个人燃放类烟花爆竹，其他时间禁止销售烟花爆竹。
在限制燃放区内下列时间可以燃放烟花爆竹，其他时间禁止燃放烟花爆竹：
（一）除夕八时至正月初一零时三十分；
（二）正月初一至初五八时至二十三时；
（三）正月十五八时至二十三时。
-/

/- 限放区划定与公告。市政府负责限放区具体范围的依法划定并向社会公布。 -/
def article8DelineationComplete (lawfullyDelineated publiclyAnnounced : Bool) : Bool :=
  lawfullyDelineated && publiclyAnnounced

theorem article8_delineation_requires_publication : article8DelineationComplete true false = false := by decide

example : article8DelineationComplete true true = true := by decide
example : article8DelineationComplete false true = false := by decide

/- 原文
第十条　本市市区遇有气象部门发布的六级以上大风、中度以上霾天气预警期间，禁止燃放烟花爆竹。
-/

/- 气象预警期间的禁放。气象部门所发布的大风或霾预警达到任一规定档次，市区预警期间适用该款禁放。 -/
def article10WarningBan (urban warningActive qualifyingWind qualifyingHaze : Bool) : Bool :=
  urban && warningActive && (qualifyingWind || qualifyingHaze)

theorem article10_wind_warning_suffices : article10WarningBan true true true false = true := by decide

example : article10WarningBan true true false true = true := by decide
example : article10WarningBan true false true true = false := by decide

/- 原文
第十一条　燃放烟花爆竹应当按照燃放说明燃放，不得以危害公共安全和人身、财产安全的方式燃放烟花爆竹。
-/

/- 危害公共、人身或财产安全方式的禁止。危害三类安全中任意一类即落入本条所取禁止规则。 -/
def article11DangerousDischarge (risksPublic risksPersonal risksProperty : Bool) : Bool :=
  risksPublic || risksPersonal || risksProperty

theorem article11_property_danger_prohibited : article11DangerousDischarge false false true = true := by decide

example : article11DangerousDischarge true false false = true := by decide
example : article11DangerousDischarge false false false = false := by decide

/- 原文
第十二条　禁止携带烟花爆竹搭乘公共交通工具。
禁止邮寄烟花爆竹，禁止在托运的行李、包裹、邮件中夹带烟花爆竹。
禁止携带烟花爆竹进入本条例规定的禁止燃放烟花爆竹的区域和地点。
-/

/- 公共交通携带与邮寄禁止。携带烟花爆竹搭乘公共交通工具或邮寄烟花爆竹，均落入所取禁止规则。 -/
def article12TransportBan (carriesOnPublicTransit mailsFireworks : Bool) : Bool :=
  carriesOnPublicTransit || mailsFireworks

theorem article12_mailing_prohibited : article12TransportBan false true = true := by decide

example : article12TransportBan true false = true := by decide
example : article12TransportBan false false = false := by decide

/- 原文
第十七条　没收的非法烟花爆竹以及生产、经营企业弃置的废旧烟花爆竹，由公安机关组织销毁、处置。
-/

/- 组织处置的机关。非法没收或生产经营企业弃置的相关物品由公安机关组织处置。 -/
def article17PoliceAssignment (confiscatedIllegal discardedByBusiness : Bool) : Bool :=
  confiscatedIllegal || discardedByBusiness

theorem article17_discarded_items_assignment : article17PoliceAssignment false true = true := by decide

example : article17PoliceAssignment true false = true := by decide
example : article17PoliceAssignment false false = false := by decide

/- 原文
第十八条　违反本条例规定构成治安管理违法行为的，依照《中华人民共和国治安管理处罚法》有关规定予以处罚；造成国家、集体、个人财产损失或者他人人身伤害的，依法承担民事责任。
-/

/- 民事责任触发条件。违反本条例并导致财产损失或他人人身伤害时，依法承担民事责任。 -/
def article18CivilLiability (violation propertyLoss personalInjury : Bool) : Bool :=
  violation && (propertyLoss || personalInjury)

theorem article18_property_loss : article18CivilLiability true true false = true := by decide

example : article18CivilLiability true false true = true := by decide
example : article18CivilLiability true false false = false := by decide

/- 原文
第十九条　有关部门工作人员在烟花爆竹安全管理工作中，滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，由其所在单位或者相关部门给予处分。
-/

/- 有关工作人员处分。有关部门工作人员在管理中发生列明行为且尚不构成犯罪，由所在单位或者相关部门给予处分。 -/
def article19Discipline (coveredStaff listedMisconduct constitutesCrime : Bool) : Bool :=
  coveredStaff && listedMisconduct && !constitutesCrime

theorem article19_criminal_case_outside_rule : article19Discipline true true true = false := by decide

example : article19Discipline true true false = true := by decide
example : article19Discipline true false false = false := by decide

/- 原文
第二十条　本条例自2018年2月1日起施行。
-/

/- 施行日。按公历日期比较原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article20HasStarted (year month day : Nat) : Bool :=
  decide (year * 10000 + month * 100 + day ≥ 20180201)

theorem article20_prior_day : article20HasStarted 2018 1 31 = false := by decide

example : article20HasStarted 2018 2 1 = true := by decide
example : article20HasStarted 2018 1 31 = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市燃放烟花爆竹安全管理条例»


/- 《通化市燃放烟花爆竹安全管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
-/

namespace LocalLaw.«吉林省».«通化市».«通化市燃放烟花爆竹安全管理条例».Extra2

/- 原文
第二条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
-/

/- 行政管理术语适用范围。法定烟花爆竹范围包括制品以及具条示类别且用于其生产的物品 -/
def fireworksRegulatedArticleScope (finishedFireworks listedInputCategory intendedForFireworksProduction : Bool) : Bool :=
  finishedFireworks || (listedInputCategory && intendedForFireworksProduction)

theorem fireworksRegulatedArticleScopeBoundary :
    fireworksRegulatedArticleScope true true true = true ∧ fireworksRegulatedArticleScope false true false = false := by decide

example : fireworksRegulatedArticleScope true true true = true := by decide
example : fireworksRegulatedArticleScope false true false = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市燃放烟花爆竹安全管理条例».Extra2
