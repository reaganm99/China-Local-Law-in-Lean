import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第二十三条（节选）　本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气(含煤层气)、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_4cbf957d3e1e_23 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气(含煤层气)、液化石油气和人工煤气等"⟩
theorem rule_4cbf957d3e1e_23 (e : Evidence) :
    positive (review check_4cbf957d3e1e_23 e) ↔ confirmed check_4cbf957d3e1e_23 e :=
  positive_iff check_4cbf957d3e1e_23 e
example : tests check_4cbf957d3e1e_23 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
