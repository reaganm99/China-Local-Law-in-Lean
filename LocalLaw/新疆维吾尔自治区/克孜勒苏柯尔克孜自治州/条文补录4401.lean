import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第六十五条（节选）　常务委员会法制工作机构可以会同有关工作机构，对自治州人民代表大会及其常务委员会制定的法规案有关具体问题的询问予以研究答复，并报常务委员会备案。
会同办理许可核对
-/
def check_f8464127ec6a_65 : Rule := ⟨"", "常务委员会法制工作机构", .option, .joint, "有关工作机构", "对自治州人民代表大会及其常务委员会制定的法规案有关具体问题的询问予以研究答复，并报常务委员会备案"⟩
theorem rule_f8464127ec6a_65 (e : Evidence) :
    review check_f8464127ec6a_65 e = outcome .option (e check_f8464127ec6a_65).performed ∧
      outcome .option (e check_f8464127ec6a_65).performed ≠ .pending ↔
    corresponds check_f8464127ec6a_65 e ∧ outcome .option (e check_f8464127ec6a_65).performed ≠ .pending :=
  review_iff check_f8464127ec6a_65 e
example : tests check_f8464127ec6a_65 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
