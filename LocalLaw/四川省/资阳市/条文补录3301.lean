import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十五条（节选）　违反本条例规定的行为，其他法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a770aac2e55d_25 : Rule := ⟨"违反本条例规定的行为，", "其他法律法规", "已规定法律责任", .liability⟩
theorem rule_a770aac2e55d_25 (e : Evidence) :
    review check_a770aac2e55d_25 e = .refer ↔ directs check_a770aac2e55d_25 e :=
  refer_iff check_a770aac2e55d_25 e
example : tests check_a770aac2e55d_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_be2d2b58c510_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_be2d2b58c510_27 (e : Evidence) :
    review check_be2d2b58c510_27 e = .refer ↔ directs check_be2d2b58c510_27 e :=
  refer_iff check_be2d2b58c510_27 e
example : tests check_be2d2b58c510_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十四条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_575e05332953_54 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_575e05332953_54 (e : Evidence) :
    review check_575e05332953_54 e = .refer ↔ directs check_575e05332953_54 e :=
  refer_iff check_575e05332953_54 e
example : tests check_575e05332953_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_6ddd552e21a3_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_6ddd552e21a3_27 (e : Evidence) :
    review check_6ddd552e21a3_27 e = .refer ↔ directs check_6ddd552e21a3_27 e :=
  refer_iff check_6ddd552e21a3_27 e
example : tests check_6ddd552e21a3_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_8467c397cbfe_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_8467c397cbfe_31 (e : Evidence) :
    review check_8467c397cbfe_31 e = .refer ↔ directs check_8467c397cbfe_31 e :=
  refer_iff check_8467c397cbfe_31 e
example : tests check_8467c397cbfe_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第四十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_8a1feecfd901_47 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_8a1feecfd901_47 (e : Evidence) :
    review check_8a1feecfd901_47 e = .refer ↔ directs check_8a1feecfd901_47 e :=
  refer_iff check_8a1feecfd901_47 e
example : tests check_8a1feecfd901_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
