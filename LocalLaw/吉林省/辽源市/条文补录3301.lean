import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十七条（节选）　涉及文化古迹和具有纪念意义的建筑，维护管理责任人对其外立面实施装饰装修、改造、维护等行为，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_6e7b49deac7d_17 : Rule := ⟨"涉及文化古迹和具有纪念意义的建筑，维护管理责任人对其外立面实施装饰装修、改造、维护等行为，", "法律、法规", "已有规定", .existing⟩
theorem rule_6e7b49deac7d_17 (e : Evidence) :
    review check_6e7b49deac7d_17 e = .refer ↔ directs check_6e7b49deac7d_17 e :=
  refer_iff check_6e7b49deac7d_17 e
example : tests check_6e7b49deac7d_17 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第二十六条（节选）　违反本条例的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_6e7b49deac7d_26 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_6e7b49deac7d_26 (e : Evidence) :
    review check_6e7b49deac7d_26 e = .refer ↔ directs check_6e7b49deac7d_26 e :=
  refer_iff check_6e7b49deac7d_26 e
example : tests check_6e7b49deac7d_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
