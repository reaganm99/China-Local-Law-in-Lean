import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第二十一条（节选）　违反本条例第十六条第三款规定，冒用岷县当归品牌的，由县级以上市场监管部门依法查处。
明列经办方与办理记录
-/
def check_4ea9200a929a_21 : Rule :=
  ⟨"违反本条例第十六条第三款规定，冒用岷县当归品牌的，", "县级以上市场监管部门", .listed, "依法查处"⟩
theorem rule_4ea9200a929a_21 (e : Evidence) :
    recorded check_4ea9200a929a_21 e = true ↔ e.inScope check_4ea9200a929a_21.context = true ∧
      e.sameMatter = true ∧ required check_4ea9200a929a_21 e :=
  recorded_iff check_4ea9200a929a_21 e
example : tests check_4ea9200a929a_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
