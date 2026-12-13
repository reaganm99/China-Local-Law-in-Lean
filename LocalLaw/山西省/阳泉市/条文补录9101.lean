import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十三条（节选）　市人民代表大会及其常务委员会可以根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施。
可选行为逐份记录核对
-/
def check_88a1a68cbcbc_13 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据区域协调发展的需要，与其他设区的市协同制定地方性法规，在本行政区域或者有关区域内实施"⟩
theorem rule_88a1a68cbcbc_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_88a1a68cbcbc_13 s allSeen xs = positive check_88a1a68cbcbc_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_88a1a68cbcbc_13 x) ∧
    (review check_88a1a68cbcbc_13 s allSeen xs = negative check_88a1a68cbcbc_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_88a1a68cbcbc_13 xs = .no) :=
  ⟨positive_iff check_88a1a68cbcbc_13 s allSeen xs, negative_iff check_88a1a68cbcbc_13 s allSeen xs⟩
example : tests check_88a1a68cbcbc_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二十一条（节选）　提案人、起草责任单位应当针对法规案拟调整规范的问题，在法规案提请审议前深入开展调查研究，广泛听取各方面意见。
义务履行逐份记录核对
-/
def check_88a1a68cbcbc_21 : Rule :=
  ⟨"提案人、起草责任单位", .duty, "针对法规案拟调整规范的问题，在法规案提请审议前深入开展调查研究，广泛听取各方面意见"⟩
theorem rule_88a1a68cbcbc_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_88a1a68cbcbc_21 s allSeen xs = positive check_88a1a68cbcbc_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_88a1a68cbcbc_21 x) ∧
    (review check_88a1a68cbcbc_21 s allSeen xs = negative check_88a1a68cbcbc_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_88a1a68cbcbc_21 xs = .no) :=
  ⟨positive_iff check_88a1a68cbcbc_21 s allSeen xs, negative_iff check_88a1a68cbcbc_21 s allSeen xs⟩
example : tests check_88a1a68cbcbc_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十二条（节选）　供水、供电、供气、供热、通信、有线电视、网络等专业经营单位，应当承担由其运营管理的相关管线和设施设备的维修、养护、更新责任。
义务履行逐份记录核对
-/
def check_464a96bedbd1_52 : Rule :=
  ⟨"供水、供电、供气、供热、通信、有线电视、网络等专业经营单位", .duty, "承担由其运营管理的相关管线和设施设备的维修、养护、更新责任"⟩
theorem rule_464a96bedbd1_52 (s allSeen : Fact) (xs : List Entry) :
    (review check_464a96bedbd1_52 s allSeen xs = positive check_464a96bedbd1_52.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_464a96bedbd1_52 x) ∧
    (review check_464a96bedbd1_52 s allSeen xs = negative check_464a96bedbd1_52.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_464a96bedbd1_52 xs = .no) :=
  ⟨positive_iff check_464a96bedbd1_52 s allSeen xs, negative_iff check_464a96bedbd1_52 s allSeen xs⟩
example : tests check_464a96bedbd1_52 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
原文节选
第二十五条（节选）　供热企业应当与热用户签订暂停用热或者恢复供热合同并收取相应热费，在供热设施试运行前，采取暂停用热措施或者完成供热设施恢复。
义务履行逐份记录核对
-/
def check_574e8e95fe28_25 : Rule :=
  ⟨"供热企业", .duty, "与热用户签订暂停用热或者恢复供热合同并收取相应热费，在供热设施试运行前，采取暂停用热措施或者完成供热设施恢复"⟩
theorem rule_574e8e95fe28_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_574e8e95fe28_25 s allSeen xs = positive check_574e8e95fe28_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_574e8e95fe28_25 x) ∧
    (review check_574e8e95fe28_25 s allSeen xs = negative check_574e8e95fe28_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_574e8e95fe28_25 xs = .no) :=
  ⟨positive_iff check_574e8e95fe28_25 s allSeen xs, negative_iff check_574e8e95fe28_25 s allSeen xs⟩
example : tests check_574e8e95fe28_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
