import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第八条（节选）　市人大常委会根据市中级人民法院院长提名，任免市中级人民法院副院长、审判委员会委员、执行局局长和副局长、庭长、副庭长、审判员。
指定主体实际经办的核对
-/
def check_35651e14deb9_8 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "根据市中级人民法院院长提名，任免市中级人民法院副院长、审判委员会委员、执行局局长和副局长、庭长、副庭长、审判员", .routine⟩
theorem rule_35651e14deb9_8 (e : Evidence) :
    completed check_35651e14deb9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_35651e14deb9_8.scope = .yes ∧
    e.identity check_35651e14deb9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_35651e14deb9_8.office check_35651e14deb9_8.task = .yes ∧
    e.recorded check_35651e14deb9_8.office check_35651e14deb9_8.task = .yes ∧ routeCheck check_35651e14deb9_8.route e = .yes :=
  completed_iff check_35651e14deb9_8 e
example : tests check_35651e14deb9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第九条（节选）　市人大常委会根据市人民检察院检察长提名，任免市人民检察院副检察长、检察委员会委员、检察员。
指定主体实际经办的核对
-/
def check_35651e14deb9_9 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "根据市人民检察院检察长提名，任免市人民检察院副检察长、检察委员会委员、检察员", .routine⟩
theorem rule_35651e14deb9_9 (e : Evidence) :
    completed check_35651e14deb9_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_35651e14deb9_9.scope = .yes ∧
    e.identity check_35651e14deb9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_35651e14deb9_9.office check_35651e14deb9_9.task = .yes ∧
    e.recorded check_35651e14deb9_9.office check_35651e14deb9_9.task = .yes ∧ routeCheck check_35651e14deb9_9.route e = .yes :=
  completed_iff check_35651e14deb9_9 e
example : tests check_35651e14deb9_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
