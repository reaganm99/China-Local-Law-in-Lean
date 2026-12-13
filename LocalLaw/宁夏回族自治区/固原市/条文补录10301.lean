import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第二十一条（节选）　污水收集管网覆盖的区域，不得将污水排入雨水管网；尚未覆盖的区域，按规定未处理达标的污水不得直接排入水域或者地下。
禁令和禁令分句分别核对
-/
def check_e7fe43f9acce_21 : Rule :=
  ⟨⟨"污水收集管网覆盖的区域，", .ban, "将污水排入雨水管网"⟩, ⟨"尚未覆盖的区域，按规定未处理达标的污水", .ban, "直接排入水域或者地下"⟩⟩
theorem rule_e7fe43f9acce_21 (a b : Evidence) :
    verified check_e7fe43f9acce_21.first a (review check_e7fe43f9acce_21 a b).1 ∧
    verified check_e7fe43f9acce_21.second b (review check_e7fe43f9acce_21 a b).2 :=
  verified_pair check_e7fe43f9acce_21 a b
example : tests check_e7fe43f9acce_21 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
