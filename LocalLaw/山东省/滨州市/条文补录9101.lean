import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第三十二条（节选）　供热企业应当承担由其运营管理的用热相关管线和设施设备的维修、养护、更新责任，相关费用计入运营成本。
义务履行逐份记录核对
-/
def check_5d7cb166ef77_32 : Rule :=
  ⟨"供热企业", .duty, "承担由其运营管理的用热相关管线和设施设备的维修、养护、更新责任，相关费用计入运营成本"⟩
theorem rule_5d7cb166ef77_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_5d7cb166ef77_32 s allSeen xs = positive check_5d7cb166ef77_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5d7cb166ef77_32 x) ∧
    (review check_5d7cb166ef77_32 s allSeen xs = negative check_5d7cb166ef77_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5d7cb166ef77_32 xs = .no) :=
  ⟨positive_iff check_5d7cb166ef77_32 s allSeen xs, negative_iff check_5d7cb166ef77_32 s allSeen xs⟩
example : tests check_5d7cb166ef77_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文节选
第十六条（节选）　后置审批部门应当预先完成其他资料审查等相关工作，收到前置审批结果后同步作出审批决定。
义务履行逐份记录核对
-/
def check_69cd73b828e4_16 : Rule :=
  ⟨"后置审批部门", .duty, "预先完成其他资料审查等相关工作，收到前置审批结果后同步作出审批决定"⟩
theorem rule_69cd73b828e4_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_69cd73b828e4_16 s allSeen xs = positive check_69cd73b828e4_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69cd73b828e4_16 x) ∧
    (review check_69cd73b828e4_16 s allSeen xs = negative check_69cd73b828e4_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69cd73b828e4_16 xs = .no) :=
  ⟨positive_iff check_69cd73b828e4_16 s allSeen xs, negative_iff check_69cd73b828e4_16 s allSeen xs⟩
example : tests check_69cd73b828e4_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十条（节选）　旅游经营者应当向旅游者告知和解释旅游文明行为规范，引导旅游者健康、文明旅游。
义务履行逐份记录核对
-/
def check_381d90849260_10 : Rule :=
  ⟨"旅游经营者", .duty, "向旅游者告知和解释旅游文明行为规范，引导旅游者健康、文明旅游"⟩
theorem rule_381d90849260_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_381d90849260_10 s allSeen xs = positive check_381d90849260_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_381d90849260_10 x) ∧
    (review check_381d90849260_10 s allSeen xs = negative check_381d90849260_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_381d90849260_10 xs = .no) :=
  ⟨positive_iff check_381d90849260_10 s allSeen xs, negative_iff check_381d90849260_10 s allSeen xs⟩
example : tests check_381d90849260_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三十九条（节选）　街道、社区可以从热心公益的人员中聘请文明行为协管员、监督员，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作。
可选行为逐份记录核对
-/
def check_381d90849260_39 : Rule :=
  ⟨"街道、社区", .permission, "从热心公益的人员中聘请文明行为协管员、监督员，协助做好文明行为宣传和不文明行为劝阻、制止、纠正等工作"⟩
theorem rule_381d90849260_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_381d90849260_39 s allSeen xs = positive check_381d90849260_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_381d90849260_39 x) ∧
    (review check_381d90849260_39 s allSeen xs = negative check_381d90849260_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_381d90849260_39 xs = .no) :=
  ⟨positive_iff check_381d90849260_39 s allSeen xs, negative_iff check_381d90849260_39 s allSeen xs⟩
example : tests check_381d90849260_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
