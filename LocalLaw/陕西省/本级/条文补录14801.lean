import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十六条（节选）　〔代表产生〕区域、行业职工代表大会的代表，按一定比例名额分配到区域、行业内的企业，由企业职工直接选举产生。
明列经办方与办理记录
-/
def check_e69b71c6de7d_26 : Rule :=
  ⟨"〔代表产生〕区域、行业职工代表大会的代表，按一定比例名额分配到区域、行业内的企业，", "企业职工", .listed, "直接选举产生"⟩
theorem rule_e69b71c6de7d_26 (e : Evidence) :
    recorded check_e69b71c6de7d_26 e = true ↔ e.inScope check_e69b71c6de7d_26.context = true ∧
      e.sameMatter = true ∧ required check_e69b71c6de7d_26 e :=
  recorded_iff check_e69b71c6de7d_26 e
example : tests check_e69b71c6de7d_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第七条（节选）　缺席代表名单由大会秘书处印发各代表团。
明列经办方与办理记录
-/
def check_b2b4f1052571_7 : Rule :=
  ⟨"缺席代表名单", "大会秘书处", .listed, "印发各代表团"⟩
theorem rule_b2b4f1052571_7 (e : Evidence) :
    recorded check_b2b4f1052571_7 e = true ↔ e.inScope check_b2b4f1052571_7.context = true ∧
      e.sameMatter = true ∧ required check_b2b4f1052571_7 e :=
  recorded_iff check_b2b4f1052571_7 e
example : tests check_b2b4f1052571_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
