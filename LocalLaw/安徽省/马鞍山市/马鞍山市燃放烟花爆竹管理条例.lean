import Std

/- 《马鞍山市燃放烟花爆竹管理条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2019-01-03，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市燃放烟花爆竹管理条例»

/- 原文
第一条　为了保障公共安全和人身、财产安全，维护社会秩序，减少环境污染，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的中的社会秩序与环境保护。维护社会秩序并减少环境污染。 -/
def coversOrderAndPollutionPurposes (maintainsPublicOrder reducesPollution : Bool) : Bool :=
  maintainsPublicOrder && reducesPollution

theorem coversOrderAndPollutionPurposesPositive : coversOrderAndPollutionPurposes true true = true := by decide

example : coversOrderAndPollutionPurposes true true = true := by decide
example : coversOrderAndPollutionPurposes true false = false := by decide

/- 原文
第三条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火药等物品。
-/

/- 定义中成品的明示纳入。烟花爆竹制品是本条例明示纳入的类别之一。 -/
def finishedProductClassification (isFinishedFireworksProduct : Bool) : Option Bool :=
  if isFinishedFireworksProduct then some true else none

theorem finishedProductIncluded : finishedProductClassification true = some true := by decide

example : finishedProductClassification true = some true := by decide
example : finishedProductClassification false = none := by decide

/- 原文
第四条　本市花山区、雨山区行政区域内禁止燃放烟花爆竹。
含山县、和县、当涂县、博望区人民政府在本行政区域内，依法确定禁止燃放烟花爆竹的时段、场所、区域。
-/

/- 花山区、雨山区内的行政禁放。在花山区或雨山区行政区域内禁止燃放。 -/
def fixedDistrictProhibition (inHuashan inYushan : Bool) : Bool :=
  inHuashan || inYushan

theorem fixedDistrictProhibitionPositive : fixedDistrictProhibition true false = true := by decide

example : fixedDistrictProhibition true false = true := by decide
example : fixedDistrictProhibition false false = false := by decide

/- 原文
第五条　黄色及以上等级重污染天气预警期间，本市行政区域全面禁止燃放烟花爆竹。重污染天气预警信息由市人民政府按照规定程序向社会公布。
-/

/- 重污染预警期间的行政禁放。在本市范围内，黄色及以上重污染预警期间全面禁放。 -/
def citywideAlertProhibition (inCity yellowOrHigherAlertActive : Bool) : Bool :=
  inCity && yellowOrHigherAlertActive

theorem citywideAlertProhibitionPositive : citywideAlertProhibition true true = true := by decide

example : citywideAlertProhibition true true = true := by decide
example : citywideAlertProhibition true false = false := by decide

/- 原文
第六条　在禁止燃放烟花爆竹区域和场所，禁止销售烟花爆竹。
-/

/- 禁放地点的销售禁令。禁放区域和场所禁止销售烟花爆竹。 -/
def saleProhibitedAtRestrictedLocation (isFireworksSale isRestrictedLocation : Bool) : Bool :=
  isFireworksSale && isRestrictedLocation

theorem saleProhibitedAtRestrictedLocationPositive : saleProhibitedAtRestrictedLocation true true = true := by decide

example : saleProhibitedAtRestrictedLocation true true = true := by decide
example : saleProhibitedAtRestrictedLocation true false = false := by decide

/- 原文
第七条　禁止携带烟花爆竹搭乘公共交通工具。
禁止邮寄烟花爆竹，禁止在托运的行李、包裹、邮件中夹带烟花爆竹。
-/

/- 公共交通的行政禁令。禁止携带烟花爆竹搭乘公共交通工具。 -/
def carriageOnPublicTransportProhibited (carriesFireworks usesPublicTransport : Bool) : Bool :=
  carriesFireworks && usesPublicTransport

theorem carriageOnPublicTransportProhibitedPositive : carriageOnPublicTransportProhibited true true = true := by decide

example : carriageOnPublicTransportProhibited true true = true := by decide
example : carriageOnPublicTransportProhibited true false = false := by decide

/- 原文
第十条　各级人民政府及其有关部门、街道办事处、村（居）民委员会，以及企事业单位、社会团体、学校应当开展禁止燃放烟花爆竹的宣传教育活动。
广播、电视、报刊、互联网等媒体，应当开展禁止燃放烟花爆竹的公益性宣传工作。
未成年人的监护人应当对未成年人进行禁止燃放烟花爆竹的教育和监管。
-/

/- 媒体的公益宣传义务。广播、电视、报刊、互联网等媒体应当开展禁放公益性宣传。 -/
def mediaSatisfiesPublicityDuty (isMediaOutlet publicizesProhibition : Bool) : Bool :=
  isMediaOutlet && publicizesProhibition

theorem mediaSatisfiesPublicityDutyPositive : mediaSatisfiesPublicityDuty true true = true := by decide

example : mediaSatisfiesPublicityDuty true true = true := by decide
example : mediaSatisfiesPublicityDuty true false = false := by decide

/- 原文
第十一条　村（居）民委员会，从事物业服务、婚丧喜庆服务以及宾馆、酒店的经营者，对服务对象或者服务区域违法燃放烟花爆竹的行为，应当及时予以劝阻，劝阻无效的应当及时向公安部门举报。
-/

/- 违法燃放劝阻无效后的举报。规定主体对相关违法行为劝阻无效后应及时举报。 -/
def mustReportAfterFailedIntervention (isCoveredPartyAndIncident interventionFailed : Bool) : Bool :=
  isCoveredPartyAndIncident && interventionFailed

theorem mustReportAfterFailedInterventionPositive : mustReportAfterFailedIntervention true true = true := by decide

example : mustReportAfterFailedIntervention true true = true := by decide
example : mustReportAfterFailedIntervention true false = false := by decide

/- 原文
第十三条　逢重大公共活动，确需在花山区、雨山区行政区域内举办焰火晚会或者其他大型焰火燃放活动的，应当经市人民政府同意后，由主办单位依照法律、法规的规定申请许可；属于县（区）人民政府确定的禁止燃放烟花爆竹区域、场所、时段的，应当经县（区）人民政府同意后，由主办单位依照法律、法规的规定申请许可。
-/

/- 花山、雨山重大公共活动的许可程序。确需在两区举办大型焰火活动的，主办方须在市政府同意后依法申请。 -/
def cityConsentThenPermitApplication (priorCityConsent organizerAppliesForPermit : Bool) : Bool :=
  priorCityConsent && organizerAppliesForPermit

theorem cityConsentThenPermitApplicationPositive : cityConsentThenPermitApplication true true = true := by decide

example : cityConsentThenPermitApplication true true = true := by decide
example : cityConsentThenPermitApplication true false = false := by decide

/- 原文
第十九条　在禁止燃放烟花爆竹管理工作中负有责任的单位及其工作人员，有下列行为之一的，由有关部门对主要负责人、直接责任人，依法给予处分。
（一）不履行禁止燃放烟花爆竹管理职责的；
（二）对举报人的举报不受理、不及时调查处理的；
（三）对不符合法定条件的许可申请予以许可的；
（四）对违反本条例规定应予处罚的违法行为不处罚的；
（五）违法实施行政处罚的；
（六）其他违法行为。
-/

/- 举报处理失职的行政处分。负有责任的单位及其人员不受理举报或未及时调查处理，触发依法处分。 -/
def complaintMishandlingTriggersDiscipline (hasManagementResponsibility mishandledReport : Bool) : Bool :=
  hasManagementResponsibility && mishandledReport

theorem complaintMishandlingTriggersDisciplinePositive : complaintMishandlingTriggersDiscipline true true = true := by decide

example : complaintMishandlingTriggersDiscipline true true = true := by decide
example : complaintMishandlingTriggersDiscipline true false = false := by decide

/- 原文
第二十一条　在禁止燃放烟花爆竹的区域、场所、时段内，施放电子礼炮等烟花爆竹替代物品，造成环境污染的，依照有关法律、法规的规定处罚。
-/

/- 禁放限制内的替代物污染处罚。禁放区域、场所、时段内施放替代物并造成污染的，依相关规定处罚。 -/
def pollutingSubstituteTriggersPenalty (withinDischargeRestriction substituteDischargeCausedPollution : Bool) : Bool :=
  withinDischargeRestriction && substituteDischargeCausedPollution

theorem pollutingSubstituteTriggersPenaltyPositive : pollutingSubstituteTriggersPenalty true true = true := by decide

example : pollutingSubstituteTriggersPenalty true true = true := by decide
example : pollutingSubstituteTriggersPenalty true false = false := by decide

/- 原文
第二十二条　本条例自2019年2月1日起施行。
— 1 —
-/

/- 施行日。按条文明定日期起算。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (day : Nat) : Bool :=
  20190201 ≤ day

theorem commencementDay : onOrAfterCommencement 20190201 = true := by decide

example : onOrAfterCommencement 20190201 = true := by decide
example : onOrAfterCommencement 20190131 = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市燃放烟花爆竹管理条例»
