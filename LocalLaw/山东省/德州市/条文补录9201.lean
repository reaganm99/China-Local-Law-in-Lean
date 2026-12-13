import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第七十一条（节选）　（一）养老服务组织，是指养老机构、从事社区居家养老服务的组织以及其他为老年人提供养老服务的组织。
分项释义同一对象核对
-/
def check_ea2533851d58_71 : Rule :=
  ⟨"养老服务组织", "养老机构、从事社区居家养老服务的组织以及其他为老年人提供养老服务", "组织", none⟩
theorem rule_ea2533851d58_71 (e : Evidence) :
    positive (review check_ea2533851d58_71 e) ↔ confirmed check_ea2533851d58_71 e :=
  positive_iff check_ea2533851d58_71 e
example : tests check_ea2533851d58_71 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
