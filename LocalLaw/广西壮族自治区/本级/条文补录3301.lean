import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_0c4bde179be1_13 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_0c4bde179be1_13 (e : Evidence) :
    review check_0c4bde179be1_13 e = .refer ↔ directs check_0c4bde179be1_13 e :=
  refer_iff check_0c4bde179be1_13 e
example : tests check_0c4bde179be1_13 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第五十一条（节选）　违反本条例规定，《中华人民共和国水污染防治法》《中华人民共和国水法》等法律以及相关行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7196138b4e4e_51 : Rule := ⟨"违反本条例规定，", "《中华人民共和国水污染防治法》《中华人民共和国水法》等法律以及相关行政法规", "已有法律责任规定", .liability⟩
theorem rule_7196138b4e4e_51 (e : Evidence) :
    review check_7196138b4e4e_51 e = .refer ↔ directs check_7196138b4e4e_51 e :=
  refer_iff check_7196138b4e4e_51 e
example : tests check_7196138b4e4e_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
