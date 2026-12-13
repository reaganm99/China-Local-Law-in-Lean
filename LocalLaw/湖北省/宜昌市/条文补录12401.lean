import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第三十条（节选）　建设项目的建设、设计、施工、监理以及施工图审查、运行维护等单位违反本条例规定的行为，由住房和城乡建设部门依法记入建筑市场信用监管系统。
明列经办方与办理记录
-/
def check_1c53010df2f2_30 : Rule :=
  ⟨"建设项目的建设、设计、施工、监理以及施工图审查、运行维护等单位违反本条例规定的行为，", "住房和城乡建设部门", .listed, "依法记入建筑市场信用监管系统"⟩
theorem rule_1c53010df2f2_30 (e : Evidence) :
    recorded check_1c53010df2f2_30 e = true ↔ e.inScope check_1c53010df2f2_30.context = true ∧
      e.sameMatter = true ∧ required check_1c53010df2f2_30 e :=
  recorded_iff check_1c53010df2f2_30 e
example : tests check_1c53010df2f2_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
