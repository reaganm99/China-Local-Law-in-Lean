import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四条（节选）　法律对自治州人民代表大会及其常务委员会制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_73c48b1aaf1b_4 : Rule := ⟨"", "法律对自治州人民代表大会及其常务委员会制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_73c48b1aaf1b_4 (e : Evidence) :
    review check_73c48b1aaf1b_4 e = .refer ↔ directs check_73c48b1aaf1b_4 e :=
  refer_iff check_73c48b1aaf1b_4 e
example : tests check_73c48b1aaf1b_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十条（节选）　国家相关法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_13bff76714e9_20 : Rule := ⟨"", "国家相关法律法规", "另有规定", .alternative⟩
theorem rule_13bff76714e9_20 (e : Evidence) :
    review check_13bff76714e9_20 e = .refer ↔ directs check_13bff76714e9_20 e :=
  refer_iff check_13bff76714e9_20 e
example : tests check_13bff76714e9_20 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
