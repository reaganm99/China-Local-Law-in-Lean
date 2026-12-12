import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第九条（节选）　收购国有土地使用权的补偿标准，法律、法规和规章有明确规定的，从其规定；
已有规定转致核对
-/
def check_24c136789d16_9 : Rule := ⟨"收购国有土地使用权的补偿标准，", "法律、法规和规章", "有明确规定", .existing⟩
theorem rule_24c136789d16_9 (e : Evidence) :
    review check_24c136789d16_9 e = .refer ↔ directs check_24c136789d16_9 e :=
  refer_iff check_24c136789d16_9 e
example : tests check_24c136789d16_9 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第七条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_3c64ec771c33_7 : Rule := ⟨"", "法律对制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_3c64ec771c33_7 (e : Evidence) :
    review check_3c64ec771c33_7 e = .refer ↔ directs check_3c64ec771c33_7 e :=
  refer_iff check_3c64ec771c33_7 e
example : tests check_3c64ec771c33_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第十九条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_37092a90541d_19 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_37092a90541d_19 (e : Evidence) :
    review check_37092a90541d_19 e = .refer ↔ directs check_37092a90541d_19 e :=
  refer_iff check_37092a90541d_19 e
example : tests check_37092a90541d_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4cd559c5f47e_47 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_4cd559c5f47e_47 (e : Evidence) :
    review check_4cd559c5f47e_47 e = .refer ↔ directs check_4cd559c5f47e_47 e :=
  refer_iff check_4cd559c5f47e_47 e
example : tests check_4cd559c5f47e_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第十一条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_9e51e4e5653c_11 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_9e51e4e5653c_11 (e : Evidence) :
    review check_9e51e4e5653c_11 e = .refer ↔ directs check_9e51e4e5653c_11 e :=
  refer_iff check_9e51e4e5653c_11 e
example : tests check_9e51e4e5653c_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
