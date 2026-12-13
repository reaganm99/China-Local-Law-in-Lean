import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十条（节选）　城市市容和环境卫生责任区，是指有关单位和个人承担城市市容和环境卫生管理责任的建筑物、构筑物、设施、场所及其一定范围内的区域。
术语与末尾属类同一对象核对
-/
def check_36b59f62c8a6_10 : Rule :=
  ⟨"城市市容和环境卫生责任区", "有关单位和个人承担城市市容和环境卫生管理责任的建筑物、构筑物、设施、场所及其一定范围内", "区域", none⟩
theorem rule_36b59f62c8a6_10 (e : Evidence) :
    positive (review check_36b59f62c8a6_10 e) ↔ confirmed check_36b59f62c8a6_10 e :=
  positive_iff check_36b59f62c8a6_10 e
example : tests check_36b59f62c8a6_10 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第五十七条（节选）　（一）港口，是指具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成的区域。
分项释义同一对象核对
-/
def check_d8893af754f2_57 : Rule :=
  ⟨"港口", "具有船舶进出、停泊、靠泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成", "区域", none⟩
theorem rule_d8893af754f2_57 (e : Evidence) :
    positive (review check_d8893af754f2_57 e) ↔ confirmed check_d8893af754f2_57 e :=
  positive_iff check_d8893af754f2_57 e
example : tests check_d8893af754f2_57 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
