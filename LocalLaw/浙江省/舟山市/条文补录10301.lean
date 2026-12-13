import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第十三条（节选）　新建物业项目的，电动自行车集中停放与集中充电、垃圾分类投放与分类收集等设施，应当与物业项目同步设计、同步施工、同步交付；规划设计车位、车库应当配建新能源汽车充电设施或者预留建设安装条件。
义务和义务分句分别核对
-/
def check_74c4a0b62f43_13 : Rule :=
  ⟨⟨"新建物业项目的，电动自行车集中停放与集中充电、垃圾分类投放与分类收集等设施，", .duty, "与物业项目同步设计、同步施工、同步交付"⟩, ⟨"规划设计车位、车库", .duty, "配建新能源汽车充电设施或者预留建设安装条件"⟩⟩
theorem rule_74c4a0b62f43_13 (a b : Evidence) :
    verified check_74c4a0b62f43_13.first a (review check_74c4a0b62f43_13 a b).1 ∧
    verified check_74c4a0b62f43_13.second b (review check_74c4a0b62f43_13 a b).2 :=
  verified_pair check_74c4a0b62f43_13 a b
example : tests check_74c4a0b62f43_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
