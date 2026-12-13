import Std

/- 《毕节市院前医疗急救条例》
毕节市人民代表大会常务委员会 · 索引公布日 2023-08-21，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市院前医疗急救条例»

/- 原文
第一条　为了加强和规范院前医疗急救活动，提高院前医疗急救的能力和水平，保障公民的生命安全和身体健康，根据有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。编码规范急救活动、提升急救能力水平、保障生命安全和身体健康的并列目的。 -/
def emergencyObjectives (regulation capability life health : Bool) : Bool := regulation && capability && life && health
theorem emergencyObjectivesRule : emergencyObjectives true true true true = true := by decide
example : emergencyObjectives true true true true = true := by decide
example : emergencyObjectives true true true false = false := by decide

/- 原文
第三条　院前医疗急救应当坚持生命至上的原则，坚持就近、就急、就专科和尊重患者及家属意愿的原则，建立政府主导、统筹规划、统一管理、社会协同的机制。
-/

/- 急救治理机制。政府主导、统筹规划、统一管理和社会协同并列。 -/
def emergencyGovernance (government planning unified social : Bool) : Bool := government && planning && unified && social
theorem emergencyGovernanceRule : emergencyGovernance true true true true = true := by decide
example : emergencyGovernance true true true true = true := by decide
example : emergencyGovernance true false true true = false := by decide

/- 原文
第十二条　院前医疗急救以急救中心为主体，与急救网络医疗机构组成院前医疗急救网络共同实施。
急救中心接到急救呼叫电话，应当在接听完呼叫信息后1分钟内，按照急救原则向急救网络医疗机构发出调度指令。
急救中心应当配备经过专业培训的调度员，在院前医疗急救人员到达前，适时对患者或者现场其他人员给予必要的远程急救指导。
-/

/- 调度时限。从接听完呼叫信息起到发出调度指令不得超过一分钟。 -/
def dispatchDeadline (elapsedSeconds : Nat) : Bool := decide (elapsedSeconds ≤ 60)
theorem dispatchDeadlineRule : dispatchDeadline 60 = true := by decide
example : dispatchDeadline 60 = true := by decide
example : dispatchDeadline 61 = false := by decide

/- 原文
第十五条　患者或者其家属要求送往其指定医疗机构的，院前医疗急救人员应当告知可能存在的风险。患者或者其家属仍然坚持的，院前医疗急救人员可以将患者送往其指定的医疗机构，并向急救中心报告，急救中心应当记录并保存相关信息。但是，有下列情形之一的，仍应当执行调度指令：
（一）患者伤病情危急或者有生命危险；
（二）患者或者其家属指定的医疗机构不具备相应的救治条件或者能力；
（三）患者或者其家属指定的医疗机构与急救现场路程距离较远，可能影响急救效果；
（四）因应对突发事件由政府统一指定医疗机构；
（五）依法需要对患者实施隔离治疗；
（六）法律、法规规定的其他情形。
-/

/- 记录职责。在可按指定机构送达并向急救中心报告的分支，急救中心须记录并保存相关信息。 -/
def dispatchRecords (recorded preserved : Bool) : Bool := recorded && preserved
theorem dispatchRecordsRule : dispatchRecords true true = true := by decide
example : dispatchRecords true true = true := by decide
example : dispatchRecords true false = false := by decide

/- 原文
第十七条　急救网络医疗机构应当按照院内急诊分级救治规定，根据患者伤病情紧急和严重程度决定救治先后次序，并按照先救治、后收费的原则对患者进行规范化救治，不得拒绝、推诿或者拖延。
-/

/- 费用次序。急救网络医疗机构遵守先救治、后收费原则。 -/
def chargeOrder (treatmentOrder chargeOrder : Nat) : Bool := decide (treatmentOrder < chargeOrder)
theorem chargeOrderRule : chargeOrder 1 2 = true := by decide
example : chargeOrder 1 2 = true := by decide
example : chargeOrder 2 1 = false := by decide

/- 原文
第十八条　急救中心、急救网络医疗机构对身份不明或者身份明确但无力支付院前医疗急救费用的急重危伤病患者实施救治后，可以按照有关规定申请从市疾病应急救助基金中支付相应费用。
-/

/- 基金申请。所列主体完成救治后，针对身份不明或身份明确但无力支付的急重危伤病患者，可依规定申请支付。 -/
def fundApplication (eligibleApplicant treated severe identityKnown cannotPay : Bool) : Bool := eligibleApplicant && treated && severe && (!identityKnown || cannotPay)
theorem fundApplicationRule : fundApplication true true true false false = true := by decide
example : fundApplication true true true false false = true := by decide
example : fundApplication true true true true false = false := by decide

/- 原文
第二十条　县级以上人民政府应当将由财政资金投入的下列事项所需经费列入本级财政预算：
（一）急救中心及其指挥调度系统的建设和运行；
（二）公立急救网络医疗机构的建设和运营；
（三）院前急救车辆及车载设备、器械的配置、维护和更新；
（四）常规急救药品和创伤急救、传染病防控、中毒等急救物资的储备；
（五）院前医疗急救知识与技能的宣传教育、培训、考核和评估；
（六）重大社会活动院前医疗急救保障和突发事件紧急医学救援；
（七）其他院前医疗急救事项。
县级以上人民政府可以根据院前医疗急救体系建设需要向社会购买院前医疗急救服务。
-/

/- 本级财政预算。县级以上政府应将所列财政资金投入事项纳入本级财政预算。 -/
def budgetRequired (eligibleGovernment listedItem publiclyFunded : Bool) : Bool := eligibleGovernment && listedItem && publiclyFunded
theorem budgetRequiredRule : budgetRequired true true true = true := by decide
example : budgetRequired true true true = true := by decide
example : budgetRequired true true false = false := by decide

/- 原文
第二十二条　急救车辆执行院前医疗急救任务时，享有下列权利：
（一）依法使用警报器、标志灯具；
（二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
（三）在禁停区域、路段临时停放；
（四）优先使用应急车道、消防通道；优先通过收费公路、桥梁；
（五）免交停车费；
（六）法律、法规规定的其他权利。
急救车辆执行院前医疗急救任务时，其他车辆和行人应当让行，不得阻碍其通行；有条件让行而不让行的，急救中心、急救网络医疗机构可以将阻碍急救车辆通行的视频记录等资料交由公安机关依法处理；因让行或者参与救护患者导致违反交通规则的，公安机关核实后不作违法行为处理。
-/

/- 应急车辆停车费。执行院前医疗急救任务的急救车辆享有免交停车费的权利。 -/
def parkingFeeExemption (emergencyVehicle onTask : Bool) : Bool := emergencyVehicle && onTask
theorem parkingFeeExemptionRule : parkingFeeExemption true true = true := by decide
example : parkingFeeExemption true true = true := by decide
example : parkingFeeExemption true false = false := by decide

/- 原文
第二十六条　有关单位及其工作人员在院前医疗急救工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 行政处分。存在所列失职行为且尚不构成犯罪时，对直接责任人员依法处分。 -/
def emergencyDiscipline (misconduct criminal direct : Bool) : Bool := misconduct && !criminal && direct
theorem emergencyDisciplineRule : emergencyDiscipline true false true = true := by decide
example : emergencyDiscipline true false true = true := by decide
example : emergencyDiscipline true true true = false := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市院前医疗急救条例»
