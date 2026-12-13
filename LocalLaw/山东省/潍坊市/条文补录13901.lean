import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第五十一条（节选）　市人民代表大会常务委员会对地方性法规作出的解释同地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_644c50a64345_51 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对地方性法规作出的解释同地方性法规具有同等效力", .routine⟩
theorem rule_644c50a64345_51 (e : Evidence) :
    completed check_644c50a64345_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_644c50a64345_51.scope = .yes ∧
    e.identity check_644c50a64345_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_644c50a64345_51.office check_644c50a64345_51.task = .yes ∧
    e.recorded check_644c50a64345_51.office check_644c50a64345_51.task = .yes ∧ routeCheck check_644c50a64345_51.route e = .yes :=
  completed_iff check_644c50a64345_51 e
example : tests check_644c50a64345_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第十一条（节选）　具体办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_ae4d5ca44e71_11 : Rule :=
  ⟨"具体办法由", "市人民政府", "制定", .routine⟩
theorem rule_ae4d5ca44e71_11 (e : Evidence) :
    completed check_ae4d5ca44e71_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_ae4d5ca44e71_11.scope = .yes ∧
    e.identity check_ae4d5ca44e71_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ae4d5ca44e71_11.office check_ae4d5ca44e71_11.task = .yes ∧
    e.recorded check_ae4d5ca44e71_11.office check_ae4d5ca44e71_11.task = .yes ∧ routeCheck check_ae4d5ca44e71_11.route e = .yes :=
  completed_iff check_ae4d5ca44e71_11 e
example : tests check_ae4d5ca44e71_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第十二条（节选）　采购、储备的具体办法由市人民政府按照有关法律法规制定。
指定主体实际经办的核对
-/
def check_0f345feee653_12 : Rule :=
  ⟨"采购、储备的具体办法由", "市人民政府", "按照有关法律法规制定", .routine⟩
theorem rule_0f345feee653_12 (e : Evidence) :
    completed check_0f345feee653_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_0f345feee653_12.scope = .yes ∧
    e.identity check_0f345feee653_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0f345feee653_12.office check_0f345feee653_12.task = .yes ∧
    e.recorded check_0f345feee653_12.office check_0f345feee653_12.task = .yes ∧ routeCheck check_0f345feee653_12.route e = .yes :=
  completed_iff check_0f345feee653_12 e
example : tests check_0f345feee653_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十条（节选）　保护名录由市、县（市、区）人民政府分级分类公布。
指定主体实际经办的核对
-/
def check_0aed0c475d80_10 : Rule :=
  ⟨"保护名录由", "市、县（市、区）人民政府", "分级分类公布", .routine⟩
theorem rule_0aed0c475d80_10 (e : Evidence) :
    completed check_0aed0c475d80_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_0aed0c475d80_10.scope = .yes ∧
    e.identity check_0aed0c475d80_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0aed0c475d80_10.office check_0aed0c475d80_10.task = .yes ∧
    e.recorded check_0aed0c475d80_10.office check_0aed0c475d80_10.task = .yes ∧ routeCheck check_0aed0c475d80_10.route e = .yes :=
  completed_iff check_0aed0c475d80_10 e
example : tests check_0aed0c475d80_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
