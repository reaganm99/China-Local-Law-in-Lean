import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十三条（节选）　城市管理执法，是指城市管理部门在城市管理领域根据法律、法规和规章规定履行行政处罚、行政强制等行政执法职责的行为。
术语与末尾属类同一对象核对
-/
def check_48202f8019e7_43 : Rule :=
  ⟨"城市管理执法", "城市管理部门在城市管理领域根据法律、法规和规章规定履行行政处罚、行政强制等行政执法职责", "行为", none⟩
theorem rule_48202f8019e7_43 (e : Evidence) :
    positive (review check_48202f8019e7_43 e) ↔ confirmed check_48202f8019e7_43 e :=
  positive_iff check_48202f8019e7_43 e
example : tests check_48202f8019e7_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
