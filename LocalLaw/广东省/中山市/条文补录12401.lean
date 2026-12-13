import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六十二条（节选）　市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由市人民代表大会常务委员会主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_b88b5d80b6ad_62 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "市人民代表大会常务委员会主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_b88b5d80b6ad_62 (e : Evidence) :
    recorded check_b88b5d80b6ad_62 e = true ↔ e.inScope check_b88b5d80b6ad_62.context = true ∧
      e.sameMatter = true ∧ required check_b88b5d80b6ad_62 e :=
  recorded_iff check_b88b5d80b6ad_62 e
example : tests check_b88b5d80b6ad_62 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十二条（节选）　镇人民政府、街道办事处根据本条例第九条和第十条确认责任区的责任人、责任区范围，制作责任告知书，由村（居）民委员会送达责任人。
明列经办方与办理记录
-/
def check_1efbe0267573_12 : Rule :=
  ⟨"镇人民政府、街道办事处根据本条例第九条和第十条确认责任区的责任人、责任区范围，制作责任告知书，", "村（居）民委员会", .listed, "送达责任人"⟩
theorem rule_1efbe0267573_12 (e : Evidence) :
    recorded check_1efbe0267573_12 e = true ↔ e.inScope check_1efbe0267573_12.context = true ∧
      e.sameMatter = true ∧ required check_1efbe0267573_12 e :=
  recorded_iff check_1efbe0267573_12 e
example : tests check_1efbe0267573_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
