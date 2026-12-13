import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第二十二条（节选）　本条例经湖南省人民代表大会常务委员会批准，由长沙市人民代表大会常务委员会公布实施。
指定主体实际经办的核对
-/
def check_9723e4b8a9b8_22 : Rule :=
  ⟨"本条例经湖南省人民代表大会常务委员会批准，由", "长沙市人民代表大会常务委员会", "公布实施", .routine⟩
theorem rule_9723e4b8a9b8_22 (e : Evidence) :
    completed check_9723e4b8a9b8_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_9723e4b8a9b8_22.scope = .yes ∧
    e.identity check_9723e4b8a9b8_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9723e4b8a9b8_22.office check_9723e4b8a9b8_22.task = .yes ∧
    e.recorded check_9723e4b8a9b8_22.office check_9723e4b8a9b8_22.task = .yes ∧ routeCheck check_9723e4b8a9b8_22.route e = .yes :=
  completed_iff check_9723e4b8a9b8_22 e
example : tests check_9723e4b8a9b8_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第六十条（节选）　本条例经省人民代表大会常务委员会批准，由长沙市人民代表大会常务委员会公布，自公布之日起施行。
指定主体实际经办的核对
-/
def check_d3f3ca786257_60 : Rule :=
  ⟨"本条例经省人民代表大会常务委员会批准，由", "长沙市人民代表大会常务委员会", "公布，自公布之日起施行", .routine⟩
theorem rule_d3f3ca786257_60 (e : Evidence) :
    completed check_d3f3ca786257_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_d3f3ca786257_60.scope = .yes ∧
    e.identity check_d3f3ca786257_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d3f3ca786257_60.office check_d3f3ca786257_60.task = .yes ∧
    e.recorded check_d3f3ca786257_60.office check_d3f3ca786257_60.task = .yes ∧ routeCheck check_d3f3ca786257_60.route e = .yes :=
  completed_iff check_d3f3ca786257_60 e
example : tests check_d3f3ca786257_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第五十四条（节选）　本办法经湖南省人民代表大会常务委员会批准，由长沙市人民代表大会常务委员会公布实施。
指定主体实际经办的核对
-/
def check_010ccf4d1ae8_54 : Rule :=
  ⟨"本办法经湖南省人民代表大会常务委员会批准，由", "长沙市人民代表大会常务委员会", "公布实施", .routine⟩
theorem rule_010ccf4d1ae8_54 (e : Evidence) :
    completed check_010ccf4d1ae8_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_010ccf4d1ae8_54.scope = .yes ∧
    e.identity check_010ccf4d1ae8_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_010ccf4d1ae8_54.office check_010ccf4d1ae8_54.task = .yes ∧
    e.recorded check_010ccf4d1ae8_54.office check_010ccf4d1ae8_54.task = .yes ∧ routeCheck check_010ccf4d1ae8_54.route e = .yes :=
  completed_iff check_010ccf4d1ae8_54 e
example : tests check_010ccf4d1ae8_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
