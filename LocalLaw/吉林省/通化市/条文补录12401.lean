import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第四十条（节选）　违反本条例第二十一条、第二十二条、第二十三条规定的，由市场监督管理部门依法进行查处。
明列经办方与办理记录
-/
def check_85df2b7f3237_40 : Rule :=
  ⟨"违反本条例第二十一条、第二十二条、第二十三条规定的，", "市场监督管理部门", .listed, "依法进行查处"⟩
theorem rule_85df2b7f3237_40 (e : Evidence) :
    recorded check_85df2b7f3237_40 e = true ↔ e.inScope check_85df2b7f3237_40.context = true ∧
      e.sameMatter = true ∧ required check_85df2b7f3237_40 e :=
  recorded_iff check_85df2b7f3237_40 e
example : tests check_85df2b7f3237_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第四十七条（节选）　违反本条例第十九条第一款第三项规定，由市、县、区人民政府民政部门责令限期迁出。
明列经办方与办理记录
-/
def check_b376b9c9558a_47 : Rule :=
  ⟨"违反本条例第十九条第一款第三项规定，", "市、县、区人民政府民政部门", .listed, "责令限期迁出"⟩
theorem rule_b376b9c9558a_47 (e : Evidence) :
    recorded check_b376b9c9558a_47 e = true ↔ e.inScope check_b376b9c9558a_47.context = true ∧
      e.sameMatter = true ∧ required check_b376b9c9558a_47 e :=
  recorded_iff check_b376b9c9558a_47 e
example : tests check_b376b9c9558a_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第五十四条（节选）　违反本条例第二十条第一款第六项规定，迁入的居民，由县、区人民政府责令限期迁出。
明列经办方与办理记录
-/
def check_b376b9c9558a_54 : Rule :=
  ⟨"违反本条例第二十条第一款第六项规定，迁入的居民，", "县、区人民政府", .listed, "责令限期迁出"⟩
theorem rule_b376b9c9558a_54 (e : Evidence) :
    recorded check_b376b9c9558a_54 e = true ↔ e.inScope check_b376b9c9558a_54.context = true ∧
      e.sameMatter = true ∧ required check_b376b9c9558a_54 e :=
  recorded_iff check_b376b9c9558a_54 e
example : tests check_b376b9c9558a_54 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
