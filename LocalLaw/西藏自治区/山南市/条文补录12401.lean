import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十九条（节选）　市人民代表大会常务委员会工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_c9885e79679d_59 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_c9885e79679d_59 (e : Evidence) :
    recorded check_c9885e79679d_59 e = true ↔ e.inScope check_c9885e79679d_59.context = true ∧
      e.sameMatter = true ∧ required check_c9885e79679d_59 e :=
  recorded_iff check_c9885e79679d_59 e
example : tests check_c9885e79679d_59 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十四条（节选）　在市、县（区）红色文化资源保护名录范围内，根据红色文化资源的历史背景、历史价值、教育意义、纪念意义等确定保护名录等级，分别由市、县（区）人民政府公布。
明列经办方与办理记录
-/
def check_5b6f965d9a34_14 : Rule :=
  ⟨"在市、县（区）红色文化资源保护名录范围内，根据红色文化资源的历史背景、历史价值、教育意义、纪念意义等确定保护名录等级，分别", "市、县（区）人民政府", .listed, "公布"⟩
theorem rule_5b6f965d9a34_14 (e : Evidence) :
    recorded check_5b6f965d9a34_14 e = true ↔ e.inScope check_5b6f965d9a34_14.context = true ∧
      e.sameMatter = true ∧ required check_5b6f965d9a34_14 e :=
  recorded_iff check_5b6f965d9a34_14 e
example : tests check_5b6f965d9a34_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
