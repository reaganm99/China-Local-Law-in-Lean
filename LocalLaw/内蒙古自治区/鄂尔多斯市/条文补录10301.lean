import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第二十二条（节选）　在以上禁止开发的区域内已经进行的天然气开发项目，应当依法退出，并按照要求进行生态修复。
禁令和义务分句分别核对
-/
def check_f22cbfba19cb_22 : Rule :=
  ⟨⟨"在以上", .ban, "开发的区域内已经进行的天然气开发项目"⟩, ⟨"", .duty, "依法退出，并按照要求进行生态修复"⟩⟩
theorem rule_f22cbfba19cb_22 (a b : Evidence) :
    verified check_f22cbfba19cb_22.first a (review check_f22cbfba19cb_22 a b).1 ∧
    verified check_f22cbfba19cb_22.second b (review check_f22cbfba19cb_22 a b).2 :=
  verified_pair check_f22cbfba19cb_22 a b
example : tests check_f22cbfba19cb_22 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第二十四条（节选）　天然气开发单位施工车辆应当严格按照规定路线或者相关部门确定的路线行驶，不得擅自改道或者拓宽，防止对生态环境造成破坏。
义务和禁令分句分别核对
-/
def check_f22cbfba19cb_24 : Rule :=
  ⟨⟨"天然气开发单位施工车辆", .duty, "严格按照规定路线或者相关部门确定的路线行驶"⟩, ⟨"", .ban, "擅自改道或者拓宽，防止对生态环境造成破坏"⟩⟩
theorem rule_f22cbfba19cb_24 (a b : Evidence) :
    verified check_f22cbfba19cb_24.first a (review check_f22cbfba19cb_24 a b).1 ∧
    verified check_f22cbfba19cb_24.second b (review check_f22cbfba19cb_24 a b).2 :=
  verified_pair check_f22cbfba19cb_24 a b
example : tests check_f22cbfba19cb_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第十八条（节选）　在限采区内，除第一款规定的情形外，禁止新增取用地下水，并逐步核减地下水取水量；第一款规定的情形消除后，应当立即停止取用地下水。
禁令和义务分句分别核对
-/
def check_50b22565abb8_18 : Rule :=
  ⟨⟨"在限采区内，除第一款规定的情形外，", .ban, "新增取用地下水，并逐步核减地下水取水量"⟩, ⟨"第一款规定的情形消除后，", .duty, "立即停止取用地下水"⟩⟩
theorem rule_50b22565abb8_18 (a b : Evidence) :
    verified check_50b22565abb8_18.first a (review check_50b22565abb8_18 a b).1 ∧
    verified check_50b22565abb8_18.second b (review check_50b22565abb8_18 a b).2 :=
  verified_pair check_50b22565abb8_18 a b
example : tests check_50b22565abb8_18 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
