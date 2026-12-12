import Std

/- 《江苏省预防化解矛盾纠纷条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
-/

namespace LocalLaw.«江苏省».«本级».«江苏省预防化解矛盾纠纷条例»

/- 原文
第十一条　对跨行政区域、部门、行业或者涉及人数众多、社会影响较大的矛盾纠纷应当建立会商机制，加强协调配合和工作联动，共同进行化解；必要时，可以由共同的上级机关或者有关组织协调推动化解。
-/

/- 会商机制的建立条件。跨行政区域、部门或行业，或者涉及人数众多、社会影响较大的纠纷，应建立会商机制。 -/
def requiresConsultation (crossRegion crossDepartment crossIndustry manyPeople majorImpact : Bool) : Bool :=
  crossRegion || crossDepartment || crossIndustry || manyPeople || majorImpact

theorem many_participants_trigger_consultation (crossRegion crossDepartment crossIndustry majorImpact : Bool) :
    requiresConsultation crossRegion crossDepartment crossIndustry true majorImpact = true := by
  cases crossRegion <;> cases crossDepartment <;> cases crossIndustry <;> rfl

example : requiresConsultation false false true false false = true := by decide
example : requiresConsultation false false false false false = false := by decide

/- 原文
第三十三条　公证机构根据当事人申请，依法办理公证事项和公证事务，及时明确权利义务，预防化解矛盾纠纷。
公证机构可以根据当事人申请或者人民法院委托，依法对有关事项进行核实，对矛盾纠纷进行调解。
公证机构出具的具有强制执行力的公证债权文书，一方当事人逾期不履行或者履行不适当的，对方当事人可以依法向有管辖权的人民法院申请执行。
-/

/- 第三款公证债权文书的执行申请。公证机构出具的公证债权文书具有强制执行力，且一方逾期不履行或履行不适当时，对方可以依法向有管辖权的法院申请执行。 -/
def canApplyForExecution (notarialDebtInstrument enforceable overdueNonperformance improperPerformance courtHasJurisdiction : Bool) : Bool :=
  notarialDebtInstrument && enforceable && (overdueNonperformance || improperPerformance) && courtHasJurisdiction

theorem non_enforceable_instrument_bars_application_under_article (instrument overdue improper jurisdiction : Bool) :
    canApplyForExecution instrument false overdue improper jurisdiction = false := by
  cases instrument <;> rfl

example : canApplyForExecution true true false true true = true := by decide
example : canApplyForExecution true true true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省预防化解矛盾纠纷条例»
