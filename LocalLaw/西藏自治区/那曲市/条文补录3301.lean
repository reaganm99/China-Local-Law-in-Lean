import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_ad4a4313dbf9_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_ad4a4313dbf9_7 (e : Evidence) :
    review check_ad4a4313dbf9_7 e = .refer ↔ directs check_ad4a4313dbf9_7 e :=
  refer_iff check_ad4a4313dbf9_7 e
example : tests check_ad4a4313dbf9_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第三十三条（节选）　违反本条例规定，实施不文明行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ab5c970de08e_33 : Rule := ⟨"违反本条例规定，实施不文明行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ab5c970de08e_33 (e : Evidence) :
    review check_ab5c970de08e_33 e = .refer ↔ directs check_ab5c970de08e_33 e :=
  refer_iff check_ab5c970de08e_33 e
example : tests check_ab5c970de08e_33 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
