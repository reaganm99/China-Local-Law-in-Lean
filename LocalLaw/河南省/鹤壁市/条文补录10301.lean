import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第十一条（节选）　在建设控制区内，新建、扩建、改建、修缮、外部装饰装修建（构）筑物等，应当保持材料、体量、风格、色彩与传统村落整体风貌协调一致，禁止影响核心保护区轮廓线和视觉通廊。
义务和禁令分句分别核对
-/
def check_dae0d98ef92d_11 : Rule :=
  ⟨⟨"在建设控制区内，新建、扩建、改建、修缮、外部装饰装修建（构）筑物等，", .duty, "保持材料、体量、风格、色彩与传统村落整体风貌协调一致"⟩, ⟨"", .ban, "影响核心保护区轮廓线和视觉通廊"⟩⟩
theorem rule_dae0d98ef92d_11 (a b : Evidence) :
    verified check_dae0d98ef92d_11.first a (review check_dae0d98ef92d_11 a b).1 ∧
    verified check_dae0d98ef92d_11.second b (review check_dae0d98ef92d_11 a b).2 :=
  verified_pair check_dae0d98ef92d_11 a b
example : tests check_dae0d98ef92d_11 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
