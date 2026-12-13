import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十六条（节选）　地籍小班，是指森林经营、统计和管理的基本单位，以明显的地形地物界线为界。
术语与末尾属类同一对象核对
-/
def check_94541b94951b_36 : Rule :=
  ⟨"地籍小班", "森林经营、统计和管理的基本单位，以明显", "地形地物界线为界", none⟩
theorem rule_94541b94951b_36 (e : Evidence) :
    positive (review check_94541b94951b_36 e) ↔ confirmed check_94541b94951b_36 e :=
  positive_iff check_94541b94951b_36 e
example : tests check_94541b94951b_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
