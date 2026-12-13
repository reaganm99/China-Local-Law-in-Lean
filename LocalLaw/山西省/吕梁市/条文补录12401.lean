import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第三十三条（节选）　违反本条例规定，擅自开山采石、排放工业废渣及其他废弃物、启用已封闭的矿井等违法行为，由国土资源、环境保护等相关行政主管部门依法处理。
明列经办方与办理记录
-/
def check_df5ebb7a5476_33 : Rule :=
  ⟨"违反本条例规定，擅自开山采石、排放工业废渣及其他废弃物、启用已封闭的矿井等违法行为，", "国土资源、环境保护等相关行政主管部门", .listed, "依法处理"⟩
theorem rule_df5ebb7a5476_33 (e : Evidence) :
    recorded check_df5ebb7a5476_33 e = true ↔ e.inScope check_df5ebb7a5476_33.context = true ∧
      e.sameMatter = true ∧ required check_df5ebb7a5476_33 e :=
  recorded_iff check_df5ebb7a5476_33 e
example : tests check_df5ebb7a5476_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
