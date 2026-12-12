import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第七条（节选）　法律对设区的市制定法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_e2c60e2ae236_7 : Rule := ⟨"", "法律对设区的市制定法规的事项", "另有规定", .alternative⟩
theorem rule_e2c60e2ae236_7 (e : Evidence) :
    review check_e2c60e2ae236_7 e = .refer ↔ directs check_e2c60e2ae236_7 e :=
  refer_iff check_e2c60e2ae236_7 e
example : tests check_e2c60e2ae236_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第三十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_1e8ce9ade0f5_38 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_1e8ce9ade0f5_38 (e : Evidence) :
    review check_1e8ce9ade0f5_38 e = .refer ↔ directs check_1e8ce9ade0f5_38 e :=
  refer_iff check_1e8ce9ade0f5_38 e
example : tests check_1e8ce9ade0f5_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_1d395759dc42_28 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_1d395759dc42_28 (e : Evidence) :
    review check_1d395759dc42_28 e = .refer ↔ directs check_1d395759dc42_28 e :=
  refer_iff check_1d395759dc42_28 e
example : tests check_1d395759dc42_28 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二条（节选）　法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_a8a6ce332521_2 : Rule := ⟨"", "法律法规", "有规定", .existing⟩
theorem rule_a8a6ce332521_2 (e : Evidence) :
    review check_a8a6ce332521_2 e = .refer ↔ directs check_a8a6ce332521_2 e :=
  refer_iff check_a8a6ce332521_2 e
example : tests check_a8a6ce332521_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第四十八条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_750efd66a66d_48 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_750efd66a66d_48 (e : Evidence) :
    review check_750efd66a66d_48 e = .refer ↔ directs check_750efd66a66d_48 e :=
  refer_iff check_750efd66a66d_48 e
example : tests check_750efd66a66d_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第四十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_fadb820f5d6d_49 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_fadb820f5d6d_49 (e : Evidence) :
    review check_fadb820f5d6d_49 e = .refer ↔ directs check_fadb820f5d6d_49 e :=
  refer_iff check_fadb820f5d6d_49 e
example : tests check_fadb820f5d6d_49 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第三十条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_d9457914818a_30 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_d9457914818a_30 (e : Evidence) :
    review check_d9457914818a_30 e = .refer ↔ directs check_d9457914818a_30 e :=
  refer_iff check_d9457914818a_30 e
example : tests check_d9457914818a_30 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十九条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_a89886fb643f_29 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_a89886fb643f_29 (e : Evidence) :
    review check_a89886fb643f_29 e = .refer ↔ directs check_a89886fb643f_29 e :=
  refer_iff check_a89886fb643f_29 e
example : tests check_a89886fb643f_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第二十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_d9d13e4a2565_21 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_d9d13e4a2565_21 (e : Evidence) :
    review check_d9d13e4a2565_21 e = .refer ↔ directs check_d9d13e4a2565_21 e :=
  refer_iff check_d9d13e4a2565_21 e
example : tests check_d9d13e4a2565_21 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第五十条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_4f9ed77475b2_50 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_4f9ed77475b2_50 (e : Evidence) :
    review check_4f9ed77475b2_50 e = .refer ↔ directs check_4f9ed77475b2_50 e :=
  refer_iff check_4f9ed77475b2_50 e
example : tests check_4f9ed77475b2_50 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
