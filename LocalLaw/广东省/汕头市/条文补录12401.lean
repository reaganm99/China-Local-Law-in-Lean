import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十五条（节选）　对在旅游景区（点）内实施破坏景观、污染环境、妨碍游览的开发建设项目，由旅游主管部门或者管理旅游工作的部门提请本级人民政府或者其授权的部门依法责令恢复原状、限期治理或者搬迁。
备选经办方的同案记录
-/
def check_80080adb45c9_25 : Rule :=
  ⟨"对在旅游景区（点）内实施破坏景观、污染环境、妨碍游览的开发建设项目，", "旅游主管部门", .either "管理旅游工作的部门", "提请本级人民政府或者其授权的部门依法责令恢复原状、限期治理或者搬迁"⟩
theorem rule_80080adb45c9_25 (e : Evidence) :
    recorded check_80080adb45c9_25 e = true ↔ e.inScope check_80080adb45c9_25.context = true ∧
      e.sameMatter = true ∧ required check_80080adb45c9_25 e :=
  recorded_iff check_80080adb45c9_25 e
example : tests check_80080adb45c9_25 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
