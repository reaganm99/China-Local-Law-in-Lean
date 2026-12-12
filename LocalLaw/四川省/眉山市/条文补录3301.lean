import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十四条（节选）　对违反本条例规定的行为，《中华人民共和国城乡规划法》《四川省城乡规划条例》以及其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_adfa622165bf_54 : Rule := ⟨"对违反本条例规定的行为，", "《中华人民共和国城乡规划法》《四川省城乡规划条例》以及其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_adfa622165bf_54 (e : Evidence) :
    review check_adfa622165bf_54 e = .refer ↔ directs check_adfa622165bf_54 e :=
  refer_iff check_adfa622165bf_54 e
example : tests check_adfa622165bf_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第四十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5ab7482024a3_41 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5ab7482024a3_41 (e : Evidence) :
    review check_5ab7482024a3_41 e = .refer ↔ directs check_5ab7482024a3_41 e :=
  refer_iff check_5ab7482024a3_41 e
example : tests check_5ab7482024a3_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
