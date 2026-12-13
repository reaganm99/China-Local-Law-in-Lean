import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第六条（节选）　市文物行政部门应当在汉魏故城保护范围、建设控制地带和重要遗址设立保护标志、界桩等保护设施并公示，任何单位和个人不得擅自移动、损坏。
义务和禁令分句分别核对
-/
def check_2788ff0531ad_6 : Rule :=
  ⟨⟨"市文物行政部门", .duty, "在汉魏故城保护范围、建设控制地带和重要遗址设立保护标志、界桩等保护设施并公示"⟩, ⟨"任何单位和个人", .ban, "擅自移动、损坏"⟩⟩
theorem rule_2788ff0531ad_6 (a b : Evidence) :
    verified check_2788ff0531ad_6.first a (review check_2788ff0531ad_6 a b).1 ∧
    verified check_2788ff0531ad_6.second b (review check_2788ff0531ad_6 a b).2 :=
  verified_pair check_2788ff0531ad_6 a b
example : tests check_2788ff0531ad_6 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第九条（节选）　任何单位和个人都有权对污染和破坏陆浑水库饮用水水源的行为进行举报，接受举报的部门应当依法调查处理，并保护举报人合法权益。
权利和义务分句分别核对
-/
def check_3cf0aa85e823_9 : Rule :=
  ⟨⟨"任何单位和个人都", .right, "对污染和破坏陆浑水库饮用水水源的行为进行举报"⟩, ⟨"接受举报的部门", .duty, "依法调查处理，并保护举报人合法权益"⟩⟩
theorem rule_3cf0aa85e823_9 (a b : Evidence) :
    verified check_3cf0aa85e823_9.first a (review check_3cf0aa85e823_9 a b).1 ∧
    verified check_3cf0aa85e823_9.second b (review check_3cf0aa85e823_9 a b).2 :=
  verified_pair check_3cf0aa85e823_9 a b
example : tests check_3cf0aa85e823_9 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

end LocalLaw.Supplement
