import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十一条（节选）　店招店牌应当按照户外广告设置规划规范设置，同一街区的店招店牌，应当符合城市特色、街区特点，与主体建筑风格和周边市容景观相协调。
义务和义务分句分别核对
-/
def check_97d3876da6a5_31 : Rule :=
  ⟨⟨"店招店牌", .duty, "按照户外广告设置规划规范设置，同一街区的店招店牌"⟩, ⟨"", .duty, "符合城市特色、街区特点，与主体建筑风格和周边市容景观相协调"⟩⟩
theorem rule_97d3876da6a5_31 (a b : Evidence) :
    verified check_97d3876da6a5_31.first a (review check_97d3876da6a5_31 a b).1 ∧
    verified check_97d3876da6a5_31.second b (review check_97d3876da6a5_31 a b).2 :=
  verified_pair check_97d3876da6a5_31 a b
example : tests check_97d3876da6a5_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
