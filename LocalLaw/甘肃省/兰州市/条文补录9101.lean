import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十一条（节选）　交通、通讯、供电、供水、供热等单位，应当在各自的业务范围内按照法律、法规、规章规定或者合同约定，优先保证重点工程建设的需要，为建设提供及时、便利、优质的服务。
义务履行逐份记录核对
-/
def check_c5bd880177c3_11 : Rule :=
  ⟨"交通、通讯、供电、供水、供热等单位", .duty, "在各自的业务范围内按照法律、法规、规章规定或者合同约定，优先保证重点工程建设的需要，为建设提供及时、便利、优质的服务"⟩
theorem rule_c5bd880177c3_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_c5bd880177c3_11 s allSeen xs = positive check_c5bd880177c3_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c5bd880177c3_11 x) ∧
    (review check_c5bd880177c3_11 s allSeen xs = negative check_c5bd880177c3_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c5bd880177c3_11 xs = .no) :=
  ⟨positive_iff check_c5bd880177c3_11 s allSeen xs, negative_iff check_c5bd880177c3_11 s allSeen xs⟩
example : tests check_c5bd880177c3_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第四十五条（节选）　市、县（区）民政部门应当培育和扶持各类养老服务志愿组织，培养养老服务志愿者队伍，建立健全养老志愿服务时间储蓄制度。
义务履行逐份记录核对
-/
def check_e0f019f0edb5_45 : Rule :=
  ⟨"市、县（区）民政部门", .duty, "培育和扶持各类养老服务志愿组织，培养养老服务志愿者队伍，建立健全养老志愿服务时间储蓄制度"⟩
theorem rule_e0f019f0edb5_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_e0f019f0edb5_45 s allSeen xs = positive check_e0f019f0edb5_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e0f019f0edb5_45 x) ∧
    (review check_e0f019f0edb5_45 s allSeen xs = negative check_e0f019f0edb5_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e0f019f0edb5_45 xs = .no) :=
  ⟨positive_iff check_e0f019f0edb5_45 s allSeen xs, negative_iff check_e0f019f0edb5_45 s allSeen xs⟩
example : tests check_e0f019f0edb5_45 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第二十九条（节选）　市交通运输主管部门应当制定并公布轨道交通服务规范和轨道交通乘客守则，加强轨道交通安全宣传，指导和监督轨道交通运营活动；
义务履行逐份记录核对
-/
def check_2472ad7ec116_29 : Rule :=
  ⟨"市交通运输主管部门", .duty, "制定并公布轨道交通服务规范和轨道交通乘客守则，加强轨道交通安全宣传，指导和监督轨道交通运营活动"⟩
theorem rule_2472ad7ec116_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_2472ad7ec116_29 s allSeen xs = positive check_2472ad7ec116_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2472ad7ec116_29 x) ∧
    (review check_2472ad7ec116_29 s allSeen xs = negative check_2472ad7ec116_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2472ad7ec116_29 xs = .no) :=
  ⟨positive_iff check_2472ad7ec116_29 s allSeen xs, negative_iff check_2472ad7ec116_29 s allSeen xs⟩
example : tests check_2472ad7ec116_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
