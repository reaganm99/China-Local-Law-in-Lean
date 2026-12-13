import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十六条（节选）　物业服务人不得以业主拖欠物业费、不配合管理等理由，减少服务内容，降低服务质量；不得采取停止供电、供水、供热、供燃气以及限制业主进出小区、入户的方式催交物业费。
禁令和禁令分句分别核对
-/
def check_98bb4f2a7df6_76 : Rule :=
  ⟨⟨"物业服务人", .ban, "以业主拖欠物业费、不配合管理等理由，减少服务内容，降低服务质量"⟩, ⟨"", .ban, "采取停止供电、供水、供热、供燃气以及限制业主进出小区、入户的方式催交物业费"⟩⟩
theorem rule_98bb4f2a7df6_76 (a b : Evidence) :
    verified check_98bb4f2a7df6_76.first a (review check_98bb4f2a7df6_76 a b).1 ∧
    verified check_98bb4f2a7df6_76.second b (review check_98bb4f2a7df6_76 a b).2 :=
  verified_pair check_98bb4f2a7df6_76 a b
example : tests check_98bb4f2a7df6_76 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
