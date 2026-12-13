import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二条（节选）　城市建成区和实行城市化管理区域的具体范围由市、县（县级市）人民政府划定并公布。
明列经办方与办理记录
-/
def check_cf4c0f4f1741_2 : Rule :=
  ⟨"城市建成区和实行城市化管理区域的具体范围", "市、县（县级市）人民政府", .listed, "划定并公布"⟩
theorem rule_cf4c0f4f1741_2 (e : Evidence) :
    recorded check_cf4c0f4f1741_2 e = true ↔ e.inScope check_cf4c0f4f1741_2.context = true ∧
      e.sameMatter = true ∧ required check_cf4c0f4f1741_2 e :=
  recorded_iff check_cf4c0f4f1741_2 e
example : tests check_cf4c0f4f1741_2 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十八条（节选）　市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_91a94061c1d1_68 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，应当研究拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_91a94061c1d1_68 (e : Evidence) :
    recorded check_91a94061c1d1_68 e = true ↔ e.inScope check_91a94061c1d1_68.context = true ∧
      e.sameMatter = true ∧ required check_91a94061c1d1_68 e :=
  recorded_iff check_91a94061c1d1_68 e
example : tests check_91a94061c1d1_68 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
