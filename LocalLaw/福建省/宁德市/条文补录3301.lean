import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三十二条（节选）　违反本条例有关规定，相关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a22f20a4fa58_32 : Rule := ⟨"违反本条例有关规定，", "相关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_a22f20a4fa58_32 (e : Evidence) :
    review check_a22f20a4fa58_32 e = .refer ↔ directs check_a22f20a4fa58_32 e :=
  refer_iff check_a22f20a4fa58_32 e
example : tests check_a22f20a4fa58_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第四十二条（节选）　本条例规定的违法行为，法律、法规对其处罚已有规定的，从其规定。
处罚转致核对
-/
def check_1afae8ff2aa6_42 : Rule := ⟨"本条例规定的违法行为，", "法律、法规对其处罚", "已有规定", .penalty⟩
theorem rule_1afae8ff2aa6_42 (e : Evidence) :
    review check_1afae8ff2aa6_42 e = .refer ↔ directs check_1afae8ff2aa6_42 e :=
  refer_iff check_1afae8ff2aa6_42 e
example : tests check_1afae8ff2aa6_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第二十七条（节选）　本条例规定的违法行为，法律、法规对其法律责任已有规定的，从其规定。
责任转致核对
-/
def check_8469af3207e6_27 : Rule := ⟨"本条例规定的违法行为，", "法律、法规对其法律责任", "已有规定", .liability⟩
theorem rule_8469af3207e6_27 (e : Evidence) :
    review check_8469af3207e6_27 e = .refer ↔ directs check_8469af3207e6_27 e :=
  refer_iff check_8469af3207e6_27 e
example : tests check_8469af3207e6_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十六条（节选）　违反本条例有关规定，相关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1ba834c66766_26 : Rule := ⟨"违反本条例有关规定，", "相关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_1ba834c66766_26 (e : Evidence) :
    review check_1ba834c66766_26 e = .refer ↔ directs check_1ba834c66766_26 e :=
  refer_iff check_1ba834c66766_26 e
example : tests check_1ba834c66766_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
