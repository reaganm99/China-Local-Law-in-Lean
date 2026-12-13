import Std

/- 《六盘水市城市地下综合管廊管理条例》
六盘水市人民代表大会常务委员会 · 索引公布日 2019-10-25，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
-/

namespace LocalLaw.«贵州省».«六盘水市».«六盘水市城市地下综合管廊管理条例»

/- 原文
第三条　本条例所称城市地下综合管廊（以下简称管廊），是指在城市地下用于集中敷设市政管线的公共隧道。
本条例所称市政管线（以下简称管线），是指城市范围内为满足单位和个人生活、生产需要的给水、排水、再生水、燃气、热力、供冷、电力、通信、照明、广播电视、交通信号等市政公用设施管线。
-/

/- 管廊定义。城市地下用于集中敷设市政管线的公共隧道属于管廊。 -/
def municipalTunnel (urban underground publicTunnel centralizedMunicipalLines : Bool) : Bool :=
  urban && underground && publicTunnel && centralizedMunicipalLines

theorem municipal_tunnel_qualifies : municipalTunnel true true true true = true := by decide

example : municipalTunnel true true true true = true := by decide
example : municipalTunnel true true false true = false := by decide

/- 原文
第十条　管廊专项规划应当符合城市总体规划，并按照因地制宜、远近兼顾、全面规划、统一实施的原则，与地下管线、地下空间开发利用、道路交通、海绵城市、城市排水防涝、人民防空等专项规划相衔接。
-/

/- 专项规划编制。管廊专项规划须符合总体规划并与相关专项规划衔接。 -/
def planningRequirements (generalPlan principles relatedPlans : Bool) : Bool :=
  generalPlan && principles && relatedPlans

theorem coordination_alone_insufficient (principles : Bool) :
    planningRequirements false principles true = false := by
  cases principles <;> decide

example : planningRequirements true true true = true := by decide
example : planningRequirements true true false = false := by decide

/- 原文
第十六条　按照管廊专项规划的要求，对于已建设管廊的城市道路，相关行政主管部门不得批准任何单位挖掘道路敷设管线，但下列情形除外：
（一）根据国家标准或者规范无法纳入管廊的管线；
（二）管廊与外部用户的连接管线；
（三）管廊已经满载；
（四）城市人民政府批准的其他情形。
其中第（四）项在批准前应当由建设行政主管部门组织论证。
-/

/- 已建设管廊道路的挖掘审批。原则上不得批准挖掘道路敷设管线，法定情形除外。第四项在批准前须组织论证。 -/
def excavationProhibited (corridorBuilt excludedByStandards connection full cityApproval priorReview : Bool) : Bool :=
  corridorBuilt && !(excludedByStandards || connection || full || (cityApproval && priorReview))

theorem other_case_needs_prior_review :
    excavationProhibited true false false false true false = true := by decide

example : excavationProhibited true false false false false false = true := by decide
example : excavationProhibited true false true false false false = false := by decide

end LocalLaw.«贵州省».«六盘水市».«六盘水市城市地下综合管廊管理条例»
