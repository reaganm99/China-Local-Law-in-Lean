import Std

/- 《铜陵市燃放经营烟花爆竹管理规定》
铜陵市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a41dc27379d
-/

namespace LocalLaw.«安徽省».«铜陵市».«铜陵市燃放经营烟花爆竹管理规定»

/- 原文
第一条　为了保障公共安全和公民人身、财产安全，减少环境污染，根据《中华人民共和国生态环境法典》《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本规定。
-/

/- 立法目的。同时列入公共安全、人身安全、财产安全和减少环境污染 -/
def coversStatedPurposes (publicSafety personalSafety propertySafety pollutionReduction : Bool) : Bool :=
  publicSafety && personalSafety && propertySafety && pollutionReduction

theorem completePurposesIncludePollutionReduction (publicSafety personalSafety propertySafety : Bool) :
    coversStatedPurposes publicSafety personalSafety propertySafety false = false := by
  simp [coversStatedPurposes]

example : coversStatedPurposes true true true true = true := by decide
example : coversStatedPurposes true true true false = false := by decide

/- 原文
第二条　本规定适用于本行政区域内燃放和经营烟花爆竹活动。
-/

/- 地域与事项适用范围。适用于本行政区域内的列明事项 -/
def withinRegulatoryScope (insideCity listedActivity : Bool) : Bool :=
  insideCity && listedActivity

theorem listedActivityOutsideCityExcluded (listedActivity : Bool) :
    withinRegulatoryScope false listedActivity = false := by
  rfl

example : withinRegulatoryScope true true = true := by decide
example : withinRegulatoryScope false true = false := by decide

/- 原文
第四条　本市铜官区所辖社区；义安区五松镇隶属社区和城东村、顺安镇隶属社区；郊区大通镇隶属社区、桥南办事处隶属社区范围内禁止燃放烟花爆竹。
禁放区域外，下列地点禁止燃放烟花爆竹：
（一）国家机关驻地和文物保护单位；
（二）车站、码头等交通枢纽以及城市主干道、铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）输变电设施安全保护区内；
（五）医疗机构、幼儿园、学校、敬老院；
（六）山林、风景名胜区、公园、绿地、苗圃；
（七）商场、集贸市场、公共文化活动场所等人员密集场所；
（八）殡仪馆、公墓等公共祭扫场所非指定地点；
（九）县、区人民政府划定并公布的其他地点。
有关单位应当在前款规定的禁放地点设置明显的禁放警示标志。
禁放区域和地点外，县、区人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。
-/

/- 第三款警示标志义务。有关单位在第二款规定的地点设置明显警示标志 -/
def warningSignRequired (responsibleUnit listedPlace : Bool) : Bool :=
  responsibleUnit && listedPlace

theorem listedPlaceRequiresWarningSign (responsibleUnit : Bool)
    (h : responsibleUnit = true) : warningSignRequired responsibleUnit true = true := by
  simp [warningSignRequired, h]

example : warningSignRequired true true = true := by decide
example : warningSignRequired true false = false := by decide

/- 原文
第五条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。
生态环境、气象部门应当通过新闻媒体及时发布重污染天气预报信息，并提示市民在此期间禁止燃放烟花爆竹。
-/

/- 第二款信息发布。生态环境、气象部门须通过新闻媒体及时发布预报并提示市民 -/
def meetsWarningNoticeRequirements (throughNewsMedia timelyForecast publicReminder : Bool) : Bool :=
  throughNewsMedia && timelyForecast && publicReminder

theorem forecastAloneInsufficient (throughNewsMedia timelyForecast : Bool) :
    meetsWarningNoticeRequirements throughNewsMedia timelyForecast false = false := by
  simp [meetsWarningNoticeRequirements]

example : meetsWarningNoticeRequirements true true true = true := by decide
example : meetsWarningNoticeRequirements true true false = false := by decide

/- 原文
第七条　禁止在禁放区域内和禁放地点销售烟花爆竹。
前款规定的区域、地点外，允许经营的个人燃放类烟花爆竹的品种和规格应当符合国家标准。
-/

/- 第二款产品标准义务。对条文所称允许经营的品种和规格均要求符合国家标准 -/
def meetsNationalProductStandards (varietyCompliant specificationCompliant : Bool) : Bool :=
  varietyCompliant && specificationCompliant

theorem nonstandardSpecificationFails (varietyCompliant : Bool) :
    meetsNationalProductStandards varietyCompliant false = false := by
  simp [meetsNationalProductStandards]

example : meetsNationalProductStandards true true = true := by decide
example : meetsNationalProductStandards true false = false := by decide

/- 原文
第八条　除准许经营烟花爆竹的批发企业、零售经营者和燃放作业单位外，禁止其他单位和个人以经营为目的储存烟花爆竹。
禁止在烟花爆竹经营许可证载明的储存（零售）场所以外储存烟花爆竹。
烟花爆竹零售经营者存放的烟花爆竹数量不得超过零售许可证载明的数量。
-/

/- 第三款零售许可数量上限。零售经营者的存放数量不得超过许可证载明数量 -/
def withinRetailLicenseLimit (stored licensed : Nat) : Bool := decide (stored ≤ licensed)

theorem aboveLicensedLimitFails (stored licensed : Nat) (h : licensed < stored) :
    withinRetailLicenseLimit stored licensed = false := by
  simp [withinRetailLicenseLimit, Nat.not_le_of_gt h]

example : withinRetailLicenseLimit 1 1 = true := by decide
example : withinRetailLicenseLimit 2 1 = false := by decide

/- 原文
第九条　市和县、区人民政府确定的重大活动，确需在本规定第四条第一款规定的范围内燃放烟花爆竹的，由市和县、区人民政府决定并向社会公告。需要办理有关手续的，按照有关法律、法规的规定执行。
-/

/- 政府决定及公告程序。本条适用的重大活动须由有关政府决定并向社会公告 -/
def completesGovernmentDecisionProcedure (governmentDecision publicAnnouncement : Bool) : Bool :=
  governmentDecision && publicAnnouncement

theorem unpublishedDecisionIncomplete (governmentDecision : Bool) :
    completesGovernmentDecisionProcedure governmentDecision false = false := by
  simp [completesGovernmentDecisionProcedure]

example : completesGovernmentDecisionProcedure true true = true := by decide
example : completesGovernmentDecisionProcedure true false = false := by decide

/- 原文
第十条　各级人民政府和有关部门、政府派出机关、社区公共服务中心、村（居）民委员会，以及其他机关、社会团体、企事业单位、学校，应当开展烟花爆竹安全管理的宣传教育活动，并在重大节日期间加大对烟花爆竹安全管理的宣传力度。
广播、电视、报刊、互联网等媒体，应当开展烟花爆竹安全管理公益性宣传工作。
监护人应当对未成年人进行安全燃放烟花爆竹的教育和监管。
-/

/- 第二款媒体公益宣传。广播、电视、报刊和互联网等媒体承担公益性宣传义务 -/
inductive PublicityOutlet where
  | radio | television | press | internet | otherMedia | nonMedia

def mediaPublicityRequired : PublicityOutlet → Bool
  | .nonMedia => false
  | _ => true

theorem radioAndInternetHavePublicityDuty :
    mediaPublicityRequired .radio = true ∧ mediaPublicityRequired .internet = true := by decide

example : mediaPublicityRequired .press = true := by decide
example : mediaPublicityRequired .nonMedia = false := by decide

/- 原文
第十三条　违反本规定第四条第一款、第二款，第五条第一款和第六条第一项至第四项规定的，由公安部门责令停止燃放，处五百元罚款；构成违反治安管理行为的，依法给予治安管理处罚。
-/

/- 本条所列违反规定的罚款。公安部门对本条列明的违反行为处以五百元罚款 -/
def articleThirteenFine (coveredViolation : Bool) : Option Nat :=
  if coveredViolation then some 500 else none

theorem coveredViolationCarriesFixedFine (coveredViolation : Bool)
    (h : coveredViolation = true) : articleThirteenFine coveredViolation = some 500 := by
  simp [articleThirteenFine, h]

example : articleThirteenFine true = some 500 := by decide
example : articleThirteenFine false = none := by decide

/- 原文
第十七条　行政管理部门及其工作人员违反本规定，有下列情形之一尚不构成犯罪的，由有关行政管理部门或者监察机关责令改正；依法对负有责任的领导人员和直接责任人员给予警告或者记过处分；情节较重的，给予记大过或者降级处分；情节严重的，给予撤职处分：
（一）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
（二）对违法经营、储存、燃放烟花爆竹的行为不依法查处的；
（三）对举报人的举报不受理、不及时处理的；
（四）其他滥用职权、玩忽职守、徇私舞弊等情形。
-/

/- 不受理或不及时处理举报时的责令改正。举报处理违反第三项且尚不构成犯罪时，适用本条责令改正 -/
def correctionRequiredForReportHandling (accepted timely constitutesCrime : Bool) : Bool :=
  (!accepted || !timely) && !constitutesCrime

theorem untimelyReportHandlingRequiresCorrection (accepted : Bool) :
    correctionRequiredForReportHandling accepted false false = true := by
  simp [correctionRequiredForReportHandling]

example : correctionRequiredForReportHandling true false false = true := by decide
example : correctionRequiredForReportHandling true true false = false := by decide

/- 原文
第十八条　本规定自2017年1月1日起施行。
-/

/- 施行日。采用年月日整数编码比较日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def statedCommencementReached (date : Nat) : Bool := decide (20170101 ≤ date)

theorem originalFireworksCommencementBoundary :
    statedCommencementReached 20170101 = true ∧ statedCommencementReached 20161231 = false := by
  decide

example : statedCommencementReached 20170101 = true := by decide
example : statedCommencementReached 20161231 = false := by decide

end LocalLaw.«安徽省».«铜陵市».«铜陵市燃放经营烟花爆竹管理规定»
