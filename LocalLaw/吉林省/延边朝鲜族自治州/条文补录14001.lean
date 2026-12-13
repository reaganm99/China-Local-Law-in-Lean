import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二十条（节选）　城市道路应当保持路面平坦、完好，出现坑凹、碎裂、隆起、溢水、塌方等情况由城市管理部门及时修复。
明列经办方与办理记录
-/
def check_ee8032f9c823_20 : Rule :=
  ⟨"城市道路应当保持路面平坦、完好，出现坑凹、碎裂、隆起、溢水、塌方等情况", "城市管理部门", .listed, "及时修复"⟩
theorem rule_ee8032f9c823_20 (e : Evidence) :
    recorded check_ee8032f9c823_20 e = true ↔ e.inScope check_ee8032f9c823_20.context = true ∧
      e.sameMatter = true ∧ required check_ee8032f9c823_20 e :=
  recorded_iff check_ee8032f9c823_20 e
example : tests check_ee8032f9c823_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
