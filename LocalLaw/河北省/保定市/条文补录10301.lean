import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十四条（节选）　养犬人应当在自己的居所（院落）内饲养犬只，禁止在集体宿舍，居民区的楼道、楼顶、房顶、地下车库、绿地、停车场等公共空间，配电室、检修室、锅炉房等重要设施内饲养犬只。
义务和禁令分句分别核对
-/
def check_6bfb76cfe082_34 : Rule :=
  ⟨⟨"养犬人", .duty, "在自己的居所（院落）内饲养犬只"⟩, ⟨"", .ban, "在集体宿舍，居民区的楼道、楼顶、房顶、地下车库、绿地、停车场等公共空间，配电室、检修室、锅炉房等重要设施内饲养犬只"⟩⟩
theorem rule_6bfb76cfe082_34 (a b : Evidence) :
    verified check_6bfb76cfe082_34.first a (review check_6bfb76cfe082_34 a b).1 ∧
    verified check_6bfb76cfe082_34.second b (review check_6bfb76cfe082_34 a b).2 :=
  verified_pair check_6bfb76cfe082_34 a b
example : tests check_6bfb76cfe082_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
