import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第十四条（节选）　在农村公路建筑控制区外修建的建筑物、地面构筑物以及其他设施不得遮挡公路标志，不得妨碍安全视距。
禁令和禁令分句分别核对
-/
def check_be816bd445be_14 : Rule :=
  ⟨⟨"在农村公路建筑控制区外修建的建筑物、地面构筑物以及其他设施", .ban, "遮挡公路标志"⟩, ⟨"", .ban, "妨碍安全视距"⟩⟩
theorem rule_be816bd445be_14 (a b : Evidence) :
    verified check_be816bd445be_14.first a (review check_be816bd445be_14 a b).1 ∧
    verified check_be816bd445be_14.second b (review check_be816bd445be_14 a b).2 :=
  verified_pair check_be816bd445be_14 a b
example : tests check_be816bd445be_14 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十八条（节选）　单位和个人有权对餐饮浪费行为进行劝告，并可以向12345政府服务热线或者有关部门投诉举报。
权利和选项分句分别核对
-/
def check_ae4a7c487d4c_18 : Rule :=
  ⟨⟨"单位和个人", .right, "对餐饮浪费行为进行劝告"⟩, ⟨"并", .option, "向12345政府服务热线或者有关部门投诉举报"⟩⟩
theorem rule_ae4a7c487d4c_18 (a b : Evidence) :
    verified check_ae4a7c487d4c_18.first a (review check_ae4a7c487d4c_18 a b).1 ∧
    verified check_ae4a7c487d4c_18.second b (review check_ae4a7c487d4c_18 a b).2 :=
  verified_pair check_ae4a7c487d4c_18 a b
example : tests check_ae4a7c487d4c_18 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第六十二条（节选）　有关专门委员会和法制工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_125278d274f5_62 : Rule :=
  ⟨⟨"有关专门委员会和法制工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_125278d274f5_62 (a b : Evidence) :
    verified check_125278d274f5_62.first a (review check_125278d274f5_62 a b).1 ∧
    verified check_125278d274f5_62.second b (review check_125278d274f5_62 a b).2 :=
  verified_pair check_125278d274f5_62 a b
example : tests check_125278d274f5_62 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第六十五条（节选）　有关专门委员会、法制工作机构应当将审查情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈，并可以向社会公开。
义务和选项分句分别核对
-/
def check_125278d274f5_65 : Rule :=
  ⟨⟨"有关专门委员会、法制工作机构", .duty, "将审查情况向提出审查要求或者建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_125278d274f5_65 (a b : Evidence) :
    verified check_125278d274f5_65.first a (review check_125278d274f5_65 a b).1 ∧
    verified check_125278d274f5_65.second b (review check_125278d274f5_65 a b).2 :=
  verified_pair check_125278d274f5_65 a b
example : tests check_125278d274f5_65 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
