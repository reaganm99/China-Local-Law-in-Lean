import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第六十条（节选）　市人民代表大会常务委员会法制工作机构应当对法规的解释要求进行审查，认为有必要作出解释的，应当拟定法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_4bf95396d49a_60 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对法规的解释要求进行审查，认为有必要作出解释的，应当拟定法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_4bf95396d49a_60 (e : Evidence) :
    recorded check_4bf95396d49a_60 e = true ↔ e.inScope check_4bf95396d49a_60.context = true ∧
      e.sameMatter = true ∧ required check_4bf95396d49a_60 e :=
  recorded_iff check_4bf95396d49a_60 e
example : tests check_4bf95396d49a_60 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十三条（节选）　按本条例规定应当公告的事项，应当在登记机构指定的报纸上公告，公告费用由有关权利人承担。
明列经办方与办理记录
-/
def check_449cd5692bdf_43 : Rule :=
  ⟨"按本条例规定应当公告的事项，应当在登记机构指定的报纸上公告，公告费用", "有关权利人", .listed, "承担"⟩
theorem rule_449cd5692bdf_43 (e : Evidence) :
    recorded check_449cd5692bdf_43 e = true ↔ e.inScope check_449cd5692bdf_43.context = true ∧
      e.sameMatter = true ∧ required check_449cd5692bdf_43 e :=
  recorded_iff check_449cd5692bdf_43 e
example : tests check_449cd5692bdf_43 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
