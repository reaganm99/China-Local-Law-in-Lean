import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第六十条（节选）　违反本条例，在城市、镇规划区内，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，由县级以上人民政府城市管理综合执法部门责令停止建设。
明列经办方与办理记录
-/
def check_f83da281729f_60 : Rule :=
  ⟨"违反本条例，在城市、镇规划区内，建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，", "县级以上人民政府城市管理综合执法部门", .listed, "责令停止建设"⟩
theorem rule_f83da281729f_60 (e : Evidence) :
    recorded check_f83da281729f_60 e = true ↔ e.inScope check_f83da281729f_60.context = true ∧
      e.sameMatter = true ∧ required check_f83da281729f_60 e :=
  recorded_iff check_f83da281729f_60 e
example : tests check_f83da281729f_60 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
