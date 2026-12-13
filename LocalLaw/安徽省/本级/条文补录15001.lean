import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十八条（节选）　农业用地污染整治区的划定及治理办法，由县级以上人民政府环境保护行政主管部门会同农业行政主管部门拟定，报同级人民政府批准。
牵头方与会同方的同案记录
-/
def check_41386f0ad75b_28 : Rule :=
  ⟨"农业用地污染整治区的划定及治理办法，", "县级以上人民政府环境保护行政主管部门", .joined "农业行政主管部门", "拟定，报同级人民政府批准"⟩
theorem rule_41386f0ad75b_28 (e : Evidence) :
    recorded check_41386f0ad75b_28 e = true ↔ e.inScope check_41386f0ad75b_28.context = true ∧
      e.sameMatter = true ∧ required check_41386f0ad75b_28 e :=
  recorded_iff check_41386f0ad75b_28 e
example : tests check_41386f0ad75b_28 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
