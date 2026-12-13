import Std

/- 《巴中市红军文物保护条例》
巴中市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市红军文物保护条例»

/- 原文
第一条　为了加强对红军文物的保护、管理和合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省\<中华人民共和国文物保护法\>实施办法》等有关法律、法规，结合巴中市实际，制定本条例。
-/

/- 立法目的。保护、管理和合理利用均属于条例目的。 -/
def servesRelicPurposeRule (protect manage reasonableUse : Bool) : Bool := protect || manage || reasonableUse

theorem servesRelicPurpose : servesRelicPurposeRule false false true = true := by decide
example : servesRelicPurposeRule false false true = true := by decide
example : servesRelicPurposeRule false false false = false := by decide

/- 原文
第三条　本条例所称红军文物，是指在本市行政区域内，与川陕苏区和其他苏区革命斗争史相关，反映苏区革命斗争的重要历史活动、进程、思想、文化等，具有重要纪念意义、教育意义或者史料价值的下列文物：
（一）重要机构、重要会议旧址；
（二）重要人物故居、旧居、活动地；
（三）重要事件、战斗遗址；
（四）具有重要影响的烈士事迹发生地和墓地；
（五）与川陕苏区和其他苏区革命斗争史相关的各类纪念碑、纪念馆等纪念设施；
（六）具有历史、科学、艺术价值的石刻标语、墨书文献、手稿和其他文献资料；
（七）反映川陕苏区革命活动、工作制度、生产生活等代表性实物；
（八）其他应当保护的红军文物。
-/

/- 文物认定。市域内的苏区史相关文物，体现有关历史并属于规定类别，且具备任一规定价值。 -/
def qualifiesAsRelicRule (withinCity related reflectsHistory listed commemorative educational sourceValue : Bool) : Bool := withinCity && related && reflectsHistory && listed && (commemorative || educational || sourceValue)

theorem qualifiesAsRelic : qualifiesAsRelicRule true true true true false false true = true := by decide
example : qualifiesAsRelicRule true true true true false false true = true := by decide
example : qualifiesAsRelicRule false true true true true true true = false := by decide

/- 原文
第四条　红军文物保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循统一规划、分类保护、属地管理、专业管理与群众管理相结合的原则。
-/

/- 保护原则。专业管理和群众管理应当结合。 -/
def combinesManagementRule (professional publicParticipation : Bool) : Bool := professional && publicParticipation

theorem combinesManagement : combinesManagementRule true true = true := by decide
example : combinesManagementRule true true = true := by decide
example : combinesManagementRule true false = false := by decide

/- 原文
第十六条　红军文物保护单位的保护范围和建设控制地带自依法公布之日起一年内，由当地人民政府文物行政主管部门设置保护和控制标识。
-/

/- 标识设置。当地文物行政主管部门应在依法公布后一年内设置保护和控制标识。 -/
def satisfiesMarkingDutyRule (competent timely protection control : Bool) : Bool := competent && timely && protection && control

theorem satisfiesMarkingDuty : satisfiesMarkingDutyRule true true true true = true := by decide
example : satisfiesMarkingDutyRule true true true true = true := by decide
example : satisfiesMarkingDutyRule true false true true = false := by decide

/- 原文
第十九条　红军文物保护单位的保护范围内不得进行除文物保护工程外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在红军文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证红军文物保护单位的安全，并经核定公布该文物保护单位的人民政府批准，在批准前应当征得上一级人民政府文物行政主管部门同意；在全国重点红军文物保护单位的保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须经省人民政府批准，在批准前应当征得国务院文物行政主管部门同意。
-/

/- 普通建设工程行政审批。特殊情形的全国重点保护单位范围内普通建设工程，须确保文物安全、事前取得国务院文物行政主管部门同意并获省政府批准。 -/
def nationalRelicConstructionApprovalRule (special protectsRelic priorNationalConsent provincialApproval : Bool) : Bool := special && protectsRelic && priorNationalConsent && provincialApproval

theorem nationalRelicConstructionApproval : nationalRelicConstructionApprovalRule true true true true = true := by decide
example : nationalRelicConstructionApprovalRule true true true true = true := by decide
example : nationalRelicConstructionApprovalRule true true false true = false := by decide

/- 原文
第五十四条　本条例自2018年1月1日起施行。
-/

/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20180101 ≤ ymd)

theorem onStartDate : reachesStart 20180101 = true := by decide
example : reachesStart 20180101 = true := by decide
example : reachesStart 20171231 = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市红军文物保护条例»
