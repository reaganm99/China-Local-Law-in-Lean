import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第二十条（节选）　违反本条例第六条、第七条规定的，由市场监督管理部门依照《中华人民共和国产品质量法》《中华人民共和国消费者权益保护法》等法律法规规定处理。
明列经办方与办理记录
-/
def check_b6fb4ffae0f5_20 : Rule :=
  ⟨"违反本条例第六条、第七条规定的，", "市场监督管理部门", .listed, "依照《中华人民共和国产品质量法》《中华人民共和国消费者权益保护法》等法律法规规定处理"⟩
theorem rule_b6fb4ffae0f5_20 (e : Evidence) :
    recorded check_b6fb4ffae0f5_20 e = true ↔ e.inScope check_b6fb4ffae0f5_20.context = true ∧
      e.sameMatter = true ∧ required check_b6fb4ffae0f5_20 e :=
  recorded_iff check_b6fb4ffae0f5_20 e
example : tests check_b6fb4ffae0f5_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
