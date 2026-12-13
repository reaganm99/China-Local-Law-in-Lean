import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十一条（节选）　城乡规划主管部门受理临时建设规划许可申请时，应当明确告知申请人批准临时建设的条件、临时建设的使用期限以及使用期限届满前自行拆除的法律义务等，由申请人作出书面承诺。
明列经办方与办理记录
-/
def check_4c38efe96492_31 : Rule :=
  ⟨"城乡规划主管部门受理临时建设规划许可申请时，应当明确告知申请人批准临时建设的条件、临时建设的使用期限以及使用期限届满前自行拆除的法律义务等，", "申请人", .listed, "作出书面承诺"⟩
theorem rule_4c38efe96492_31 (e : Evidence) :
    recorded check_4c38efe96492_31 e = true ↔ e.inScope check_4c38efe96492_31.context = true ∧
      e.sameMatter = true ∧ required check_4c38efe96492_31 e :=
  recorded_iff check_4c38efe96492_31 e
example : tests check_4c38efe96492_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
