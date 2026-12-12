import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第四十条（节选）　国家、省另有规定的，从其规定。
另有规定转致核对
-/
def check_565ba11932a5_40 : Rule := ⟨"", "国家、省", "另有规定", .alternative⟩
theorem rule_565ba11932a5_40 (e : Evidence) :
    review check_565ba11932a5_40 e = .refer ↔ directs check_565ba11932a5_40 e :=
  refer_iff check_565ba11932a5_40 e
example : tests check_565ba11932a5_40 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第二条（节选）　废弃电器电子产品的管理，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_b0306e9adc9d_2 : Rule := ⟨"废弃电器电子产品的管理，", "法律、法规", "已有规定", .existing⟩
theorem rule_b0306e9adc9d_2 (e : Evidence) :
    review check_b0306e9adc9d_2 e = .refer ↔ directs check_b0306e9adc9d_2 e :=
  refer_iff check_b0306e9adc9d_2 e
example : tests check_b0306e9adc9d_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
