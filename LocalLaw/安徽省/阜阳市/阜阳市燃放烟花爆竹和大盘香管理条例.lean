import Std

/- 《阜阳市燃放烟花爆竹和大盘香管理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2018-12-10，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市燃放烟花爆竹和大盘香管理条例»

/- 原文
第一条　为了加强烟花爆竹和大盘香燃放管理，保障公共安全和公民人身、财产安全，减少环境污染，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。管理事项的目的包括公共安全、人身财产安全和减少环境污染。 -/
def statedPurposeRule (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2

theorem statedPurpose (purpose : Nat) : statedPurposeRule purpose = (purpose == 0 || purpose == 1 || purpose == 2) := rfl

example : statedPurposeRule 2 = true := by decide
example : statedPurposeRule 3 = false := by decide

/- 原文
第三条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
本条例所称大盘香，是指利用各种可燃材料、粘合剂、添加剂等制作的整体直径超过五厘米、高度超过十厘米的盘状或者其他形状的香。
-/

/- 大盘香尺寸要件。整体直径和高度均须超过各自的界限，尺寸以毫米表示。 -/
def incenseDimensionsRule (diameter height : Nat) : Bool :=
  decide (50 < diameter ∧ 100 < height)

theorem incenseDimensions (diameter height : Nat) : incenseDimensionsRule diameter height = (decide (50 < diameter ∧ 100 < height)) := rfl

example : incenseDimensionsRule 51 101 = true := by decide
example : incenseDimensionsRule 50 101 = false := by decide

/- 原文
第四条　阜阳市城市总体规划中确定的中心城区及阜合现代产业园区规划范围内全年禁止燃放烟花爆竹。
阜阳市城市规划区范围内全年禁止燃烧大盘香。
市人民政府根据城乡发展需要，可以适时调整禁止燃放烟花爆竹和大盘香的区域和时间，并向社会公布。
各县（市、区）人民政府应当按照本地实际情况确定并公布禁止燃放烟花爆竹和大盘香的区域和时间。
-/

/- 禁放区域和时间的公布。市政府作出调整或县级政府作出确定后，应向社会公布。 -/
def publishBanScheduleRule (municipalAdjustment countyDetermination : Bool) : Bool :=
  municipalAdjustment || countyDetermination

theorem publishBanSchedule (municipalAdjustment countyDetermination : Bool) : publishBanScheduleRule municipalAdjustment countyDetermination = (municipalAdjustment || countyDetermination) := rfl

example : publishBanScheduleRule true false = true := by decide
example : publishBanScheduleRule false false = false := by decide

/- 原文
第五条　禁止燃放烟花爆竹区域外，下列场所全年禁止燃放烟花爆竹：
（一）国家机关；
（二）文物保护单位；
（三）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
（四）易燃易爆等危险物品生产、储存、经营单位及周边一百米范围内；
（五）输变电设施安全保护区内；
（六）医疗机构、养老机构、教育机构；
（七）图书馆、档案馆、博物馆等公共文化设施；
（八）殡仪馆、公墓等公共祭扫场所；
（九）监狱、看守所、拘留所、戒毒所；
（十）旅游景区、林场、公园、绿地、苗圃等重点防火区；
（十一）商场、集贸市场、公共活动场所等人员密集地；
（十二）市、县（市、区）人民政府规定禁止燃放烟花爆竹的其他地点。
禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理人应当设置禁止燃放烟花爆竹警示标识。
-/

/- 场所警示标识。禁止燃放场所的所有权人、使用权人或者管理人承担设置禁放警示标识的义务。 -/
def postWarningSignRule (prohibited owner userOfSite manager : Bool) : Bool :=
  prohibited && (owner || userOfSite || manager)

theorem postWarningSign (prohibited owner userOfSite manager : Bool) : postWarningSignRule prohibited owner userOfSite manager = (prohibited && (owner || userOfSite || manager)) := rfl

example : postWarningSignRule true false false true = true := by decide
example : postWarningSignRule false true false false = false := by decide

/- 原文
第六条　重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹和大盘香。
市人民政府应当通过多种形式及时发布重污染天气预警，提示市民在此期间禁止燃放烟花爆竹和大盘香。
-/

/- 重污染天气预警发布。出现重污染天气预警时，市政府应及时发布并提示禁放。 -/
def publishWarningRule (heavyPollutionWarning timelyPublication publicReminder : Bool) : Bool :=
  !heavyPollutionWarning || (timelyPublication && publicReminder)

theorem publishWarning (heavyPollutionWarning timelyPublication publicReminder : Bool) : publishWarningRule heavyPollutionWarning timelyPublication publicReminder = (!heavyPollutionWarning || (timelyPublication && publicReminder)) := rfl

example : publishWarningRule true true true = true := by decide
example : publishWarningRule true true false = false := by decide

/- 原文
第十条　各级人民政府及其有关部门，村（居）民委员会，企事业单位、社会团体应当开展烟花爆竹和大盘香燃放管理的宣传。
广播、电视、报刊、网络等媒体应当开展烟花爆竹和大盘香燃放管理及移风易俗的公益宣传。
学校和未成年人的监护人应当加强对学生、未成年人燃放烟花爆竹和大盘香的安全教育和监管。
-/

/- 媒体公益宣传。所列媒体应开展燃放管理及移风易俗的公益宣传。 -/
def mediaPublicityRule (coveredMedia managementPublicity customReformPublicity : Bool) : Bool :=
  !coveredMedia || (managementPublicity && customReformPublicity)

theorem mediaPublicity (coveredMedia managementPublicity customReformPublicity : Bool) : mediaPublicityRule coveredMedia managementPublicity customReformPublicity = (!coveredMedia || (managementPublicity && customReformPublicity)) := rfl

example : mediaPublicityRule true true true = true := by decide
example : mediaPublicityRule true true false = false := by decide

/- 原文
第十二条　举办焰火晚会以及其他大型焰火燃放活动，适用相关法律、法规的规定。
-/

/- 相关法律法规适用。焰火晚会和其他大型焰火燃放活动转由相关规定调整。 -/
def externalRulesApplyRule (fireworksShow otherLargeEvent : Bool) : Bool :=
  fireworksShow || otherLargeEvent

theorem externalRulesApply (fireworksShow otherLargeEvent : Bool) : externalRulesApplyRule fireworksShow otherLargeEvent = (fireworksShow || otherLargeEvent) := rfl

example : externalRulesApplyRule false true = true := by decide
example : externalRulesApplyRule false false = false := by decide

/- 原文
第十三条　在禁止燃放烟花爆竹和大盘香的区域，不得设置烟花爆竹和大盘香销售网点，不得销售烟花爆竹和大盘香。
-/

/- 禁放区域的销售限制。在禁放区域，所涉商品的销售网点和销售行为都受到禁止。 -/
def retailComplianceRule (prohibitedArea hasOutlet sellsProducts : Bool) : Bool :=
  !prohibitedArea || (!hasOutlet && !sellsProducts)

theorem retailCompliance (prohibitedArea hasOutlet sellsProducts : Bool) : retailComplianceRule prohibitedArea hasOutlet sellsProducts = (!prohibitedArea || (!hasOutlet && !sellsProducts)) := rfl

example : retailComplianceRule true false false = true := by decide
example : retailComplianceRule true false true = false := by decide

/- 原文
第二十条　本条例自2019年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。日期用年月日顺序编码，施行起点含当日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool :=
  decide (20190101 ≤ date)

theorem commencement : inCommencementPeriod 20190101 = true ∧
    inCommencementPeriod 20181231 = false := by decide

example : inCommencementPeriod 20190101 = true := by decide
example : inCommencementPeriod 20181231 = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市燃放烟花爆竹和大盘香管理条例»
