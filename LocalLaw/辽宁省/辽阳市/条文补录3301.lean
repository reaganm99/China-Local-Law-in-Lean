import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第十二条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_4aa6790e2e10_12 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_4aa6790e2e10_12 (e : Evidence) :
    review check_4aa6790e2e10_12 e = .refer ↔ directs check_4aa6790e2e10_12 e :=
  refer_iff check_4aa6790e2e10_12 e
example : tests check_4aa6790e2e10_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第三十六条（节选）　违反本条例规定的其他行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_645ab9e87136_36 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_645ab9e87136_36 (e : Evidence) :
    review check_645ab9e87136_36 e = .refer ↔ directs check_645ab9e87136_36 e :=
  refer_iff check_645ab9e87136_36 e
example : tests check_645ab9e87136_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第十条（节选）　法律、法规对专业规划编制、审批另有规定的，从其规定。
另有规定转致核对
-/
def check_bfe44ea86808_10 : Rule := ⟨"", "法律、法规对专业规划编制、审批", "另有规定", .alternative⟩
theorem rule_bfe44ea86808_10 (e : Evidence) :
    review check_bfe44ea86808_10 e = .refer ↔ directs check_bfe44ea86808_10 e :=
  refer_iff check_bfe44ea86808_10 e
example : tests check_bfe44ea86808_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
