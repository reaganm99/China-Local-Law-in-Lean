import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第六十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7b43cc60864e_62 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7b43cc60864e_62 (e : Evidence) :
    review check_7b43cc60864e_62 e = .refer ↔ directs check_7b43cc60864e_62 e :=
  refer_iff check_7b43cc60864e_62 e
example : tests check_7b43cc60864e_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十一条（节选）　违反本规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f4ed72f05a64_21 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_f4ed72f05a64_21 (e : Evidence) :
    review check_f4ed72f05a64_21 e = .refer ↔ directs check_f4ed72f05a64_21 e :=
  refer_iff check_f4ed72f05a64_21 e
example : tests check_f4ed72f05a64_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2a1923a44b40_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_2a1923a44b40_26 (e : Evidence) :
    review check_2a1923a44b40_26 e = .refer ↔ directs check_2a1923a44b40_26 e :=
  refer_iff check_2a1923a44b40_26 e
example : tests check_2a1923a44b40_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第四十二条（节选）　违反本办法规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_39f63e2f1184_42 : Rule := ⟨"违反本办法规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_39f63e2f1184_42 (e : Evidence) :
    review check_39f63e2f1184_42 e = .refer ↔ directs check_39f63e2f1184_42 e :=
  refer_iff check_39f63e2f1184_42 e
example : tests check_39f63e2f1184_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十八条（节选）　违反本规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_64e94754a8af_18 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_64e94754a8af_18 (e : Evidence) :
    review check_64e94754a8af_18 e = .refer ↔ directs check_64e94754a8af_18 e :=
  refer_iff check_64e94754a8af_18 e
example : tests check_64e94754a8af_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第五十四条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_f7489d76a3d3_54 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_f7489d76a3d3_54 (e : Evidence) :
    review check_f7489d76a3d3_54 e = .refer ↔ directs check_f7489d76a3d3_54 e :=
  refer_iff check_f7489d76a3d3_54 e
example : tests check_f7489d76a3d3_54 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
