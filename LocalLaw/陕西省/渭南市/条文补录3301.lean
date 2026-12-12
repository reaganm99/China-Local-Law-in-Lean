import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_c2820e8b8453_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_c2820e8b8453_7 (e : Evidence) :
    review check_c2820e8b8453_7 e = .refer ↔ directs check_c2820e8b8453_7 e :=
  refer_iff check_c2820e8b8453_7 e
example : tests check_c2820e8b8453_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b8fd2ca845e3_43 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b8fd2ca845e3_43 (e : Evidence) :
    review check_b8fd2ca845e3_43 e = .refer ↔ directs check_b8fd2ca845e3_43 e :=
  refer_iff check_b8fd2ca845e3_43 e
example : tests check_b8fd2ca845e3_43 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_8e637a517c4f_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_8e637a517c4f_27 (e : Evidence) :
    review check_8e637a517c4f_27 e = .refer ↔ directs check_8e637a517c4f_27 e :=
  refer_iff check_8e637a517c4f_27 e
example : tests check_8e637a517c4f_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第十八条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_f964e7431002_18 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_f964e7431002_18 (e : Evidence) :
    review check_f964e7431002_18 e = .refer ↔ directs check_f964e7431002_18 e :=
  refer_iff check_f964e7431002_18 e
example : tests check_f964e7431002_18 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fa2fa2b150d9_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_fa2fa2b150d9_30 (e : Evidence) :
    review check_fa2fa2b150d9_30 e = .refer ↔ directs check_fa2fa2b150d9_30 e :=
  refer_iff check_fa2fa2b150d9_30 e
example : tests check_fa2fa2b150d9_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十八条（节选）　违反本条例规定的行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_a51a1a7c7a97_18 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_a51a1a7c7a97_18 (e : Evidence) :
    review check_a51a1a7c7a97_18 e = .refer ↔ directs check_a51a1a7c7a97_18 e :=
  refer_iff check_a51a1a7c7a97_18 e
example : tests check_a51a1a7c7a97_18 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_96824477e22c_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_96824477e22c_26 (e : Evidence) :
    review check_96824477e22c_26 e = .refer ↔ directs check_96824477e22c_26 e :=
  refer_iff check_96824477e22c_26 e
example : tests check_96824477e22c_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
