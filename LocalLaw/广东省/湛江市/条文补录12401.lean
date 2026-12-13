import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第七十六条（节选）　市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_8f14e4ea4198_76 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_8f14e4ea4198_76 (e : Evidence) :
    recorded check_8f14e4ea4198_76 e = true ↔ e.inScope check_8f14e4ea4198_76.context = true ∧
      e.sameMatter = true ∧ required check_8f14e4ea4198_76 e :=
  recorded_iff check_8f14e4ea4198_76 e
example : tests check_8f14e4ea4198_76 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第三十六条（节选）　散养户的具体认定标准由廉江市人民政府确定，报市农业农村主管部门和生态环境主管部门备案，并向社会公布。
明列经办方与办理记录
-/
def check_ee0619a55864_36 : Rule :=
  ⟨"散养户的具体认定标准", "廉江市人民政府", .listed, "确定，报市农业农村主管部门和生态环境主管部门备案，并向社会公布"⟩
theorem rule_ee0619a55864_36 (e : Evidence) :
    recorded check_ee0619a55864_36 e = true ↔ e.inScope check_ee0619a55864_36.context = true ∧
      e.sameMatter = true ∧ required check_ee0619a55864_36 e :=
  recorded_iff check_ee0619a55864_36 e
example : tests check_ee0619a55864_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
