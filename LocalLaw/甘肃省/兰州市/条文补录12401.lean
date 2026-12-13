import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六十八条（节选）　对无法采取改正措施消除对规划实施影响的违法建设，由城乡规划执法部门责令停止建设，限期自行拆除、恢复原状。
明列经办方与办理记录
-/
def check_63e4f5ba690c_68 : Rule :=
  ⟨"对无法采取改正措施消除对规划实施影响的违法建设，", "城乡规划执法部门", .listed, "责令停止建设，限期自行拆除、恢复原状"⟩
theorem rule_63e4f5ba690c_68 (e : Evidence) :
    recorded check_63e4f5ba690c_68 e = true ↔ e.inScope check_63e4f5ba690c_68.context = true ∧
      e.sameMatter = true ∧ required check_63e4f5ba690c_68 e :=
  recorded_iff check_63e4f5ba690c_68 e
example : tests check_63e4f5ba690c_68 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十六条（节选）　违反本条例规定的，由开发区管委会或者有关行政管理部门依照各自的职责予以查处。
备选经办方的同案记录
-/
def check_b0d80e4bd7f5_26 : Rule :=
  ⟨"违反本条例规定的，", "开发区管委会", .either "有关行政管理部门", "依照各自的职责予以查处"⟩
theorem rule_b0d80e4bd7f5_26 (e : Evidence) :
    recorded check_b0d80e4bd7f5_26 e = true ↔ e.inScope check_b0d80e4bd7f5_26.context = true ∧
      e.sameMatter = true ∧ required check_b0d80e4bd7f5_26 e :=
  recorded_iff check_b0d80e4bd7f5_26 e
example : tests check_b0d80e4bd7f5_26 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

end LocalLaw.Supplement
