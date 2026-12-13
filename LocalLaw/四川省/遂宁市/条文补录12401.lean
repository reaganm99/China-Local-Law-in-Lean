import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第十一条（节选）　已有的生活垃圾收集设施不符合标准和规范的，由县（市、区）人民政府、市直园区管委会组织逐步进行改造。
明列经办方与办理记录
-/
def check_b6a3b6533ec8_11 : Rule :=
  ⟨"已有的生活垃圾收集设施不符合标准和规范的，", "县（市、区）人民政府、市直园区管委会", .listed, "组织逐步进行改造"⟩
theorem rule_b6a3b6533ec8_11 (e : Evidence) :
    recorded check_b6a3b6533ec8_11 e = true ↔ e.inScope check_b6a3b6533ec8_11.context = true ∧
      e.sameMatter = true ∧ required check_b6a3b6533ec8_11 e :=
  recorded_iff check_b6a3b6533ec8_11 e
example : tests check_b6a3b6533ec8_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
