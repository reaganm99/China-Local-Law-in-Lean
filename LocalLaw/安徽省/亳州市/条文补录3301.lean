import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第四十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_58af7047817d_40 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_58af7047817d_40 (e : Evidence) :
    review check_58af7047817d_40 e = .refer ↔ directs check_58af7047817d_40 e :=
  refer_iff check_58af7047817d_40 e
example : tests check_58af7047817d_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《亳州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507619810e4
原文节选
第四十条（节选）　违反本条例规定的行为，有关法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_ba2e2f132241_40 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "另有规定", .alternative⟩
theorem rule_ba2e2f132241_40 (e : Evidence) :
    review check_ba2e2f132241_40 e = .refer ↔ directs check_ba2e2f132241_40 e :=
  refer_iff check_ba2e2f132241_40 e
example : tests check_ba2e2f132241_40 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第三十一条（节选）　违反本条例规定的行为，有关法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_cf94f0279985_31 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "另有处罚规定", .penalty⟩
theorem rule_cf94f0279985_31 (e : Evidence) :
    review check_cf94f0279985_31 e = .refer ↔ directs check_cf94f0279985_31 e :=
  refer_iff check_cf94f0279985_31 e
example : tests check_cf94f0279985_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第二十六条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6f4199595f01_26 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_6f4199595f01_26 (e : Evidence) :
    review check_6f4199595f01_26 e = .refer ↔ directs check_6f4199595f01_26 e :=
  refer_iff check_6f4199595f01_26 e
example : tests check_6f4199595f01_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
