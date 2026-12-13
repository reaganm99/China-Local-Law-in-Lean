import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
原文节选
第十四条（节选）　归侨、侨眷申请出境定居的，在获得前往国家（地区）的入境签证之前，所在单位或者学校除不得有《中华人民共和国归侨侨眷权益保护法实施办法》第二十四条第一款所列的行为外，不得令其腾退住房、退出承包责任地。
禁令和禁令分句分别核对
-/
def check_fc59ea3c9b87_14 : Rule :=
  ⟨⟨"归侨、侨眷申请出境定居的，在获得前往国家（地区）的入境签证之前，所在单位或者学校除", .ban, "有《中华人民共和国归侨侨眷权益保护法实施办法》第二十四条第一款所列的行为外"⟩, ⟨"", .ban, "令其腾退住房、退出承包责任地"⟩⟩
theorem rule_fc59ea3c9b87_14 (a b : Evidence) :
    verified check_fc59ea3c9b87_14.first a (review check_fc59ea3c9b87_14 a b).1 ∧
    verified check_fc59ea3c9b87_14.second b (review check_fc59ea3c9b87_14 a b).2 :=
  verified_pair check_fc59ea3c9b87_14 a b
example : tests check_fc59ea3c9b87_14 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
