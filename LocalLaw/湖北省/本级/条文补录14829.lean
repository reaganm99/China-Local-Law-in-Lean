import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十八条（节选）　科技成果完成人或者课题负责人，不得阻碍职务科技成果的转化，不得将职务科技成果及其技术资料和数据占为己有，侵犯单位的合法权益。
禁令和禁令分句分别核对
-/
def check_3c92c55ac398_18 : Rule :=
  ⟨⟨"科技成果完成人或者课题负责人，", .ban, "阻碍职务科技成果的转化"⟩, ⟨"", .ban, "将职务科技成果及其技术资料和数据占为己有，侵犯单位的合法权益"⟩⟩
theorem rule_3c92c55ac398_18 (a b : Evidence) :
    verified check_3c92c55ac398_18.first a (review check_3c92c55ac398_18 a b).1 ∧
    verified check_3c92c55ac398_18.second b (review check_3c92c55ac398_18 a b).2 :=
  verified_pair check_3c92c55ac398_18 a b
example : tests check_3c92c55ac398_18 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第九条（节选）　任何单位和个人都应当依法履行节约能源的义务，有权举报浪费能源的行为。
义务和权利分句分别核对
-/
def check_60eb3371f326_9 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "依法履行节约能源的义务"⟩, ⟨"", .right, "举报浪费能源的行为"⟩⟩
theorem rule_60eb3371f326_9 (a b : Evidence) :
    verified check_60eb3371f326_9.first a (review check_60eb3371f326_9 a b).1 ∧
    verified check_60eb3371f326_9.second b (review check_60eb3371f326_9 a b).2 :=
  verified_pair check_60eb3371f326_9 a b
example : tests check_60eb3371f326_9 =
    [.fulfilled, .exercised, .fulfilled, .unexercised, .missing, .exercised, .missing, .unexercised, .outside, .exercised,
     .missing, .outside, .pending, .exercised, .missing, .pending] := by rfl

end LocalLaw.Supplement
