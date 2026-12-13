import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第八条（节选）　县（市）、贾汪区行政区域内的重点管理区和一般管理区由县（市）、贾汪区人民政府划定。
明列经办方与办理记录
-/
def check_eec5fca10179_8 : Rule :=
  ⟨"县（市）、贾汪区行政区域内的重点管理区和一般管理区", "县（市）、贾汪区人民政府", .listed, "划定"⟩
theorem rule_eec5fca10179_8 (e : Evidence) :
    recorded check_eec5fca10179_8 e = true ↔ e.inScope check_eec5fca10179_8.context = true ∧
      e.sameMatter = true ∧ required check_eec5fca10179_8 e :=
  recorded_iff check_eec5fca10179_8 e
example : tests check_eec5fca10179_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第四十条（节选）　矛盾纠纷预防化解官网信息版块、综合信息平台和“一站式”实体平台，由承担社会治理行政辅助工作职能的机构负责管理。
明列经办方与办理记录
-/
def check_a94ebaa7eec6_40 : Rule :=
  ⟨"矛盾纠纷预防化解官网信息版块、综合信息平台和“一站式”实体平台，", "承担社会治理行政辅助工作职能的机构", .listed, "负责管理"⟩
theorem rule_a94ebaa7eec6_40 (e : Evidence) :
    recorded check_a94ebaa7eec6_40 e = true ↔ e.inScope check_a94ebaa7eec6_40.context = true ∧
      e.sameMatter = true ∧ required check_a94ebaa7eec6_40 e :=
  recorded_iff check_a94ebaa7eec6_40 e
example : tests check_a94ebaa7eec6_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
