import Std

/- 《邢台市禁止燃放烟花爆竹规定》
邢台市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市禁止燃放烟花爆竹规定»

/- 原文
第十一条　公民、法人和其他组织对违法燃放烟花爆竹的行为，有权向公安机关举报。公安机关应设立专门的举报电话，收到举报后应当按职责权限及时调查处理或移交相关部门。对举报属实的，应当给予奖励，具体办法由市人民政府制定。
-/

/- 举报奖励触发条件。向公安机关举报的事项属于本条所指违法行为且举报属实的，应给予奖励 -/
def rewardRequired (reportWithinScope reportConfirmed : Bool) : Bool :=
  reportWithinScope && reportConfirmed

theorem unconfirmedReportDoesNotTriggerReward (reportWithinScope : Bool) :
    rewardRequired reportWithinScope false = false := by
  cases reportWithinScope <;> decide

example : rewardRequired true true = true := by decide
example : rewardRequired true false = false := by decide
example : rewardRequired false true = false := by decide

/- 原文
第十二条　任何单位和个人违反本规定并受到行政处罚的，相关信息依法计入社会信用信息公示系统。
-/

/- 行政处罚信息归集触发条件。单位或个人违反本规定并受到行政处罚的，相关信息依法计入社会信用信息公示系统 -/
def creditEntryRequired (violatedRegulation administrativelyPenalized : Bool) : Bool :=
  violatedRegulation && administrativelyPenalized

theorem creditEntryRequiresViolation (violatedRegulation : Bool)
    (entry : creditEntryRequired violatedRegulation true = true) :
    violatedRegulation = true := by
  cases violatedRegulation with
  | false => contradiction
  | true => rfl

example : creditEntryRequired true true = true := by decide
example : creditEntryRequired true false = false := by decide
example : creditEntryRequired false true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市禁止燃放烟花爆竹规定»


/- 《邢台市禁止燃放烟花爆竹规定》
邢台市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市禁止燃放烟花爆竹规定».Extra4

/- 原文
第四条　在禁止燃放区外，以下场所禁止燃放烟花爆竹：
（一）党政机关办公区、医疗机构、幼儿园、学校、敬老院、公园、商场、影剧院、文物保护单位、大型文化体育场所、档案馆、集贸市场等公共场所；
（二）车站、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）输变电设施安全保护区内及通讯线路附近；
（五）山林、草原和林地、绿地等重点防火区；
（六）重要军事区域。
前款所列场所，市、县级人民政府应当组织设置禁止燃放烟花爆竹的警示标志，并做好安全提示和防范工作。
-/

/- 禁放区外列举的非军事场所及政府警示职责。以场所是否属于前五项和是否在禁放区外判断本条限制及警示标志义务；省略军事区域和具体防范工作。 -/
def civilVenueRules (outside listedCivilVenue : Bool) : Bool × Bool :=
  let covered := outside && listedCivilVenue
  (covered, covered)

theorem listedCivilVenueRequiresWarning : civilVenueRules true true = (true, true) := rfl

example : civilVenueRules true true = (true, true) := rfl
example : civilVenueRules true false = (false, false) := rfl

/- 原文
第五条　市、县级人民政府应当依据重污染天气的预警级别，按照规定程序，及时启动应急预案，通过媒体向社会发布重污染天气预警信息，实施全区域禁止燃放烟花爆竹等应急响应措施。
实施全区域禁止燃放烟花爆竹应急响应措施的，市、县级人民政府应当通过媒体向社会发布禁止燃放烟花爆竹的公告。
-/

/- 政府的媒体公告义务。区分重污染天气启动应急预案时的预警发布与采取全域禁放时的专项公告。 -/
def mediaNotices (emergencyPlanActive regionwideBan : Bool) : Bool × Bool :=
  (emergencyPlanActive, regionwideBan)

theorem responseWithBanRequiresBothNotices :
    mediaNotices true true = (true, true) := rfl

example : mediaNotices true true = (true, true) := rfl
example : mediaNotices true false = (true, false) := rfl

/- 原文
第十三条　有关行政管理部门及其工作人员在禁止燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 有关部门及其工作人员的直接责任人员处分。玩忽职守、滥用职权或徇私舞弊且承担直接责任时，依本条应依法给予处分。 -/
def disciplineDue (directlyResponsible neglect abuse favoritism : Bool) : Bool :=
  directlyResponsible && (neglect || abuse || favoritism)

theorem abuseTriggersDisciplineForDirectlyResponsible (neglect favoritism : Bool) :
    disciplineDue true neglect true favoritism = true := by
  cases neglect <;> rfl

example : disciplineDue true false false true = true := rfl
example : disciplineDue false true true true = false := rfl

end LocalLaw.«河北省».«邢台市».«邢台市禁止燃放烟花爆竹规定».Extra4
