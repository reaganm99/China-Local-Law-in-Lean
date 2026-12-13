import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第十一条（节选）　立法规划和立法计划，按照立法项目的内容，分别由常务委员会主任会议、市人民政府组织实施。
明列经办方与办理记录
-/
def check_a8ecf7dec67f_11 : Rule :=
  ⟨"立法规划和立法计划，按照立法项目的内容，分别", "常务委员会主任会议、市人民政府", .listed, "组织实施"⟩
theorem rule_a8ecf7dec67f_11 (e : Evidence) :
    recorded check_a8ecf7dec67f_11 e = true ↔ e.inScope check_a8ecf7dec67f_11.context = true ∧
      e.sameMatter = true ∧ required check_a8ecf7dec67f_11 e :=
  recorded_iff check_a8ecf7dec67f_11 e
example : tests check_a8ecf7dec67f_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第二十三条（节选）　学校在职教师、其他工作人员违反本条例第十七条规定的，由教育行政部门依法予以查处。
明列经办方与办理记录
-/
def check_de3ca5baed3b_23 : Rule :=
  ⟨"学校在职教师、其他工作人员违反本条例第十七条规定的，", "教育行政部门", .listed, "依法予以查处"⟩
theorem rule_de3ca5baed3b_23 (e : Evidence) :
    recorded check_de3ca5baed3b_23 e = true ↔ e.inScope check_de3ca5baed3b_23.context = true ∧
      e.sameMatter = true ∧ required check_de3ca5baed3b_23 e :=
  recorded_iff check_de3ca5baed3b_23 e
example : tests check_de3ca5baed3b_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
