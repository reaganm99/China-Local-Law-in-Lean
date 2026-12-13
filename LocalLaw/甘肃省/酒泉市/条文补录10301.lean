import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十三条（节选）　物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人应当继续处理物业服务事项，并可以请求业主支付期间的物业费。
义务和选项分句分别核对
-/
def check_a0ee6a018fa7_33 : Rule :=
  ⟨⟨"物业服务合同终止后，在业主或者业主大会选聘的新物业服务人或者决定自行管理的业主接管之前，原物业服务人", .duty, "继续处理物业服务事项"⟩, ⟨"并", .option, "请求业主支付期间的物业费"⟩⟩
theorem rule_a0ee6a018fa7_33 (a b : Evidence) :
    verified check_a0ee6a018fa7_33.first a (review check_a0ee6a018fa7_33 a b).1 ∧
    verified check_a0ee6a018fa7_33.second b (review check_a0ee6a018fa7_33 a b).2 :=
  verified_pair check_a0ee6a018fa7_33 a b
example : tests check_a0ee6a018fa7_33 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第二十三条（节选）　城市绿地系统规划确定的城市绿化用地和已建城市绿地，任何单位和个人不得擅自占用或者改变其使用性质，不得破坏其地形、地貌、水体和植被。
禁令和禁令分句分别核对
-/
def check_bd3a2edd12a5_23 : Rule :=
  ⟨⟨"城市绿地系统规划确定的城市绿化用地和已建城市绿地，任何单位和个人", .ban, "擅自占用或者改变其使用性质"⟩, ⟨"", .ban, "破坏其地形、地貌、水体和植被"⟩⟩
theorem rule_bd3a2edd12a5_23 (a b : Evidence) :
    verified check_bd3a2edd12a5_23.first a (review check_bd3a2edd12a5_23 a b).1 ∧
    verified check_bd3a2edd12a5_23.second b (review check_bd3a2edd12a5_23 a b).2 :=
  verified_pair check_bd3a2edd12a5_23 a b
example : tests check_bd3a2edd12a5_23 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
