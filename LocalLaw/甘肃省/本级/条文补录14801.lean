import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十三条（节选）　在敦煌莫高窟保护范围之外可以划定建设控制地带，其范围由省人民政府确定并公布。
明列经办方与办理记录
-/
def check_5c4892e7d977_13 : Rule :=
  ⟨"在敦煌莫高窟保护范围之外可以划定建设控制地带，其范围", "省人民政府", .listed, "确定并公布"⟩
theorem rule_5c4892e7d977_13 (e : Evidence) :
    recorded check_5c4892e7d977_13 e = true ↔ e.inScope check_5c4892e7d977_13.context = true ∧
      e.sameMatter = true ∧ required check_5c4892e7d977_13 e :=
  recorded_iff check_5c4892e7d977_13 e
example : tests check_5c4892e7d977_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
