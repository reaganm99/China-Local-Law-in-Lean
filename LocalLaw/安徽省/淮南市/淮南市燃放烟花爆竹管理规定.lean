import Std

/- 《淮南市燃放烟花爆竹管理规定》
淮南市人民代表大会常务委员会 · 索引公布日 2018-10-18，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市燃放烟花爆竹管理规定»

/- 原文
第一条　为了加强燃放烟花爆竹安全管理，改善环境质量，保障公共安全和公民人身、财产的安全，根据国务院《烟花爆竹安全管理条例》等有关法律、行政法规，结合本市实际，制定本规定。
-/

/- 立法目的。公共安全保障与环境质量改善属于明示立法目的。 -/
def fireworksPurpose (publicSafety environmentalQuality : Bool) : Bool :=
  publicSafety || environmentalQuality

theorem fireworksPurposeRule : fireworksPurpose true false = true := rfl

example : fireworksPurpose false true = true := by decide
example : fireworksPurpose false false = false := by decide

/- 原文
第二条　本规定适用于本市行政区域内燃放烟花爆竹及其相关安全监督管理工作。
举办焰火晚会以及其他大型焰火燃放活动，适用有关法律、行政法规的规定。
-/

/- 一般适用范围。市域内一般燃放及相关监督管理适用本规定，大型焰火活动另依有关法律、行政法规办理。 -/
def ordinaryMunicipalScope (withinCity discharge supervision largeDisplay : Bool) : Bool :=
  withinCity && (discharge || supervision) && !largeDisplay

theorem ordinaryMunicipalScopeRule : ordinaryMunicipalScope true true false false = true := rfl

example : ordinaryMunicipalScope true false true false = true := by decide
example : ordinaryMunicipalScope true true false true = false := by decide

/- 原文
第五条　机关、企业事业单位、社会团体和其他组织，是本单位燃放烟花爆竹安全管理的责任主体，应当组织开展燃放烟花爆竹安全管理宣传教育，做好本单位燃放烟花爆竹安全管理工作。
居民委员会、村民委员会、业主委员会、物业服务企业应当加强燃放烟花爆竹管理的日常宣传、引导、监督，及时劝阻、报告违反规定燃放烟花爆竹行为。
提供庆典、婚庆、殡仪等服务的经营者和宾馆、酒店等单位，应当提前告知服务对象禁止燃放烟花爆竹的规定，并对违反规定燃放烟花爆竹的行为及时劝阻、报告。
国家工作人员应当模范遵守燃放烟花爆竹安全管理的法律、法规和本市有关规定。
-/

/- 经营者提前告知。列明服务经营者、宾馆或酒店应提前向服务对象告知禁放规定。 -/
def advanceNoticeDuty (eventProvider lodgingProvider serviceRecipient : Bool) : Bool :=
  (eventProvider || lodgingProvider) && serviceRecipient

theorem advanceNoticeDutyRule : advanceNoticeDuty true false true = true := rfl

example : advanceNoticeDuty false true true = true := by decide
example : advanceNoticeDuty false false true = false := by decide

/- 原文
第六条　广播、电视、报刊、网络等媒体应当开展燃放烟花爆竹安全管理和移风易俗的公益宣传。
学校和未成年人的监护人应当加强对学生、未成年人燃放烟花爆竹安全的教育和监管。
-/

/- 媒体公益宣传。广播、电视、报刊及网络媒体承担本条公益宣传义务。 -/
def mediaPublicityDuty (radio television press onlineMedia : Bool) : Bool :=
  radio || television || press || onlineMedia

theorem mediaPublicityDutyRule : mediaPublicityDuty false false true false = true := rfl

example : mediaPublicityDuty false false false true = true := by decide
example : mediaPublicityDuty false false false false = false := by decide

/- 原文
第七条　田家庵区、谢家集区、八公山区、大通区行政区域内禁止燃放烟花爆竹。
寿县、凤台县、潘集区人民政府应当确定并公布禁止或者限制燃放烟花爆竹的区域、时间。毛集社会发展综合实验区禁止或者限制燃放烟花爆竹的区域、时间由其管理委员会报请市人民政府决定后公布。
-/

/- 公布职责。寿县、凤台县与潘集区政府应确定并公布相关区域和时间。 -/
def countyPublicationDuty (shouCounty fengtaiCounty panjiDistrict : Bool) : Bool :=
  shouCounty || fengtaiCounty || panjiDistrict

theorem countyPublicationDutyRule : countyPublicationDuty false false true = true := rfl

example : countyPublicationDuty false true false = true := by decide
example : countyPublicationDuty false false false = false := by decide

/- 原文
第八条　禁止燃放烟花爆竹区域外，下列地点禁止燃放烟花爆竹：
（一）国家机关、人民团体和广播电台、电视台等重要新闻单位；
（二）火车站、汽车站、码头等交通枢纽以及铁路线路安全保护区；
（三）商场（超市）、影剧院、旅游景区、公园等人员密集的公共场所；
（四）教育、科研、医疗等单位和养老机构、儿童福利院；
（五）博物馆、图书馆、档案馆、文物保护单位；
（六）经营性墓地、陵园；
（七）重要军事设施保护区；
（八）企业生产经营场所、物资储存仓库；
（九）山林、苗圃等重点防火区；
（十）生产、储存、经营易燃易爆物品、民用爆炸物品、化学危险品的场所，加油（气）站、输气（油）管线、输变电设施安全保护区；
（十一）高层建筑、停车场（库）；
（十二）市人民政府和县、区人民政府规定的其他地点。
禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。
-/

/- 禁放地点管理。禁放地点的所有权人、使用权人或管理单位应设置并维护警示标识。 -/
def warningSignDuty (prohibitedSite owner user manager : Bool) : Bool :=
  prohibitedSite && (owner || user || manager)

theorem warningSignDutyRule : warningSignDuty true false true false = true := rfl

example : warningSignDuty true false false true = true := by decide
example : warningSignDuty false true false false = false := by decide

/- 原文
第九条　禁止燃放烟花爆竹的区域外，燃放烟花爆竹应当遵守下列安全燃放要求：
（一）不得向行人、车辆、建（构）筑物、林木、绿地、窨井等投掷烟花爆竹；
（二）不得妨碍行人、车辆安全通行和影响交通秩序；
（三）不得在建筑物走廊、楼梯、屋顶、阳台、窗口燃放烟花爆竹；
（四）不得未经许可燃放专业燃放类烟花爆竹；
（五）不得以其他危害公共安全和人身、财产安全的方式燃放。
-/

/- 专业类许可。一般禁放区域外，未经许可仍不得燃放专业燃放类烟花爆竹。 -/
def professionalPermitViolation (outsideBanArea professionalCategory permitted : Bool) : Bool :=
  outsideBanArea && professionalCategory && !permitted

theorem professionalPermitViolationRule : professionalPermitViolation true false false = false := rfl

example : professionalPermitViolation true true false = true := by decide
example : professionalPermitViolation true true true = false := by decide

/- 原文
第十条　空气重污染黄色、橙色、红色预警期间，本市行政区域内禁止燃放烟花爆竹。
市人民政府应当通过新闻媒体及时发布空气重污染黄色、橙色、红色预警信息，告知公民在此期间禁止燃放烟花爆竹。
-/

/- 污染预警发布。市政府应及时经新闻媒体发布黄色、橙色或红色重污染预警信息。 -/
def pollutionNoticeDuty (yellow orange red : Bool) : Bool :=
  yellow || orange || red

theorem pollutionNoticeDutyRule : pollutionNoticeDuty true false false = true := rfl

example : pollutionNoticeDuty false true false = true := by decide
example : pollutionNoticeDuty false false false = false := by decide

/- 原文
第十一条　禁止燃放烟花爆竹的区域和地点，不得设置烟花爆竹销售网点。
-/

/- 销售网点设置。禁放区域或地点内不得设烟花爆竹销售网点。 -/
def salesOutletProhibited (prohibitedArea prohibitedSite : Bool) : Bool :=
  prohibitedArea || prohibitedSite

theorem salesOutletProhibitedRule : salesOutletProhibited false true = true := rfl

example : salesOutletProhibited true false = true := by decide
example : salesOutletProhibited false false = false := by decide

/- 原文
第十三条　居民委员会、村民委员会、业主委员会对管理区域违反规定燃放烟花爆竹行为不劝阻或者不报告的，由其所在地的乡镇人民政府、街道办事处责令改正。
-/

/- 责令改正。相关委员会发现管理区域违规行为却未劝阻或未报告的，由所在地乡镇政府或街道办责令改正。 -/
def committeeCorrection (coveredCommittee localViolation dissuaded reported : Bool) : Bool :=
  coveredCommittee && localViolation && (!dissuaded || !reported)

theorem committeeCorrectionRule : committeeCorrection true true false true = true := rfl

example : committeeCorrection true true true false = true := by decide
example : committeeCorrection true true true true = false := by decide

/- 原文
第十六条　违反本规定第十一条规定，在禁止燃放烟花爆竹区域和地点销售烟花爆竹的，由安全生产监督管理部门依照《烟花爆竹安全管理条例》和其他有关规定予以处罚。
-/

/- 销售处罚职责。在禁放区域或地点销售且违反第十一条的，由安全生产监督管理部门依法处罚。 -/
def salesEnforcement (articleElevenViolation sale prohibitedLocation : Bool) : Bool :=
  articleElevenViolation && sale && prohibitedLocation

theorem salesEnforcementRule : salesEnforcement true true false = false := rfl

example : salesEnforcement true true true = true := by decide
example : salesEnforcement true false true = false := by decide

/- 原文
第十七条　烟花爆竹安全管理有关部门及其工作人员违反本规定，有下列情形之一的，由有关部门或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：
（一）对相关投诉举报不及时登记、查处的；
（二）对违法储存、经营、运输、燃放烟花爆竹的行为不依法查处的；
（三）泄露举报人身份信息的；
（四）其他滥用职权、玩忽职守、徇私舞弊的情形。
-/

/- 泄露举报信息处分。有关部门及其工作人员泄露举报人身份信息的，依法给予处分。 -/
def reporterDisclosureDiscipline (coveredActor disclosedIdentity : Bool) : Bool :=
  coveredActor && disclosedIdentity

theorem reporterDisclosureDisciplineRule : ∀ b, reporterDisclosureDiscipline false b = false := by intro b; rfl

example : reporterDisclosureDiscipline true true = true := by decide
example : reporterDisclosureDiscipline true false = false := by decide

/- 原文
第十九条　本规定自2019年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。本规定自2019年1月1日起施行，前一日未达到起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def dateReachesStart (date : Nat) : Bool :=
  decide (20190101 ≤ date)

theorem dateReachesStartRule : dateReachesStart 20190101 = true ∧ dateReachesStart 20181231 = false := by decide

example : dateReachesStart 20190101 = true := by decide
example : dateReachesStart 20181231 = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市燃放烟花爆竹管理规定»
