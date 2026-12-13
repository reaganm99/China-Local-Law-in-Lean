import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第三十六条（节选）　业主可以自行管理建筑物及其附属设施，也可以委托物业服务人管理。
选项和选项分句分别核对
-/
def check_e18d872fbe8c_36 : Rule :=
  ⟨⟨"业主", .option, "自行管理建筑物及其附属设施"⟩, ⟨"也", .option, "委托物业服务人管理"⟩⟩
theorem rule_e18d872fbe8c_36 (a b : Evidence) :
    verified check_e18d872fbe8c_36.first a (review check_e18d872fbe8c_36 a b).1 ∧
    verified check_e18d872fbe8c_36.second b (review check_e18d872fbe8c_36 a b).2 :=
  verified_pair check_e18d872fbe8c_36 a b
example : tests check_e18d872fbe8c_36 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十六条（节选）　在多层含水结构的饮用水水源保护区内取水时，取水单位应当分层开采，禁止混合开采，防止造成越流污染。
义务和禁令分句分别核对
-/
def check_ee218804171f_16 : Rule :=
  ⟨⟨"在多层含水结构的饮用水水源保护区内取水时，取水单位", .duty, "分层开采"⟩, ⟨"", .ban, "混合开采，防止造成越流污染"⟩⟩
theorem rule_ee218804171f_16 (a b : Evidence) :
    verified check_ee218804171f_16.first a (review check_ee218804171f_16 a b).1 ∧
    verified check_ee218804171f_16.second b (review check_ee218804171f_16 a b).2 :=
  verified_pair check_ee218804171f_16 a b
example : tests check_ee218804171f_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
