import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第三十五条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_814908832c88_35 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_814908832c88_35 (e : Evidence) :
    review check_814908832c88_35 e = .refer ↔ directs check_814908832c88_35 e :=
  refer_iff check_814908832c88_35 e
example : tests check_814908832c88_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第十七条（节选）　违反本规定，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3a3abd587f2f_17 : Rule := ⟨"违反本规定，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_3a3abd587f2f_17 (e : Evidence) :
    review check_3a3abd587f2f_17 e = .refer ↔ directs check_3a3abd587f2f_17 e :=
  refer_iff check_3a3abd587f2f_17 e
example : tests check_3a3abd587f2f_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十七条（节选）　违反本条例，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7a125f218c58_37 : Rule := ⟨"违反本条例，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_7a125f218c58_37 (e : Evidence) :
    review check_7a125f218c58_37 e = .refer ↔ directs check_7a125f218c58_37 e :=
  refer_iff check_7a125f218c58_37 e
example : tests check_7a125f218c58_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第二十八条（节选）　对违反本条例规定的行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_21aab0de83b8_28 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_21aab0de83b8_28 (e : Evidence) :
    review check_21aab0de83b8_28 e = .refer ↔ directs check_21aab0de83b8_28 e :=
  refer_iff check_21aab0de83b8_28 e
example : tests check_21aab0de83b8_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
