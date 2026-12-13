import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第三十六条（节选）　违反本条例规定，未取得规划许可或者未按照规划许可的内容在历史文化名镇、名村保护范围内新建、扩建建筑物、构筑物的，由综合行政执法部门依照《海南省查处违法建筑若干规定》查处。
明列经办方与办理记录
-/
def check_f3a2a7d50f39_36 : Rule :=
  ⟨"违反本条例规定，未取得规划许可或者未按照规划许可的内容在历史文化名镇、名村保护范围内新建、扩建建筑物、构筑物的，", "综合行政执法部门", .listed, "依照《海南省查处违法建筑若干规定》查处"⟩
theorem rule_f3a2a7d50f39_36 (e : Evidence) :
    recorded check_f3a2a7d50f39_36 e = true ↔ e.inScope check_f3a2a7d50f39_36.context = true ∧
      e.sameMatter = true ∧ required check_f3a2a7d50f39_36 e :=
  recorded_iff check_f3a2a7d50f39_36 e
example : tests check_f3a2a7d50f39_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
