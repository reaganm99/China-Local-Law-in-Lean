import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十七条（节选）　违反本条例规定，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_7d8ce92a3769_17 : Rule := ⟨"违反本条例规定，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_7d8ce92a3769_17 (e : Evidence) :
    review check_7d8ce92a3769_17 e = .refer ↔ directs check_7d8ce92a3769_17 e :=
  refer_iff check_7d8ce92a3769_17 e
example : tests check_7d8ce92a3769_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《株洲市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_41bd9f400a26_26 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_41bd9f400a26_26 (e : Evidence) :
    review check_41bd9f400a26_26 e = .refer ↔ directs check_41bd9f400a26_26 e :=
  refer_iff check_41bd9f400a26_26 e
example : tests check_41bd9f400a26_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第九条（节选）　法律、法规对电力设施保护范围有规定的，从其规定；
已有规定转致核对
-/
def check_c4140f9d5dbf_9 : Rule := ⟨"", "法律、法规对电力设施保护范围", "有规定", .existing⟩
theorem rule_c4140f9d5dbf_9 (e : Evidence) :
    review check_c4140f9d5dbf_9 e = .refer ↔ directs check_c4140f9d5dbf_9 e :=
  refer_iff check_c4140f9d5dbf_9 e
example : tests check_c4140f9d5dbf_9 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
