import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第十七条（节选）　大型犬、烈性犬的具体名称、种类由南岳区人民政府另行规定。
明列经办方与办理记录
-/
def check_9713ae27cae4_17 : Rule :=
  ⟨"大型犬、烈性犬的具体名称、种类", "南岳区人民政府", .listed, "另行规定"⟩
theorem rule_9713ae27cae4_17 (e : Evidence) :
    recorded check_9713ae27cae4_17 e = true ↔ e.inScope check_9713ae27cae4_17.context = true ∧
      e.sameMatter = true ∧ required check_9713ae27cae4_17 e :=
  recorded_iff check_9713ae27cae4_17 e
example : tests check_9713ae27cae4_17 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
