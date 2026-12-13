import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十条（节选）　市人民政府根据国家制定的环境治理重点海域综合治理行动方案，制定本市管辖海域的实施方案，开展综合治理。
指定主体实际经办的核对
-/
def check_461eca087b79_20 : Rule :=
  ⟨"市人民政府", "市人民政府", "根据国家制定的环境治理重点海域综合治理行动方案，制定本市管辖海域的实施方案，开展综合治理", .routine⟩
theorem rule_461eca087b79_20 (e : Evidence) :
    completed check_461eca087b79_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_461eca087b79_20.scope = .yes ∧
    e.identity check_461eca087b79_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_461eca087b79_20.office check_461eca087b79_20.task = .yes ∧
    e.recorded check_461eca087b79_20.office check_461eca087b79_20.task = .yes ∧ routeCheck check_461eca087b79_20.route e = .yes :=
  completed_iff check_461eca087b79_20 e
example : tests check_461eca087b79_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第四条（节选）　爱国卫生工作坚持政府领导、部门负责、属地管理、科学治理、全民参与、社会监督的原则。
指定主体实际经办的核对
-/
def check_42d0ff8b8187_4 : Rule :=
  ⟨"爱国卫生工作坚持政府", "爱国卫生工作坚持政府", "领导、部门负责、属地管理、科学治理、全民参与、社会监督的原则", .routine⟩
theorem rule_42d0ff8b8187_4 (e : Evidence) :
    completed check_42d0ff8b8187_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_42d0ff8b8187_4.scope = .yes ∧
    e.identity check_42d0ff8b8187_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_42d0ff8b8187_4.office check_42d0ff8b8187_4.task = .yes ∧
    e.recorded check_42d0ff8b8187_4.office check_42d0ff8b8187_4.task = .yes ∧ routeCheck check_42d0ff8b8187_4.route e = .yes :=
  completed_iff check_42d0ff8b8187_4 e
example : tests check_42d0ff8b8187_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第七条（节选）　市人民政府统一领导西沙群岛的爱国卫生工作。
指定主体实际经办的核对
-/
def check_42d0ff8b8187_7 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导西沙群岛的爱国卫生工作", .routine⟩
theorem rule_42d0ff8b8187_7 (e : Evidence) :
    completed check_42d0ff8b8187_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_42d0ff8b8187_7.scope = .yes ∧
    e.identity check_42d0ff8b8187_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_42d0ff8b8187_7.office check_42d0ff8b8187_7.task = .yes ∧
    e.recorded check_42d0ff8b8187_7.office check_42d0ff8b8187_7.task = .yes ∧ routeCheck check_42d0ff8b8187_7.route e = .yes :=
  completed_iff check_42d0ff8b8187_7 e
example : tests check_42d0ff8b8187_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《三沙市西沙群岛爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d263fc73980
原文节选
第十二条（节选）　市人民政府卫生行政主管部门对生活饮用水卫生进行监督管理。
指定主体实际经办的核对
-/
def check_42d0ff8b8187_12 : Rule :=
  ⟨"市人民政府卫生行政主管部门", "市人民政府卫生行政主管部门", "对生活饮用水卫生进行监督管理", .routine⟩
theorem rule_42d0ff8b8187_12 (e : Evidence) :
    completed check_42d0ff8b8187_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_42d0ff8b8187_12.scope = .yes ∧
    e.identity check_42d0ff8b8187_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_42d0ff8b8187_12.office check_42d0ff8b8187_12.task = .yes ∧
    e.recorded check_42d0ff8b8187_12.office check_42d0ff8b8187_12.task = .yes ∧ routeCheck check_42d0ff8b8187_12.route e = .yes :=
  completed_iff check_42d0ff8b8187_12 e
example : tests check_42d0ff8b8187_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
