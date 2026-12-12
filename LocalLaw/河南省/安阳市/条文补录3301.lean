import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十一条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1854fdbb75aa_31 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_1854fdbb75aa_31 (e : Evidence) :
    review check_1854fdbb75aa_31 e = .refer ↔ directs check_1854fdbb75aa_31 e :=
  refer_iff check_1854fdbb75aa_31 e
example : tests check_1854fdbb75aa_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第二十二条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fb2c2dd231f7_22 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_fb2c2dd231f7_22 (e : Evidence) :
    review check_fb2c2dd231f7_22 e = .refer ↔ directs check_fb2c2dd231f7_22 e :=
  refer_iff check_fb2c2dd231f7_22 e
example : tests check_fb2c2dd231f7_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第四十二条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_69e1f0ff1adc_42 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_69e1f0ff1adc_42 (e : Evidence) :
    review check_69e1f0ff1adc_42 e = .refer ↔ directs check_69e1f0ff1adc_42 e :=
  refer_iff check_69e1f0ff1adc_42 e
example : tests check_69e1f0ff1adc_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第二十五条（节选）　违反本条例规定的行为，其他法律、法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_72fe52c6eb0c_25 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "有法律责任规定", .liability⟩
theorem rule_72fe52c6eb0c_25 (e : Evidence) :
    review check_72fe52c6eb0c_25 e = .refer ↔ directs check_72fe52c6eb0c_25 e :=
  refer_iff check_72fe52c6eb0c_25 e
example : tests check_72fe52c6eb0c_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b7491f1d1ecf_29 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_b7491f1d1ecf_29 (e : Evidence) :
    review check_b7491f1d1ecf_29 e = .refer ↔ directs check_b7491f1d1ecf_29 e :=
  refer_iff check_b7491f1d1ecf_29 e
example : tests check_b7491f1d1ecf_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
