import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第二条（节选）　本市北部山区生态环境保护范围（以下简称北部山区范围），是指东以渭南市和山西省临汾市及运城市界为界、西以渭南市和铜川市界为界、北以渭南市和延安市界为界，南以与北部山区密切关联的渭北“旱腰带”所属村镇行政边界为界的区域，涉及富平县、蒲城县、白水县、澄城县、合阳县、韩城市等县（市），具体保护范围由市人民政府划定并公布。
明列经办方与办理记录
-/
def check_0373655375c3_2 : Rule :=
  ⟨"本市北部山区生态环境保护范围（以下简称北部山区范围），是指东以渭南市和山西省临汾市及运城市界为界、西以渭南市和铜川市界为界、北以渭南市和延安市界为界，南以与北部山区密切关联的渭北“旱腰带”所属村镇行政边界为界的区域，涉及富平县、蒲城县、白水县、澄城县、合阳县、韩城市等县（市），具体保护范围", "市人民政府", .listed, "划定并公布"⟩
theorem rule_0373655375c3_2 (e : Evidence) :
    recorded check_0373655375c3_2 e = true ↔ e.inScope check_0373655375c3_2.context = true ∧
      e.sameMatter = true ∧ required check_0373655375c3_2 e :=
  recorded_iff check_0373655375c3_2 e
example : tests check_0373655375c3_2 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
