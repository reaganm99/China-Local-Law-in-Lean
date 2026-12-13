import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市的地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会发布公告予以公布。
明列经办方与办理记录
-/
def check_d830d133f043_56 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以根据改革发展的需要，决定就行政管理等领域的特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用市的地方性法规设定的部分规定，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，", "市人民代表大会常务委员会", .listed, "发布公告予以公布"⟩
theorem rule_d830d133f043_56 (e : Evidence) :
    recorded check_d830d133f043_56 e = true ↔ e.inScope check_d830d133f043_56.context = true ∧
      e.sameMatter = true ∧ required check_d830d133f043_56 e :=
  recorded_iff check_d830d133f043_56 e
example : tests check_d830d133f043_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
