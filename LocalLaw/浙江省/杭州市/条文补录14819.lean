import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十七条（节选）　分类收集的生活垃圾应当分类运输，禁止将已分类收集的生活垃圾混合运输。
义务和禁令分句分别核对
-/
def check_29d522835563_37 : Rule :=
  ⟨⟨"分类收集的生活垃圾", .duty, "分类运输"⟩, ⟨"", .ban, "将已分类收集的生活垃圾混合运输"⟩⟩
theorem rule_29d522835563_37 (a b : Evidence) :
    verified check_29d522835563_37.first a (review check_29d522835563_37 a b).1 ∧
    verified check_29d522835563_37.second b (review check_29d522835563_37 a b).2 :=
  verified_pair check_29d522835563_37 a b
example : tests check_29d522835563_37 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
