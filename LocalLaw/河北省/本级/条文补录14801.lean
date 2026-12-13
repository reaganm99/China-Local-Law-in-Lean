import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第十九条（节选）　记者证由省新闻出版行政管理部门颁发。
明列经办方与办理记录
-/
def check_8a75f6250797_19 : Rule :=
  ⟨"记者证", "省新闻出版行政管理部门", .listed, "颁发"⟩
theorem rule_8a75f6250797_19 (e : Evidence) :
    recorded check_8a75f6250797_19 e = true ↔ e.inScope check_8a75f6250797_19.context = true ∧
      e.sameMatter = true ∧ required check_8a75f6250797_19 e :=
  recorded_iff check_8a75f6250797_19 e
example : tests check_8a75f6250797_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
