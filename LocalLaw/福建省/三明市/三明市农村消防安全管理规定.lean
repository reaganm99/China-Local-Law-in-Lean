import Std

/- 《三明市农村消防安全管理规定》
三明市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86
-/

namespace LocalLaw.«福建省».«三明市».«三明市农村消防安全管理规定»

/- 原文
第十条　利用自建住宅从事生产经营活动的单位和个人，应当履行下列消防安全责任：
（一）完善消防设施，配置消防器材，并保持完好有效；
（二）遵守消防安全操作规程，规范用火、用电、用油、用气和仓储物品的消防安全管理；
（三）开展经常性消防安全检查，及时消除火灾隐患；
（四）生产经营区域与居住区域实施防火分隔；
（五）保持疏散通道、安全出口畅通；
（六）法律、法规规定的其他责任。
-/

/- 自建住宅生产经营的消防检查与整改责任。利用自建住宅从事生产经营的单位和个人须经常检查并及时消除火灾隐患 -/
def businessInspectionDutyMet (regularChecks timelyCorrection : Bool) : Bool :=
  regularChecks && timelyCorrection

theorem inspectionDoesNotReplaceCorrection (regularChecks : Bool) :
    businessInspectionDutyMet regularChecks false = false := by
  cases regularChecks <;> rfl

example : businessInspectionDutyMet true true = true := by decide
example : businessInspectionDutyMet false true = false := by decide

/- 原文
第十一条　民间信仰活动场所管理者是消防安全责任人。民间信仰活动场所应当履行下列消防安全责任：
（一）完善消防设施，配置消防器材，并保持完好有效；
（二）规范燃香、燃烛、焚纸和燃放烟花爆竹等火源管理，划定专门的燃放、焚烧区域；
（三）实行登记编号管理的，定期开展消防安全检查，组织灭火和应急疏散演练，及时消除消防安全隐患；
（四）保持疏散通道、安全出口畅通；
（五）法律、法规规定的其他责任。
-/

/- 第三项登记场所的检查、演练和整改。实行登记编号管理的场所须定期检查、组织演练并及时消除隐患 -/
def venueInspectionDutyAppliesAndUnmet
    (registered regularChecks drills timelyCorrection : Bool) : Bool :=
  registered && !(regularChecks && drills && timelyCorrection)

theorem registeredVenueRequiresInspection (drills timelyCorrection : Bool) :
    venueInspectionDutyAppliesAndUnmet true false drills timelyCorrection = true := by rfl

example : venueInspectionDutyAppliesAndUnmet true true true false = true := by decide
example : venueInspectionDutyAppliesAndUnmet true true true true = false := by decide

/- 原文
第十二条　农村灯会、庙会、文艺演出、体育比赛等群众性活动的承办者或者组织者应当制定灭火和应急疏散预案，确定消防安全管理人员，落实消防安全措施。
农村集市的管理者应当保障疏散通道和消防通道畅通，定期对集市内的公共消防设施、器材进行维护，保持完好有效。
前款规定的群众性活动达到大型群众性活动标准的，应当按照相关规定执行。
-/

/- 第一款农村群众性活动的组织责任。承办者或者组织者须制定预案、确定管理人员并落实措施 -/
def eventOrganizerDutiesMet (plan personnel measures : Bool) : Bool :=
  plan && personnel && measures

theorem eventRequiresDesignatedPersonnel (plan measures : Bool) :
    eventOrganizerDutiesMet plan false measures = false := by
  cases plan <;> rfl

example : eventOrganizerDutiesMet true true true = true := by decide
example : eventOrganizerDutiesMet true false true = false := by decide

end LocalLaw.«福建省».«三明市».«三明市农村消防安全管理规定»
