import Std

/- 《南宁市农贸市场管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市农贸市场管理条例»

/- 原文
第十九条　市场开办者应当按照传染病防治、爱国卫生运动要求，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施。
-/

/- 人员和制度义务。市场开办者须指定负责人并完善落实病媒生物防控制度与措施。 -/
def marketHealthDuty19 (marketOrganizer designatedStaff preventionSystem measuresImplemented : Bool) : Bool := marketOrganizer && designatedStaff && preventionSystem && measuresImplemented
theorem marketHealthDuty19Positive : marketHealthDuty19 true true true true = true := rfl
example : marketHealthDuty19 true true true true = true := rfl
example : marketHealthDuty19 true false true true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市农贸市场管理条例»
