import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第六十四条（节选）　常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_ef6133525b40_64 : Rule :=
  ⟨"常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_ef6133525b40_64 (e : Evidence) :
    recorded check_ef6133525b40_64 e = true ↔ e.inScope check_ef6133525b40_64.context = true ∧
      e.sameMatter = true ∧ required check_ef6133525b40_64 e :=
  recorded_iff check_ef6133525b40_64 e
example : tests check_ef6133525b40_64 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第四十四条（节选）　散养户的具体认定标准由区（县级市）人民政府确定，报市农业农村主管部门和生态环境主管部门备案，并向社会公布。
明列经办方与办理记录
-/
def check_4f70fd66c3ac_44 : Rule :=
  ⟨"散养户的具体认定标准", "区（县级市）人民政府", .listed, "确定，报市农业农村主管部门和生态环境主管部门备案，并向社会公布"⟩
theorem rule_4f70fd66c3ac_44 (e : Evidence) :
    recorded check_4f70fd66c3ac_44 e = true ↔ e.inScope check_4f70fd66c3ac_44.context = true ∧
      e.sameMatter = true ∧ required check_4f70fd66c3ac_44 e :=
  recorded_iff check_4f70fd66c3ac_44 e
example : tests check_4f70fd66c3ac_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
