import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第二条（节选）　军用、警用、应急搜救、导盲等特种犬只，动物园、科研机构等饲养的特定用途犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_4fa7f10b09c5_2 : Rule := ⟨"军用、警用、应急搜救、导盲等特种犬只，动物园、科研机构等饲养的特定用途犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_4fa7f10b09c5_2 (e : Evidence) :
    review check_4fa7f10b09c5_2 e = .refer ↔ directs check_4fa7f10b09c5_2 e :=
  refer_iff check_4fa7f10b09c5_2 e
example : tests check_4fa7f10b09c5_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十二条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_3cc0e546483a_12 : Rule := ⟨"", "法律对制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_3cc0e546483a_12 (e : Evidence) :
    review check_3cc0e546483a_12 e = .refer ↔ directs check_3cc0e546483a_12 e :=
  refer_iff check_3cc0e546483a_12 e
example : tests check_3cc0e546483a_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
