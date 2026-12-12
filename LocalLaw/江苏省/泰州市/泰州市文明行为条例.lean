import Std

/- 《泰州市文明行为条例》
泰州市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市文明行为条例»

/- 原文
第四十五条　国家机关、人民团体、企业事业单位、社会组织对其工作场所、营业场所或者服务区域内的不文明行为，应当予以劝阻；属于违法行为的，应当及时制止，向有关主管部门报告，并协助取证。
-/

/- 单位场所或者服务区域内的不文明行为。有关单位应劝阻区域内的不文明行为。属于违法行为的，还应及时制止、报告并协助取证。 -/
def discourage (inArea uncivil : Bool) : Bool :=
  inArea && uncivil

def stopReportAndAssist (inArea uncivil unlawful : Bool) : Bool :=
  discourage inArea uncivil && unlawful

theorem unlawful_conduct_triggers_further_duties (inArea uncivil unlawful : Bool) :
    stopReportAndAssist inArea uncivil unlawful = true ↔
      inArea = true ∧ uncivil = true ∧ unlawful = true := by
  cases inArea <;> cases uncivil <;> cases unlawful <;> decide

example : stopReportAndAssist true true true = true := by decide
example : discourage true true = true ∧ stopReportAndAssist true true false = false := by decide

/- 原文
第五十条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为规范与倡导工作相关的社会服务的，有关主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关主管部门可以从轻、减轻或者免予处罚。
-/

/- 罚款处罚与自愿参加相关社会服务。应受罚款处罚的违法行为人自愿参加相关社会服务时，主管部门可以依规安排。参加并完成相应服务后，可以从轻、减轻或者免予处罚。 -/
def mayArrangeService (subjectToFine volunteers : Bool) : Bool :=
  subjectToFine && volunteers

def mayGrantRelief (subjectToFine volunteers participated completed : Bool) : Bool :=
  mayArrangeService subjectToFine volunteers && participated && completed

theorem penalty_relief_requires_completed_service
    (subjectToFine volunteers participated : Bool) :
    mayGrantRelief subjectToFine volunteers participated false = false := by
  cases subjectToFine <;> cases volunteers <;> cases participated <;> decide

example : mayGrantRelief true true true true = true := by decide
example : mayGrantRelief true true true false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市文明行为条例»
