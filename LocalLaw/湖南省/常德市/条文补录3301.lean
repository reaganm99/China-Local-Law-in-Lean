import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文节选
第二十二条（节选）　违反本规定禁止性行为，法律法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_cb3c27fdc79d_22 : Rule := ⟨"违反本规定禁止性行为，", "法律法规", "已经规定法律责任", .liability⟩
theorem rule_cb3c27fdc79d_22 (e : Evidence) :
    review check_cb3c27fdc79d_22 e = .refer ↔ directs check_cb3c27fdc79d_22 e :=
  refer_iff check_cb3c27fdc79d_22 e
example : tests check_cb3c27fdc79d_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规、规章已规定法律责任的，从其规定。
责任转致核对
-/
def check_4abf8979d4ce_22 : Rule := ⟨"违反本条例规定的行为，", "法律、法规、规章", "已规定法律责任", .liability⟩
theorem rule_4abf8979d4ce_22 (e : Evidence) :
    review check_4abf8979d4ce_22 e = .refer ↔ directs check_4abf8979d4ce_22 e :=
  refer_iff check_4abf8979d4ce_22 e
example : tests check_4abf8979d4ce_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第二十一条（节选）　违反本条例规定的其他行为，法律法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_721238442bfd_21 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已经规定法律责任", .liability⟩
theorem rule_721238442bfd_21 (e : Evidence) :
    review check_721238442bfd_21 e = .refer ↔ directs check_721238442bfd_21 e :=
  refer_iff check_721238442bfd_21 e
example : tests check_721238442bfd_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
