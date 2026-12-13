import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第六十七条（节选）　市人民代表大会常务委员会法制工作委员会应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_03071e0ac407_67 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_03071e0ac407_67 (e : Evidence) :
    recorded check_03071e0ac407_67 e = true ↔ e.inScope check_03071e0ac407_67.context = true ∧
      e.sameMatter = true ∧ required check_03071e0ac407_67 e :=
  recorded_iff check_03071e0ac407_67 e
example : tests check_03071e0ac407_67 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四十七条（节选）　违反本条例规定，相关市场主体在从事文化旅游活动中损害消费者合法权益、扰乱社会秩序、妨害公共安全的，由有关主管部门依照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_2b4f352f131a_47 : Rule :=
  ⟨"违反本条例规定，相关市场主体在从事文化旅游活动中损害消费者合法权益、扰乱社会秩序、妨害公共安全的，", "有关主管部门", .listed, "依照有关法律、法规的规定处理"⟩
theorem rule_2b4f352f131a_47 (e : Evidence) :
    recorded check_2b4f352f131a_47 e = true ↔ e.inScope check_2b4f352f131a_47.context = true ∧
      e.sameMatter = true ∧ required check_2b4f352f131a_47 e :=
  recorded_iff check_2b4f352f131a_47 e
example : tests check_2b4f352f131a_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
