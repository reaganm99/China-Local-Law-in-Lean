import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第三十八条（节选）　其他违反大气污染防治的行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_63f46cd41419_38 : Rule := ⟨"其他违反大气污染防治的行为，", "法律法规", "已有规定", .existing⟩
theorem rule_63f46cd41419_38 (e : Evidence) :
    review check_63f46cd41419_38 e = .refer ↔ directs check_63f46cd41419_38 e :=
  refer_iff check_63f46cd41419_38 e
example : tests check_63f46cd41419_38 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三十四条（节选）　其他违反建筑垃圾管理的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_06ea1a0f2454_34 : Rule := ⟨"其他违反建筑垃圾管理的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_06ea1a0f2454_34 (e : Evidence) :
    review check_06ea1a0f2454_34 e = .refer ↔ directs check_06ea1a0f2454_34 e :=
  refer_iff check_06ea1a0f2454_34 e
example : tests check_06ea1a0f2454_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_643663e2c9d1_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_643663e2c9d1_26 (e : Evidence) :
    review check_643663e2c9d1_26 e = .refer ↔ directs check_643663e2c9d1_26 e :=
  refer_iff check_643663e2c9d1_26 e
example : tests check_643663e2c9d1_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第三十六条（节选）　其他违反生活垃圾管理的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cbaa54626751_36 : Rule := ⟨"其他违反生活垃圾管理的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_cbaa54626751_36 (e : Evidence) :
    review check_cbaa54626751_36 e = .refer ↔ directs check_cbaa54626751_36 e :=
  refer_iff check_cbaa54626751_36 e
example : tests check_cbaa54626751_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第二十二条（节选）　其他违反饮用水水源保护的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2b80cc9487a2_22 : Rule := ⟨"其他违反饮用水水源保护的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_2b80cc9487a2_22 (e : Evidence) :
    review check_2b80cc9487a2_22 e = .refer ↔ directs check_2b80cc9487a2_22 e :=
  refer_iff check_2b80cc9487a2_22 e
example : tests check_2b80cc9487a2_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
