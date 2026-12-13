import Std

/- 《济宁市文明行为促进条例》
济宁市人民代表大会常务委员会 · 索引公布日 2019-07-29，施行日 2019-09-20
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市文明行为促进条例»

/- 原文
第四条　市，县（市、区），济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区精神文明建设委员会统筹推进本辖区内的文明行为促进工作。
市，县（市、区），济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区精神文明建设工作机构负责文明行为促进工作的指导、协调、督促和检查。
-/

/- 辖区职责。辖区精神文明建设委员会统筹推进，工作机构承担指导、协调、督促和检查。 -/
def localWorkAllocation (committeeCoordinates officeSupportsAndChecks : Bool) : Bool :=
  committeeCoordinates && officeSupportsAndChecks

theorem localWorkAllocation_condition (a b : Bool) : localWorkAllocation a b = true ↔ a = true ∧ b = true := by cases a <;> cases b <;> decide

example : localWorkAllocation true true = true := by decide
example : localWorkAllocation true false = false := by decide

/- 原文
第十条　公民应当自觉践行公共秩序文明行为规范，遵守下列规定：
（一）遵守公共礼仪，在公共场所着装整洁得体，言谈举止文明，不喧哗，不说粗话脏话，文明观看文艺演出、体育比赛；
（二）遇突发事件，服从现场指挥，配合应急处置，不聚集、围观；
（三）购买商品、等候服务时依次排队，乘坐电梯时遵守安全规定，有序上下；
（四）乘坐公共交通工具时先下后上，主动为老、幼、病、残、孕和怀抱婴儿的乘客让座；
（五）露天表演、商业促销、广场舞、健步走、甩鞭、抖空竹、投掷飞镖等活动应当控制音量，不干扰他人正常生活，不危及他人人身和财产安全；
（六）不占用、堵塞、封闭疏散通道、安全出口、消防通道、无障碍设施；
（七）不侵占、挪用、污损按照规定配备的母婴室及其设施、设备；
（八）其他公共秩序管理规定和文明行为规范。
-/

/- 购买商品和等候服务。购买商品或等候服务时应依次排队。 -/
def queueRequired (buying awaitingService : Bool) : Bool :=
  buying || awaitingService

theorem queueRequired_condition (waiting : Bool) : queueRequired true waiting = true := rfl

example : queueRequired false true = true := by decide
example : queueRequired false false = false := by decide

/- 原文
第十七条　公民应当文明就医，尊重医学规律和医务人员，不得侮辱、诽谤、威胁、殴打医务人员，不聚众闹事，维护正常医疗秩序，通过合法途径和程序处理医疗纠纷。
-/

/- 医疗纠纷处理的程序要求。公民处理医疗纠纷应通过合法途径和程序。 -/
def disputeProcedureCompliant (lawfulChannel lawfulProcedure : Bool) : Bool :=
  lawfulChannel && lawfulProcedure

theorem disputeProcedureCompliant_condition : disputeProcedureCompliant true false = false := rfl

example : disputeProcedureCompliant true true = true := by decide
example : disputeProcedureCompliant true false = false := by decide

/- 原文
第四十九条　市、县（市、区）人民政府和济宁高新技术产业开发区、太白湖新区、济宁经济技术开发区管委会有关部门，乡镇人民政府、街道办事处，从热心公益的人员中聘请市民文明巡访员，协助做好文明行为宣传教育、公共秩序维护和不文明行为劝阻、制止、纠正等工作。
-/

/- 文明巡访员选聘。所列部门、乡镇政府和街道办从热心公益人员中聘请市民文明巡访员。 -/
def visitorAppointmentConditions (listedAppointingAuthority publicServiceInterest : Bool) : Bool :=
  listedAppointingAuthority && publicServiceInterest

theorem visitorAppointmentConditions_condition : visitorAppointmentConditions true false = false := rfl

example : visitorAppointmentConditions true true = true := by decide
example : visitorAppointmentConditions true false = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市文明行为促进条例»
