import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第五十二条（节选）　违反本条例规定的行为，有关法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_b8255bb92e67_52 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "另有规定", .alternative⟩
theorem rule_b8255bb92e67_52 (e : Evidence) :
    review check_b8255bb92e67_52 e = .refer ↔ directs check_b8255bb92e67_52 e :=
  refer_iff check_b8255bb92e67_52 e
example : tests check_b8255bb92e67_52 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_ea03e2b1a720_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_ea03e2b1a720_5 (e : Evidence) :
    review check_ea03e2b1a720_5 e = .refer ↔ directs check_ea03e2b1a720_5 e :=
  refer_iff check_ea03e2b1a720_5 e
example : tests check_ea03e2b1a720_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
