import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第十八条（节选）　非物质文化遗产代表性项目保护名录及其保护责任单位一经确认不得擅自变更；未经同级文化行政主管部门批准，不得对本行政区域内的非物质文化遗产代表性项目标牌进行复制或者转让。
禁令和禁令分句分别核对
-/
def check_008e04bcb31b_18 : Rule :=
  ⟨⟨"非物质文化遗产代表性项目保护名录及其保护责任单位一经确认", .ban, "擅自变更"⟩, ⟨"未经同级文化行政主管部门批准，", .ban, "对本行政区域内的非物质文化遗产代表性项目标牌进行复制或者转让"⟩⟩
theorem rule_008e04bcb31b_18 (a b : Evidence) :
    verified check_008e04bcb31b_18.first a (review check_008e04bcb31b_18 a b).1 ∧
    verified check_008e04bcb31b_18.second b (review check_008e04bcb31b_18 a b).2 :=
  verified_pair check_008e04bcb31b_18 a b
example : tests check_008e04bcb31b_18 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
