import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第二十一条（节选）　违反本条例规定的其他行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_436f31576348_21 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_436f31576348_21 (e : Evidence) :
    review check_436f31576348_21 e = .refer ↔ directs check_436f31576348_21 e :=
  refer_iff check_436f31576348_21 e
example : tests check_436f31576348_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_331a29eef70e_26 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_331a29eef70e_26 (e : Evidence) :
    review check_331a29eef70e_26 e = .refer ↔ directs check_331a29eef70e_26 e :=
  refer_iff check_331a29eef70e_26 e
example : tests check_331a29eef70e_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第二十一条（节选）　违反本条例规定的行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_da10778a139f_21 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_da10778a139f_21 (e : Evidence) :
    review check_da10778a139f_21 e = .refer ↔ directs check_da10778a139f_21 e :=
  refer_iff check_da10778a139f_21 e
example : tests check_da10778a139f_21 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_441ce5c388cc_33 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_441ce5c388cc_33 (e : Evidence) :
    review check_441ce5c388cc_33 e = .refer ↔ directs check_441ce5c388cc_33 e :=
  refer_iff check_441ce5c388cc_33 e
example : tests check_441ce5c388cc_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第二十八条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7594c013bc0d_28 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_7594c013bc0d_28 (e : Evidence) :
    review check_7594c013bc0d_28 e = .refer ↔ directs check_7594c013bc0d_28 e :=
  refer_iff check_7594c013bc0d_28 e
example : tests check_7594c013bc0d_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
