import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第十八条（节选）　集贸市场、沿街店铺及各类摊点经营者应当自备垃圾容器，及时将垃圾收集装袋，保持经营场所和周围环境干净整洁，禁止沿街堆放垃圾。
义务和禁令分句分别核对
-/
def check_82213b7c4ea9_18 : Rule :=
  ⟨⟨"集贸市场、沿街店铺及各类摊点经营者", .duty, "自备垃圾容器，及时将垃圾收集装袋，保持经营场所和周围环境干净整洁"⟩, ⟨"", .ban, "沿街堆放垃圾"⟩⟩
theorem rule_82213b7c4ea9_18 (a b : Evidence) :
    verified check_82213b7c4ea9_18.first a (review check_82213b7c4ea9_18 a b).1 ∧
    verified check_82213b7c4ea9_18.second b (review check_82213b7c4ea9_18 a b).2 :=
  verified_pair check_82213b7c4ea9_18 a b
example : tests check_82213b7c4ea9_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
