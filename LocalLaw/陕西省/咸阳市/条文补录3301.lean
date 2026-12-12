import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_6cb0dcf265d9_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_6cb0dcf265d9_7 (e : Evidence) :
    review check_6cb0dcf265d9_7 e = .refer ↔ directs check_6cb0dcf265d9_7 e :=
  refer_iff check_6cb0dcf265d9_7 e
example : tests check_6cb0dcf265d9_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十四条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_56768805f4ca_44 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_56768805f4ca_44 (e : Evidence) :
    review check_56768805f4ca_44 e = .refer ↔ directs check_56768805f4ca_44 e :=
  refer_iff check_56768805f4ca_44 e
example : tests check_56768805f4ca_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
