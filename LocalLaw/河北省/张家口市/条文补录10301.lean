import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第九条（节选）　合理利用区可以开展以生态展示、科普教育及特色产业展示等宣教活动，可以开展不损害湿地生态系统功能的生态体验等活动。
选项和选项分句分别核对
-/
def check_9c9a72f5d49e_9 : Rule :=
  ⟨⟨"合理利用区", .option, "开展以生态展示、科普教育及特色产业展示等宣教活动"⟩, ⟨"", .option, "开展不损害湿地生态系统功能的生态体验等活动"⟩⟩
theorem rule_9c9a72f5d49e_9 (a b : Evidence) :
    verified check_9c9a72f5d49e_9.first a (review check_9c9a72f5d49e_9 a b).1 ∧
    verified check_9c9a72f5d49e_9.second b (review check_9c9a72f5d49e_9 a b).2 :=
  verified_pair check_9c9a72f5d49e_9 a b
example : tests check_9c9a72f5d49e_9 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
