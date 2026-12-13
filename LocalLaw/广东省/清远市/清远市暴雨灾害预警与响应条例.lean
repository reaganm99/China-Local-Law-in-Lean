import Std

/- 《清远市暴雨灾害预警与响应条例》
清远市人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
-/

namespace LocalLaw.«广东省».«清远市».«清远市暴雨灾害预警与响应条例»

/- 原文
第一条　为了规范暴雨灾害预警与响应工作，避免、减轻暴雨灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《中华人民共和国防洪法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。规定规范预警响应、避免或减轻灾害损失及保障生命财产安全的立法目的。 -/
def rainOrdinancePurposes (regulateWarningAndResponse avoidOrReduceLoss protectLifeAndProperty : Bool) : Bool :=
  regulateWarningAndResponse && avoidOrReduceLoss && protectLifeAndProperty

theorem rainOrdinancePurposesRule (protectLifeAndProperty : Bool) :
    rainOrdinancePurposes true true protectLifeAndProperty = protectLifeAndProperty := rfl

example : rainOrdinancePurposes true true true = true := by decide
example : rainOrdinancePurposes true true false = false := by decide

/- 原文
第三条　暴雨灾害预警与响应工作遵循政府主导、部门联动、社会参与、预防为主、科学防御的原则，实行统一指挥、分级负责、属地管理、区域协作、流域协同的工作机制。
-/

/- 响应工作机制。预警响应实行统一指挥、分级负责、属地管理、区域协作、流域协同。 -/
def rainResponseMechanism (unifiedCommand tieredResponsibility territorialManagement regionalCooperation riverBasinCoordination : Bool) : Bool :=
  unifiedCommand && tieredResponsibility && territorialManagement && regionalCooperation && riverBasinCoordination

theorem rainResponseMechanismRule (riverBasinCoordination : Bool) :
    rainResponseMechanism true true true true riverBasinCoordination = riverBasinCoordination := rfl

example : rainResponseMechanism true true true true true = true := by decide
example : rainResponseMechanism true true true true false = false := by decide

/- 原文
第二十条　暴雨灾害预警发布后，市、县（市、区）人民政府应当根据应急预案、预警信息、会商意见和实际情况，依法采取下列一项或者多项措施：
（一）通过广播、电视、报刊、互联网、政务新媒体、应急广播系统、手机短信、电子显示屏等多种渠道，持续滚动发布或者更新预警信息、风险提示、防御指南和紧急通知，确保公众及时知悉；
（二）组织力量对山洪灾害危险区、地质灾害隐患点、中小河流、水库、山塘、堤防、水闸、泵站、城市低洼易涝点、地下空间、下穿立交桥、在建工地、危旧房屋、临时构筑物、户外广告牌、旅游景区、农业设施、交通干线、电力设施、通信设施、供水供气设施等重点部位和关键设施，进行巡查、监测和隐患排查；对发现的隐患及时采取警示、加固、排险等临时处置措施；
（三）检查、补充和维护防汛抢险物资、装备、器材，确保其处于良好状态；组织消防救援队伍、专业应急救援队伍、民兵应急力量、社会应急力量等进入备勤状态，做好出动准备；根据风险研判，在重点区域、高风险部位科学预置应急救援力量、抢险物资和大型排涝设备；
（四）对水厂、电厂、气站、通信枢纽、交通枢纽、医院、学校、养老机构、应急指挥中心、重要物资仓库、危险化学品企业等重要民生保障场所和关键基础设施，采取必要的防水、防涝、加固、备用电源启用等防护措施，落实应急保障预案；
（五）通知并指导位于危险区域的人员做好紧急避险转移准备，告知转移路线、安置点和注意事项；开放或者准备开放应急避难场所，检查场所安全和应急物资、生活必需品储备情况；组织人员核实特殊群体信息，做好针对性转移安置救助准备，及时组织落实临灾转移避险工作；
（六）加强对易积水、易塌方、易漫水路桥等重点路段的巡查和动态监控；在积水、塌方等危险路段设置警示标志，必要时采取引导绕行、限速、限行等临时交通疏导措施，甚至采取管制或者封闭措施；保障应急抢险救援、医疗救护、指挥调度等特种车辆通行畅通；
（七）动员企业事业单位、社会组织、志愿者队伍等社会力量，协助开展预警信息传播、风险提示、隐患排查、弱势群体帮扶、秩序维护等工作；持续发布面向公众的安全防护指引，指导公众做好居家防范、出行安全、自救互救等；
（八）采取停课、停工、停产、停运、停业的一项或者多项措施；通知或者要求户外大型活动、集会、露天集体活动、高空作业、水上活动等组织者或者责任人采取暂停、延期或者加强防护等措施；
（九）做好灾情信息收集、汇总、分析工作，及时、准确向上级人民政府、防汛防旱防风指挥机构和有关部门报告雨情、水情、险情、灾情、工作动态以及采取的应急措施等情况；
（十）法律、法规规定的其他措施。
-/

/- 预警发布后的应对措施数量。市、县级政府在预警发布后依法采取一项或多项措施。 -/
def sufficientResponseMeasureCount (warningIssued : Bool) (measures : Nat) : Bool :=
  !warningIssued || decide (1 ≤ measures)

theorem zeroMeasuresInsufficient : sufficientResponseMeasureCount true 0 = false := rfl

example : sufficientResponseMeasureCount true 2 = true := by decide
example : sufficientResponseMeasureCount true 0 = false := by decide

/- 原文
第二十五条　暴雨灾害发生地的单位，应当迅速组织本单位应急救援队伍和工作人员，立即疏散、撤离、安置受暴雨威胁人员，做好本单位应急救援工作；按照所在地人民政府的决定、命令，配合开展应急救援和处置工作。
-/

/- 第二分句配合工作。灾害发生地单位应按所在地人民政府决定或命令配合应急救援和处置。 -/
def unitCooperationDuty (inDisasterArea localGovernmentDecisionOrOrder : Bool) : Bool :=
  inDisasterArea && localGovernmentDecisionOrOrder

theorem unitCooperationDutyRule (localGovernmentDecisionOrOrder : Bool) :
    unitCooperationDuty true localGovernmentDecisionOrOrder = localGovernmentDecisionOrOrder := rfl

example : unitCooperationDuty true true = true := by decide
example : unitCooperationDuty true false = false := by decide

/- 原文
第二十七条　暴雨灾害得到有效处置后，经评估短期内灾害影响不再扩大或者已减轻，各级防汛防旱防风指挥机构应当按照程序结束应急响应，并向社会发布。
-/

/- 终止应急响应并向社会发布。灾害得到有效处置，且经评估短期内影响不再扩大或已减轻时，按程序终止响应并向社会发布。 -/
def endAndPublishRequired (effectivelyHandled notExpanding reduced : Bool) : Bool :=
  effectivelyHandled && (notExpanding || reduced)

theorem responseContinuesWithoutAssessment (effectivelyHandled : Bool) :
    endAndPublishRequired effectivelyHandled false false = false := by
  cases effectivelyHandled <;> rfl

example : endAndPublishRequired true false true = true := by decide
example : endAndPublishRequired false true true = false := by decide

end LocalLaw.«广东省».«清远市».«清远市暴雨灾害预警与响应条例»
