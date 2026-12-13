import Std

/- 《合肥市燃放烟花爆竹管理规定》
合肥市人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市燃放烟花爆竹管理规定»

/- 原文
第一条　为了加强燃放烟花爆竹安全管理，改善环境质量，保障公共安全和公民人身、财产的安全，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本规定。
-/

/- 立法目的涵盖改善环境质量和保障公共安全。。立法目的涵盖改善环境质量和保障公共安全。 -/
def statedPurpose (environmentalQuality publicSafety : Bool) : Bool :=
  environmentalQuality && publicSafety
theorem statedPurposeRule : statedPurpose true true = true := by decide
example : statedPurpose true true = true := by decide
example : statedPurpose true false = false := by decide

/- 原文
第二条　本规定适用于本市行政区域燃放烟花爆竹及其相关安全管理工作。
-/

/- 本规定适用于市域内燃放活动及其相关管理。。本规定适用于市域内燃放活动及其相关管理。 -/
def localScope (withinCity dischargeOrRelatedAdministration : Bool) : Bool :=
  withinCity && dischargeOrRelatedAdministration
theorem localScopeRule : localScope true true = true := by decide
example : localScope true true = true := by decide
example : localScope true false = false := by decide

/- 原文
第五条　机关、企事业单位、社会团体、其他组织，是本单位燃放烟花爆竹安全管理的责任主体，应当做好本单位燃放烟花爆竹安全管理工作。
居（村）民委员会、业主委员会、物业服务企业应当加强日常宣传、引导、监督，发现和劝阻违法燃放行为，可以组织属地管理或者服务区域的居民、村民、单位以及宾馆、酒店等单位，制定燃放烟花爆竹安全管理公约，并监督实施。
居（村）民委员会、业主委员会、物业服务企业以及宾馆、酒店等单位，对属地管理或者服务区域违反规定燃放烟花爆竹的行为，应当及时予以劝阻，或者向公安机关举报。
-/

/- 居村委会、业委会等法定主体应劝阻或报告管理服务范围内的违规。。居村委会、业委会等法定主体应劝阻或报告管理服务范围内的违规。 -/
def localResponseDuty (coveredOrganization localViolation : Bool) : Bool :=
  coveredOrganization && localViolation
theorem localResponseDutyRule : localResponseDuty true true = true := by decide
example : localResponseDuty true true = true := by decide
example : localResponseDuty true false = false := by decide

/- 原文
第六条　市、县（市、区）、乡镇人民政府及其有关部门、街道办事处、居（村）民委员会，以及企事业单位、社会团体应当定期组织开展燃放烟花爆竹安全管理的宣传。
广播、电视、报刊、网络等媒体应当定期开展燃放烟花爆竹安全管理和移风易俗的公益宣传。
学校和未成年人的监护人应当加强对学生、未成年人燃放烟花爆竹安全的教育和监管。
-/

/- 各级政府及列举的有关组织应定期开展宣传。。各级政府及列举的有关组织应定期开展宣传。 -/
def periodicAwarenessDuty (listedOrganization periodicActivity : Bool) : Bool :=
  listedOrganization && periodicActivity
theorem periodicAwarenessDutyRule : periodicAwarenessDuty true true = true := by decide
example : periodicAwarenessDuty true true = true := by decide
example : periodicAwarenessDuty true false = false := by decide

/- 原文
第七条　瑶海区、庐阳区、蜀山区、包河区、高新技术产业开发区、经济技术开发区、新站高新技术产业开发区、合肥巢湖经济开发区禁止燃放烟花爆竹。
肥东县、肥西县、长丰县、庐江县、巢湖市人民政府应当确定并公布禁止或者限制燃放烟花爆竹的区域。
-/

/- 所列县市人民政府应确定并公布禁止或限制区域。。所列县市人民政府应确定并公布禁止或限制区域。 -/
def publicationDuty (listedCountyGovernment designatedArea : Bool) : Bool :=
  listedCountyGovernment && designatedArea
theorem publicationDutyRule : publicationDuty true true = true := by decide
example : publicationDuty true true = true := by decide
example : publicationDuty true false = false := by decide

/- 原文
第八条　禁止燃放烟花爆竹区域外，下列场所禁止燃放烟花爆竹：
（一）国家机关；
（二）文物保护单位；
（三）交通枢纽及城市主干道、轨道交通设施、铁路线路安全保护区内；
（四）易燃易爆等危险物品生产、储存、经营单位及周边一百米范围内；
（五）输变电设施安全保护区内；
（六）医疗机构、养老机构、学校、图书馆、档案馆、博物馆、儿童活动场所等及其周边；
（七）经营性墓地、公益性墓地、陵园；
（八）监狱、看守所、拘留所、戒毒所等及其周边；
（九）风景名胜区、山林、公园、绿地、苗圃；
（十）商场、集贸市场、公共文化活动场所等人员密集地；
（十一）其他应当禁止燃放烟花爆竹的场所。
禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。
-/

/- 禁止燃放场所的所有权人、使用权人或管理单位须设置和维护警示标识。。禁止燃放场所的所有权人、使用权人或管理单位须设置和维护警示标识。 -/
def signDuty (coveredResponsibleParty prohibitedSite : Bool) : Bool :=
  coveredResponsibleParty && prohibitedSite
theorem signDutyRule : signDuty true true = true := by decide
example : signDuty true true = true := by decide
example : signDuty true false = false := by decide

/- 原文
第九条　禁止燃放烟花爆竹区域和场所，不得燃放烟花爆竹；限制燃放烟花爆竹区域，只能在规定的时间、规定的区域燃放规定等级的烟花爆竹。
-/

/- 限制区域内只有时间、区域和等级均符合规定时才满足本条条件。。同时检验各项限制。 -/
def restrictedAreaConditions (correctTime correctArea correctGrade : Bool) : Bool :=
  correctTime && correctArea && correctGrade
theorem restrictedAreaConditionsRule : restrictedAreaConditions true true true = true := by decide
example : restrictedAreaConditions true true true = true := by decide
example : restrictedAreaConditions true true false = false := by decide

/- 原文
第十条　在禁止燃放烟花爆竹区域，不得设置烟花爆竹销售网点，不得销售烟花爆竹。
限制燃放烟花爆竹区域只能设置烟花爆竹临时零售网点，安全生产监督管理部门应当按照合理布局、总量控制、逐步减少的原则进行审批。
-/

/- 限制燃放区域只允许临时零售网点进入审批。。限制燃放区域只允许临时零售网点进入审批。 -/
def temporaryRetailCondition (restrictedArea temporaryRetailOutlet : Bool) : Bool :=
  restrictedArea && temporaryRetailOutlet
theorem temporaryRetailConditionRule : temporaryRetailCondition true true = true := by decide
example : temporaryRetailCondition true true = true := by decide
example : temporaryRetailCondition true false = false := by decide

/- 原文
第十一条　烟花爆竹的批发企业、零售经营者应当如实记录烟花爆竹经营信息。
-/

/- 批发企业和零售经营者须如实记录经营信息。。批发企业和零售经营者须如实记录经营信息。 -/
def accurateRecords (wholesalerOrRetailer truthfulRecord : Bool) : Bool :=
  wholesalerOrRetailer && truthfulRecord
theorem accurateRecordsRule : accurateRecords true true = true := by decide
example : accurateRecords true true = true := by decide
example : accurateRecords true false = false := by decide

/- 原文
第十四条　居（村）民委员会、业主委员会对属地管理或者服务区域违反规定燃放烟花爆竹行为不劝阻、不举报的，由其所在地的乡（镇）人民政府、街道办事处责令改正。
-/

/- 属地或者服务区违规时，居村委会或业委会既未劝阻又未举报，应被责令改正。。检验主体、违规和两项不作为。 -/
def correctionDuty (coveredBody localViolation dissuaded reported : Bool) : Bool :=
  coveredBody && localViolation && !dissuaded && !reported
theorem correctionDutyRule : correctionDuty true true false false = true := by decide
example : correctionDuty true true false false = true := by decide
example : correctionDuty true true false true = false := by decide

/- 原文
第十八条　烟花爆竹安全管理有关部门及其工作人员违反本规定，有下列情形之一的，由有关部门或者监察部门依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）对相关投诉举报不及时登记、查处和反馈的；
（二）对违法生产、销售、运输、燃放烟花爆竹的行为不依法查处的；
（三）其他滥用职权、玩忽职守、徇私舞弊等情形。
-/

/- 管理部门及工作人员未及时登记、查处、反馈投诉举报的，依法处理。。管理部门及工作人员未及时登记、查处、反馈投诉举报的，依法处理。 -/
def complaintDiscipline (coveredAuthorityOrStaff untimelyComplaintHandling : Bool) : Bool :=
  coveredAuthorityOrStaff && untimelyComplaintHandling
theorem complaintDisciplineRule : complaintDiscipline true true = true := by decide
example : complaintDiscipline true true = true := by decide
example : complaintDiscipline true false = false := by decide

/- 原文
第二十条　本规定自2018年1月1日起施行，《合肥市禁止燃放烟花爆竹的规定》同时废止。
PAGE
— 8 —
-/

/- 起算日为2018年1月1日。。以YYYYMMDD整数表示有效日历日期并核验起点边界。 -/
def effectiveStart (date : Nat) : Bool :=
  decide (20180101 ≤ date)
theorem effectiveStartRule : effectiveStart 20180101 = true := by decide
example : effectiveStart 20180101 = true := by decide
example : effectiveStart 20171231 = false := by decide

end LocalLaw.«安徽省».«合肥市».«合肥市燃放烟花爆竹管理规定»
