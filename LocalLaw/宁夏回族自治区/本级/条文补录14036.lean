import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十七条（节选）　违反本条例第十九条第二项至第九项以及第二十一条第一款规定之一的，法律、法规已有处罚规定的，从其规定；
处罚转致核对
-/
def check_12ea20c4d814_27 : Rule := ⟨"违反本条例第十九条第二项至第九项以及第二十一条第一款规定之一的，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_12ea20c4d814_27 (e : Evidence) :
    review check_12ea20c4d814_27 e = .refer ↔ directs check_12ea20c4d814_27 e :=
  refer_iff check_12ea20c4d814_27 e
example : tests check_12ea20c4d814_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
