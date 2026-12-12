import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十二条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_36c6976a8d08_12 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_36c6976a8d08_12 (e : Evidence) :
    review check_36c6976a8d08_12 e = .refer ↔ directs check_36c6976a8d08_12 e :=
  refer_iff check_36c6976a8d08_12 e
example : tests check_36c6976a8d08_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第二十六条（节选）　违反本条例的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_4aac768808f1_26 : Rule := ⟨"违反本条例的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_4aac768808f1_26 (e : Evidence) :
    review check_4aac768808f1_26 e = .refer ↔ directs check_4aac768808f1_26 e :=
  refer_iff check_4aac768808f1_26 e
example : tests check_4aac768808f1_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第五十六条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_2028b2c6187d_56 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_2028b2c6187d_56 (e : Evidence) :
    review check_2028b2c6187d_56 e = .refer ↔ directs check_2028b2c6187d_56 e :=
  refer_iff check_2028b2c6187d_56 e
example : tests check_2028b2c6187d_56 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第七十二条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a10de80f26eb_72 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_a10de80f26eb_72 (e : Evidence) :
    review check_a10de80f26eb_72 e = .refer ↔ directs check_a10de80f26eb_72 e :=
  refer_iff check_a10de80f26eb_72 e
example : tests check_a10de80f26eb_72 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第三十一条（节选）　法律、行政法规或者国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_f976b1814a85_31 : Rule := ⟨"", "法律、行政法规或者国务院", "另有规定", .alternative⟩
theorem rule_f976b1814a85_31 (e : Evidence) :
    review check_f976b1814a85_31 e = .refer ↔ directs check_f976b1814a85_31 e :=
  refer_iff check_f976b1814a85_31 e
example : tests check_f976b1814a85_31 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_417873be954a_30 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_417873be954a_30 (e : Evidence) :
    review check_417873be954a_30 e = .refer ↔ directs check_417873be954a_30 e :=
  refer_iff check_417873be954a_30 e
example : tests check_417873be954a_30 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第六十条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d15e3820234d_60 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_d15e3820234d_60 (e : Evidence) :
    review check_d15e3820234d_60 e = .refer ↔ directs check_d15e3820234d_60 e :=
  refer_iff check_d15e3820234d_60 e
example : tests check_d15e3820234d_60 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第二十六条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b27b22a96bca_26 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b27b22a96bca_26 (e : Evidence) :
    review check_b27b22a96bca_26 e = .refer ↔ directs check_b27b22a96bca_26 e :=
  refer_iff check_b27b22a96bca_26 e
example : tests check_b27b22a96bca_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
