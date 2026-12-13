import Std

/- 《防城港市农贸市场管理条例》
防城港市人民代表大会常务委员会 · 索引公布日 2022-08-13，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市农贸市场管理条例»

/- 原文
第二十五条　农贸市场发生疑似传染病疫情的，农贸市场开办者应当立即报告卫生健康等部门，并按照传染病防治的有关要求及时采取限制人员流动、关闭市场、封存被污染的物品以及相关设施等措施，配合相关部门做好流行病学调查等工作。
-/

/- 农贸市场开办者的即时报告义务。农贸市场发生疑似传染病疫情时，开办者应当立即报告卫生健康等部门。本模型只处理即时报告。 -/
def breachesImmediateMarketReportingDuty
    (suspectedOutbreakAtMarket reportedImmediatelyToRequiredDepartments : Bool) : Bool :=
  suspectedOutbreakAtMarket && !reportedImmediatelyToRequiredDepartments

theorem suspectedOutbreakWithoutImmediateReportBreachesDuty
    (suspectedOutbreak reported : Bool)
    (hOutbreak : suspectedOutbreak = true) (hReport : reported = false) :
    breachesImmediateMarketReportingDuty suspectedOutbreak reported = true := by
  simp [breachesImmediateMarketReportingDuty, hOutbreak, hReport]

example : breachesImmediateMarketReportingDuty true false = true := by decide
example : breachesImmediateMarketReportingDuty true true = false := by decide
example : breachesImmediateMarketReportingDuty false false = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市农贸市场管理条例»
