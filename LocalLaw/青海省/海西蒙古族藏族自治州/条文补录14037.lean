import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第二十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，应当使用规定的专用运输车辆或者密闭运输，不得泄漏、遗撒，污染路面。
义务和禁令分句分别核对
-/
def check_0a398d4df8c8_27 : Rule :=
  ⟨⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，", .duty, "使用规定的专用运输车辆或者密闭运输"⟩, ⟨"", .ban, "泄漏、遗撒，污染路面"⟩⟩
theorem rule_0a398d4df8c8_27 (a b : Evidence) :
    verified check_0a398d4df8c8_27.first a (review check_0a398d4df8c8_27 a b).1 ∧
    verified check_0a398d4df8c8_27.second b (review check_0a398d4df8c8_27 a b).2 :=
  verified_pair check_0a398d4df8c8_27 a b
example : tests check_0a398d4df8c8_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
