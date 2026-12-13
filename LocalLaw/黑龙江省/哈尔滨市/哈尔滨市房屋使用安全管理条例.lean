import Std

/- 《哈尔滨市房屋使用安全管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2021-06-28，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市房屋使用安全管理条例»

/- 原文
第七条　任何组织和个人发现有危害房屋使用安全的行为，有权进行投诉、举报。
区县（市）住房和城乡建设主管部门应当向社会公布投诉、举报电话，及时调查处理投诉、举报案件，将处理情况反馈投诉、举报人，并为其保密。
房屋使用安全责任
-/

/- 投诉、举报受理。区县（市）住建主管部门处理投诉、举报案件时，应及时调查处理、反馈处理情况并保护投诉举报人信息。 -/
def complaintHandlingComplete (prompt handlingFeedback confidentiality : Bool) : Bool :=
  prompt && handlingFeedback && confidentiality

theorem noConfidentialityFailsComplaintHandling (prompt handlingFeedback : Bool) :
    complaintHandlingComplete prompt handlingFeedback false = false := by
  cases prompt <;> cases handlingFeedback <;> rfl

example : complaintHandlingComplete true true true = true := rfl
example : complaintHandlingComplete true true false = false := rfl

/- 原文
第十一条　房屋出租、出借时，房屋使用人应当按照约定和有关规定合理、审慎使用房屋，不得擅自改变房屋结构和使用性质，发现房屋存在安全隐患的，立即告知房屋使用安全责任人。
-/

/- 房屋出租、出借。出租或出借房屋的使用人发现安全隐患的，应立即告知房屋使用安全责任人。 -/
def immediateNoticeRequired (rented lent hazardDiscovered : Bool) : Bool :=
  (rented || lent) && hazardDiscovered

theorem rentalAndDiscoveredHazardRequireNotice (lent : Bool) :
    immediateNoticeRequired true lent true = true := rfl

example : immediateNoticeRequired false true true = true := rfl
example : immediateNoticeRequired true false false = false := rfl

/- 原文
第十八条　区县（市）住房和城乡建设主管部门接到报告后，应当及时到现场调查，对违法变动房屋建筑主体或者承重结构的，应当责令立即停止施工，并依法处理。
房屋使用安全责任人和施工人员以及有关组织和个人，不得拒绝、阻挠住房和城乡建设主管部门依法对房屋装饰装修行为实施监督检查。
房屋安全鉴定与危险房屋治理
-/

/- 装修违法变动的现场处理。区县（市）住建主管部门接到报告后应及时到现场调查，确认违法变动建筑主体或承重结构时，应责令立即停止施工并依法处理。 -/
def stopOrderRequired (reportReceived illegalMainStructure illegalLoadBearing : Bool) : Bool :=
  reportReceived && (illegalMainStructure || illegalLoadBearing)

theorem illegalLoadBearingAlterationRequiresStop (illegalMainStructure : Bool) :
    stopOrderRequired true illegalMainStructure true = true := by
  cases illegalMainStructure <;> rfl

example : stopOrderRequired true true false = true := rfl
example : stopOrderRequired true false false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市房屋使用安全管理条例»
