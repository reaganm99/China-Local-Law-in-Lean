import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第九条（节选）　饮用水水源保护区的划定和调整，由市、县（区）人民政府提出划定方案，报省人民政府批准。
明列经办方与办理记录
-/
def check_87d5b40165a1_9 : Rule :=
  ⟨"饮用水水源保护区的划定和调整，", "市、县（区）人民政府", .listed, "提出划定方案，报省人民政府批准"⟩
theorem rule_87d5b40165a1_9 (e : Evidence) :
    recorded check_87d5b40165a1_9 e = true ↔ e.inScope check_87d5b40165a1_9.context = true ∧
      e.sameMatter = true ∧ required check_87d5b40165a1_9 e :=
  recorded_iff check_87d5b40165a1_9 e
example : tests check_87d5b40165a1_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
