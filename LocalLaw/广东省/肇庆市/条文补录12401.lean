import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第六十六条（节选）　常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_b2c79f8cedf7_66 : Rule :=
  ⟨"常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_b2c79f8cedf7_66 (e : Evidence) :
    recorded check_b2c79f8cedf7_66 e = true ↔ e.inScope check_b2c79f8cedf7_66.context = true ∧
      e.sameMatter = true ∧ required check_b2c79f8cedf7_66 e :=
  recorded_iff check_b2c79f8cedf7_66 e
example : tests check_b2c79f8cedf7_66 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第四十条（节选）　违反本条例规定实施不文明行为，法律、法规已规定法律责任的，由有关行政主管部门依法进行查处。
明列经办方与办理记录
-/
def check_72aa8655c830_40 : Rule :=
  ⟨"违反本条例规定实施不文明行为，法律、法规已规定法律责任的，", "有关行政主管部门", .listed, "依法进行查处"⟩
theorem rule_72aa8655c830_40 (e : Evidence) :
    recorded check_72aa8655c830_40 e = true ↔ e.inScope check_72aa8655c830_40.context = true ∧
      e.sameMatter = true ∧ required check_72aa8655c830_40 e :=
  recorded_iff check_72aa8655c830_40 e
example : tests check_72aa8655c830_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
