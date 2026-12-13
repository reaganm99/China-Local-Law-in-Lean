import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文节选
第三条（节选）　城市建成区的具体范围，由市、县人民政府依法确定并向社会公布。
指定主体实际经办的核对
-/
def check_9a146a120946_3 : Rule :=
  ⟨"城市建成区的具体范围，由", "市、县人民政府", "依法确定并向社会公布", .routine⟩
theorem rule_9a146a120946_3 (e : Evidence) :
    completed check_9a146a120946_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a146a120946_3.scope = .yes ∧
    e.identity check_9a146a120946_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a146a120946_3.office check_9a146a120946_3.task = .yes ∧
    e.recorded check_9a146a120946_3.office check_9a146a120946_3.task = .yes ∧ routeCheck check_9a146a120946_3.route e = .yes :=
  completed_iff check_9a146a120946_3 e
example : tests check_9a146a120946_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文节选
第七条（节选）　本规定由本市各级人民政府组织实施。
指定主体实际经办的核对
-/
def check_9a146a120946_7 : Rule :=
  ⟨"本规定由", "本市各级人民政府", "组织实施", .routine⟩
theorem rule_9a146a120946_7 (e : Evidence) :
    completed check_9a146a120946_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_9a146a120946_7.scope = .yes ∧
    e.identity check_9a146a120946_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9a146a120946_7.office check_9a146a120946_7.task = .yes ∧
    e.recorded check_9a146a120946_7.office check_9a146a120946_7.task = .yes ∧ routeCheck check_9a146a120946_7.route e = .yes :=
  completed_iff check_9a146a120946_7 e
example : tests check_9a146a120946_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第六条（节选）　监察委员会对公职人员依法履行预防和化解矛盾纠纷工作职责情况进行监督检查。
指定主体实际经办的核对
-/
def check_eaa655a05615_6 : Rule :=
  ⟨"监察委员会", "监察委员会", "对公职人员依法履行预防和化解矛盾纠纷工作职责情况进行监督检查", .routine⟩
theorem rule_eaa655a05615_6 (e : Evidence) :
    completed check_eaa655a05615_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_eaa655a05615_6.scope = .yes ∧
    e.identity check_eaa655a05615_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eaa655a05615_6.office check_eaa655a05615_6.task = .yes ∧
    e.recorded check_eaa655a05615_6.office check_eaa655a05615_6.task = .yes ∧ routeCheck check_eaa655a05615_6.route e = .yes :=
  completed_iff check_eaa655a05615_6 e
example : tests check_eaa655a05615_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
