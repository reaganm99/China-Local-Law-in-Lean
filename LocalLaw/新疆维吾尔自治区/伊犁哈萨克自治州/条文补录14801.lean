import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十三条（节选）　自治州野生土著鱼类保护名录由自治州渔业行政主管部门确定，报自治州人民政府批准。
明列经办方与办理记录
-/
def check_44a28eeead2a_23 : Rule :=
  ⟨"自治州野生土著鱼类保护名录", "自治州渔业行政主管部门", .listed, "确定，报自治州人民政府批准"⟩
theorem rule_44a28eeead2a_23 (e : Evidence) :
    recorded check_44a28eeead2a_23 e = true ↔ e.inScope check_44a28eeead2a_23.context = true ∧
      e.sameMatter = true ∧ required check_44a28eeead2a_23 e :=
  recorded_iff check_44a28eeead2a_23 e
example : tests check_44a28eeead2a_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
