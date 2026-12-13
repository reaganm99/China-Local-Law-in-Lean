import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第三十二条（节选）　禁止通行的道路由市、县（市、区）人民政府划定。
明列经办方与办理记录
-/
def check_c558358b5288_32 : Rule :=
  ⟨"禁止通行的道路", "市、县（市、区）人民政府", .listed, "划定"⟩
theorem rule_c558358b5288_32 (e : Evidence) :
    recorded check_c558358b5288_32 e = true ↔ e.inScope check_c558358b5288_32.context = true ∧
      e.sameMatter = true ∧ required check_c558358b5288_32 e :=
  recorded_iff check_c558358b5288_32 e
example : tests check_c558358b5288_32 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十八条（节选）　违反本条例第十四条第二项、第四项规定的，由城市管理（综合行政执法）部门依法查处。
明列经办方与办理记录
-/
def check_c558358b5288_68 : Rule :=
  ⟨"违反本条例第十四条第二项、第四项规定的，", "城市管理（综合行政执法）部门", .listed, "依法查处"⟩
theorem rule_c558358b5288_68 (e : Evidence) :
    recorded check_c558358b5288_68 e = true ↔ e.inScope check_c558358b5288_68.context = true ∧
      e.sameMatter = true ∧ required check_c558358b5288_68 e :=
  recorded_iff check_c558358b5288_68 e
example : tests check_c558358b5288_68 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
