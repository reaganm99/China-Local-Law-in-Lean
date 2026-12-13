import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十七条（节选）　风景名胜区内的河床、溪流、泉水、瀑布、深潭水流、水源等，除按照风景名胜区规划进行整修、利用外，应当保持原貌，不得擅自截流、改向或者进行其他人为改变。
义务和禁令分句分别核对
-/
def check_1477b432ceba_17 : Rule :=
  ⟨⟨"风景名胜区内的河床、溪流、泉水、瀑布、深潭水流、水源等，除按照风景名胜区规划进行整修、利用外，", .duty, "保持原貌"⟩, ⟨"", .ban, "擅自截流、改向或者进行其他人为改变"⟩⟩
theorem rule_1477b432ceba_17 (a b : Evidence) :
    verified check_1477b432ceba_17.first a (review check_1477b432ceba_17 a b).1 ∧
    verified check_1477b432ceba_17.second b (review check_1477b432ceba_17 a b).2 :=
  verified_pair check_1477b432ceba_17 a b
example : tests check_1477b432ceba_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
