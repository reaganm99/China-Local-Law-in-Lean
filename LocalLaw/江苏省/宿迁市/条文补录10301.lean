import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第三十一条（节选）　对破坏大运河文化遗产、大运河生态环境等损害国家利益或者社会公共利益的行为，国家规定的机关、法律规定的组织可以依法提起公益诉讼，市、县（区）人民政府及其有关部门应当予以支持或者配合。
选项和义务分句分别核对
-/
def check_d5a0f0e57234_31 : Rule :=
  ⟨⟨"对破坏大运河文化遗产、大运河生态环境等损害国家利益或者社会公共利益的行为，国家规定的机关、法律规定的组织", .option, "依法提起公益诉讼"⟩, ⟨"市、县（区）人民政府及其有关部门", .duty, "予以支持或者配合"⟩⟩
theorem rule_d5a0f0e57234_31 (a b : Evidence) :
    verified check_d5a0f0e57234_31.first a (review check_d5a0f0e57234_31 a b).1 ∧
    verified check_d5a0f0e57234_31.second b (review check_d5a0f0e57234_31 a b).2 :=
  verified_pair check_d5a0f0e57234_31 a b
example : tests check_d5a0f0e57234_31 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三十九条（节选）　旅行社、景区（点）以及为旅游者提供交通、住宿、餐饮、购物、娱乐等服务的经营者，应当依法诚信经营，不得虚假宣传，欺骗、误导旅游者。
义务和禁令分句分别核对
-/
def check_7bd1d74e24e6_39 : Rule :=
  ⟨⟨"旅行社、景区（点）以及为旅游者提供交通、住宿、餐饮、购物、娱乐等服务的经营者，", .duty, "依法诚信经营"⟩, ⟨"", .ban, "虚假宣传，欺骗、误导旅游者"⟩⟩
theorem rule_7bd1d74e24e6_39 (a b : Evidence) :
    verified check_7bd1d74e24e6_39.first a (review check_7bd1d74e24e6_39 a b).1 ∧
    verified check_7bd1d74e24e6_39.second b (review check_7bd1d74e24e6_39 a b).2 :=
  verified_pair check_7bd1d74e24e6_39 a b
example : tests check_7bd1d74e24e6_39 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第十七条（节选）　任何单位和个人可以通过12345政务服务热线或者其他政务服务平台举报盗窃、损毁、侵占窨井盖的行为，相关主管部门和单位应当及时受理举报并调查处理。
选项和义务分句分别核对
-/
def check_80136d626bf8_17 : Rule :=
  ⟨⟨"任何单位和个人", .option, "通过12345政务服务热线或者其他政务服务平台举报盗窃、损毁、侵占窨井盖的行为"⟩, ⟨"相关主管部门和单位", .duty, "及时受理举报并调查处理"⟩⟩
theorem rule_80136d626bf8_17 (a b : Evidence) :
    verified check_80136d626bf8_17.first a (review check_80136d626bf8_17 a b).1 ∧
    verified check_80136d626bf8_17.second b (review check_80136d626bf8_17 a b).2 :=
  verified_pair check_80136d626bf8_17 a b
example : tests check_80136d626bf8_17 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
