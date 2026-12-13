import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十九条（节选）　市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当会同市人民代表大会常务委员会其他工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_90a8829823c6_69 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当会同市人民代表大会常务委员会其他工作机构研究拟订法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_90a8829823c6_69 (e : Evidence) :
    recorded check_90a8829823c6_69 e = true ↔ e.inScope check_90a8829823c6_69.context = true ∧
      e.sameMatter = true ∧ required check_90a8829823c6_69 e :=
  recorded_iff check_90a8829823c6_69 e
example : tests check_90a8829823c6_69 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第三十七条（节选）　农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住宅的，由乡镇人民政府、街道办事处按照规定责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋。
明列经办方与办理记录
-/
def check_410b59294965_37 : Rule :=
  ⟨"农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住宅的，", "乡镇人民政府、街道办事处", .listed, "按照规定责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋"⟩
theorem rule_410b59294965_37 (e : Evidence) :
    recorded check_410b59294965_37 e = true ↔ e.inScope check_410b59294965_37.context = true ∧
      e.sameMatter = true ∧ required check_410b59294965_37 e :=
  recorded_iff check_410b59294965_37 e
example : tests check_410b59294965_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
