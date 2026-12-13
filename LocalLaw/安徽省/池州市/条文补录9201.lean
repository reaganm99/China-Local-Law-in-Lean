import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第二十七条（节选）　（一）城乡一体供水工程，是指供水管网依托城市水厂向农村延伸覆盖的供水工程。
分项释义同一对象核对
-/
def check_6ff258f3d1be_27 : Rule :=
  ⟨"城乡一体供水工程", "供水管网依托城市水厂向农村延伸覆盖", "供水工程", none⟩
theorem rule_6ff258f3d1be_27 (e : Evidence) :
    positive (review check_6ff258f3d1be_27 e) ↔ confirmed check_6ff258f3d1be_27 e :=
  positive_iff check_6ff258f3d1be_27 e
example : tests check_6ff258f3d1be_27 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
