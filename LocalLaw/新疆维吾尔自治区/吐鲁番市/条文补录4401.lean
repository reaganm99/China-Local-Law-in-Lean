import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十四条（节选）　常务委员会法制工作委员会可以会同有关工作委员会，对市人民代表大会及其常务委员会制定的地方性法规有关具体问题的询问予以研究答复，并报常务委员会备案。
会同办理许可核对
-/
def check_6a70113aa015_54 : Rule := ⟨"", "常务委员会法制工作委员会", .option, .joint, "有关工作委员会", "对市人民代表大会及其常务委员会制定的地方性法规有关具体问题的询问予以研究答复，并报常务委员会备案"⟩
theorem rule_6a70113aa015_54 (e : Evidence) :
    review check_6a70113aa015_54 e = outcome .option (e check_6a70113aa015_54).performed ∧
      outcome .option (e check_6a70113aa015_54).performed ≠ .pending ↔
    corresponds check_6a70113aa015_54 e ∧ outcome .option (e check_6a70113aa015_54).performed ≠ .pending :=
  review_iff check_6a70113aa015_54 e
example : tests check_6a70113aa015_54 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
