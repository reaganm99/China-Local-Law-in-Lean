import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_16ae6e7e3757_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_16ae6e7e3757_23 (e : Evidence) :
    review check_16ae6e7e3757_23 e = .refer ↔ directs check_16ae6e7e3757_23 e :=
  refer_iff check_16ae6e7e3757_23 e
example : tests check_16ae6e7e3757_23 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第三十六条（节选）　违反本办法规定，法律法规有明确规定的，从其规定。
已有规定转致核对
-/
def check_f63c41f8068a_36 : Rule := ⟨"违反本办法规定，", "法律法规", "有明确规定", .existing⟩
theorem rule_f63c41f8068a_36 (e : Evidence) :
    review check_f63c41f8068a_36 e = .refer ↔ directs check_f63c41f8068a_36 e :=
  refer_iff check_f63c41f8068a_36 e
example : tests check_f63c41f8068a_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二条（节选）　法律、法规对城镇再生水利用管理已有规定的，从其规定。
已有规定转致核对
-/
def check_fb37517ae2c8_2 : Rule := ⟨"", "法律、法规对城镇再生水利用管理", "已有规定", .existing⟩
theorem rule_fb37517ae2c8_2 (e : Evidence) :
    review check_fb37517ae2c8_2 e = .refer ↔ directs check_fb37517ae2c8_2 e :=
  refer_iff check_fb37517ae2c8_2 e
example : tests check_fb37517ae2c8_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第三十四条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_375f46d7720c_34 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_375f46d7720c_34 (e : Evidence) :
    review check_375f46d7720c_34 e = .refer ↔ directs check_375f46d7720c_34 e :=
  refer_iff check_375f46d7720c_34 e
example : tests check_375f46d7720c_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e01d2490cd33_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_e01d2490cd33_31 (e : Evidence) :
    review check_e01d2490cd33_31 e = .refer ↔ directs check_e01d2490cd33_31 e :=
  refer_iff check_e01d2490cd33_31 e
example : tests check_e01d2490cd33_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
