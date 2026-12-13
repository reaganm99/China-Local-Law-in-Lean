import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十四条（节选）　选举省人民代表大会代表时，各政党、各人民团体可以联合或者单独推荐代表候选人，代表十人以上联名，也可以推荐代表候选人。
选项和选项分句分别核对
-/
def check_f0f6c9e5c15a_44 : Rule :=
  ⟨⟨"选举省人民代表大会代表时，各政党、各人民团体", .option, "联合或者单独推荐代表候选人，代表十人以上联名"⟩, ⟨"也", .option, "推荐代表候选人"⟩⟩
theorem rule_f0f6c9e5c15a_44 (a b : Evidence) :
    verified check_f0f6c9e5c15a_44.first a (review check_f0f6c9e5c15a_44 a b).1 ∧
    verified check_f0f6c9e5c15a_44.second b (review check_f0f6c9e5c15a_44 a b).2 :=
  verified_pair check_f0f6c9e5c15a_44 a b
example : tests check_f0f6c9e5c15a_44 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十四条（节选）　分期建设的生产建设项目，水土保持方案可以分期编制；改建、扩建的生产建设项目，水土保持方案应当重新编制。
选项和义务分句分别核对
-/
def check_184970c0b804_14 : Rule :=
  ⟨⟨"分期建设的生产建设项目，水土保持方案", .option, "分期编制"⟩, ⟨"改建、扩建的生产建设项目，水土保持方案", .duty, "重新编制"⟩⟩
theorem rule_184970c0b804_14 (a b : Evidence) :
    verified check_184970c0b804_14.first a (review check_184970c0b804_14 a b).1 ∧
    verified check_184970c0b804_14.second b (review check_184970c0b804_14 a b).2 :=
  verified_pair check_184970c0b804_14 a b
example : tests check_184970c0b804_14 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
