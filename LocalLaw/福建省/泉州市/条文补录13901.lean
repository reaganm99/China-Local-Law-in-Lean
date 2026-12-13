import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第五条（节选）　市、遗产点所在县（市、区）文物主管部门负责本行政区域内泉州世界遗产保护利用的监督管理和指导工作。
指定主体实际经办的核对
-/
def check_706626cb4662_5 : Rule :=
  ⟨"市、遗产点所在县（市、区）文物主管部门", "市、遗产点所在县（市、区）文物主管部门", "负责本行政区域内泉州世界遗产保护利用的监督管理和指导工作", .routine⟩
theorem rule_706626cb4662_5 (e : Evidence) :
    completed check_706626cb4662_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_706626cb4662_5.scope = .yes ∧
    e.identity check_706626cb4662_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_706626cb4662_5.office check_706626cb4662_5.task = .yes ∧
    e.recorded check_706626cb4662_5.office check_706626cb4662_5.task = .yes ∧ routeCheck check_706626cb4662_5.route e = .yes :=
  completed_iff check_706626cb4662_5 e
example : tests check_706626cb4662_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三条（节选）　市容和环境卫生管理工作坚持政府领导、部门协作、分级负责、属地管理、公众参与、社会监督的原则。
指定主体实际经办的核对
-/
def check_b6387b71898a_3 : Rule :=
  ⟨"市容和环境卫生管理工作坚持政府", "市容和环境卫生管理工作坚持政府", "领导、部门协作、分级负责、属地管理、公众参与、社会监督的原则", .routine⟩
theorem rule_b6387b71898a_3 (e : Evidence) :
    completed check_b6387b71898a_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6387b71898a_3.scope = .yes ∧
    e.identity check_b6387b71898a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6387b71898a_3.office check_b6387b71898a_3.task = .yes ∧
    e.recorded check_b6387b71898a_3.office check_b6387b71898a_3.task = .yes ∧ routeCheck check_b6387b71898a_3.route e = .yes :=
  completed_iff check_b6387b71898a_3 e
example : tests check_b6387b71898a_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《泉州市晋江洛阳江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18553dde3696c
原文节选
第五条（节选）　市人民政府生态环境主管部门对晋江、洛阳江流域水生态环境保护实施统一监督管理。
指定主体实际经办的核对
-/
def check_4a1070bdf27d_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对晋江、洛阳江流域水生态环境保护实施统一监督管理", .routine⟩
theorem rule_4a1070bdf27d_5 (e : Evidence) :
    completed check_4a1070bdf27d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a1070bdf27d_5.scope = .yes ∧
    e.identity check_4a1070bdf27d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a1070bdf27d_5.office check_4a1070bdf27d_5.task = .yes ∧
    e.recorded check_4a1070bdf27d_5.office check_4a1070bdf27d_5.task = .yes ∧ routeCheck check_4a1070bdf27d_5.route e = .yes :=
  completed_iff check_4a1070bdf27d_5 e
example : tests check_4a1070bdf27d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
