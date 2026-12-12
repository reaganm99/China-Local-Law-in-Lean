import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第三十六条（节选）　违反本条例规定行为，其他法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d62ee5de5ed7_36 : Rule := ⟨"违反本条例规定行为，", "其他法律法规", "已有处罚规定", .penalty⟩
theorem rule_d62ee5de5ed7_36 (e : Evidence) :
    review check_d62ee5de5ed7_36 e = .refer ↔ directs check_d62ee5de5ed7_36 e :=
  refer_iff check_d62ee5de5ed7_36 e
example : tests check_d62ee5de5ed7_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_44fe35306cd6_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_44fe35306cd6_6 (e : Evidence) :
    review check_44fe35306cd6_6 e = .refer ↔ directs check_44fe35306cd6_6 e :=
  refer_iff check_44fe35306cd6_6 e
example : tests check_44fe35306cd6_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第三十一条（节选）　违反本条例规定，相关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_726544264685_31 : Rule := ⟨"违反本条例规定，", "相关法律、法规", "已有规定", .existing⟩
theorem rule_726544264685_31 (e : Evidence) :
    review check_726544264685_31 e = .refer ↔ directs check_726544264685_31 e :=
  refer_iff check_726544264685_31 e
example : tests check_726544264685_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
