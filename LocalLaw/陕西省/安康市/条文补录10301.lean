import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第七十七条（节选）　市人民代表大会常务委员会法制工作委员会和有关的委员会，可以对报送备案的规范性文件进行主动审查，并可以根据需要组织开展专项审查、联合审查。
选项和选项分句分别核对
-/
def check_3ecba978946f_77 : Rule :=
  ⟨⟨"市人民代表大会常务委员会法制工作委员会和有关的委员会，", .option, "对报送备案的规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要组织开展专项审查、联合审查"⟩⟩
theorem rule_3ecba978946f_77 (a b : Evidence) :
    verified check_3ecba978946f_77.first a (review check_3ecba978946f_77 a b).1 ∧
    verified check_3ecba978946f_77.second b (review check_3ecba978946f_77 a b).2 :=
  verified_pair check_3ecba978946f_77 a b
example : tests check_3ecba978946f_77 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当组织和推动硒产品博览会、招商推介会等品牌宣传活动，可以根据硒资源保护与利用、硒产业发展需要，组织开展对外交流合作。
义务和选项分句分别核对
-/
def check_cb192b0190a6_25 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "组织和推动硒产品博览会、招商推介会等品牌宣传活动"⟩, ⟨"", .option, "根据硒资源保护与利用、硒产业发展需要，组织开展对外交流合作"⟩⟩
theorem rule_cb192b0190a6_25 (a b : Evidence) :
    verified check_cb192b0190a6_25.first a (review check_cb192b0190a6_25 a b).1 ∧
    verified check_cb192b0190a6_25.second b (review check_cb192b0190a6_25 a b).2 :=
  verified_pair check_cb192b0190a6_25 a b
example : tests check_cb192b0190a6_25 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
