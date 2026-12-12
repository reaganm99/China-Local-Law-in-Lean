import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第十五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_b49fe23c210b_15 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_b49fe23c210b_15 (e : Evidence) :
    review check_b49fe23c210b_15 e = .refer ↔ directs check_b49fe23c210b_15 e :=
  refer_iff check_b49fe23c210b_15 e
example : tests check_b49fe23c210b_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第四十一条（节选）　违反本条例，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_e84057daca7b_41 : Rule := ⟨"违反本条例，", "法律、法规", "另有规定", .alternative⟩
theorem rule_e84057daca7b_41 (e : Evidence) :
    review check_e84057daca7b_41 e = .refer ↔ directs check_e84057daca7b_41 e :=
  refer_iff check_e84057daca7b_41 e
example : tests check_e84057daca7b_41 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第二十一条（节选）　法律、法规对废弃食用菌包污染环境防治和监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_104cfee60a20_21 : Rule := ⟨"", "法律、法规对废弃食用菌包污染环境防治和监督管理", "另有规定", .alternative⟩
theorem rule_104cfee60a20_21 (e : Evidence) :
    review check_104cfee60a20_21 e = .refer ↔ directs check_104cfee60a20_21 e :=
  refer_iff check_104cfee60a20_21 e
example : tests check_104cfee60a20_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
