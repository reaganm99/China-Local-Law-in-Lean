import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_4a91a1a6dd0d_48 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_4a91a1a6dd0d_48 (e : Evidence) :
    review check_4a91a1a6dd0d_48 e = .refer ↔ directs check_4a91a1a6dd0d_48 e :=
  refer_iff check_4a91a1a6dd0d_48 e
example : tests check_4a91a1a6dd0d_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_6c99f1471f73_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_6c99f1471f73_35 (e : Evidence) :
    review check_6c99f1471f73_35 e = .refer ↔ directs check_6c99f1471f73_35 e :=
  refer_iff check_6c99f1471f73_35 e
example : tests check_6c99f1471f73_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
