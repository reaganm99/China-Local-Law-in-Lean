import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_ea2533851d58_66 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_ea2533851d58_66 (e : Evidence) :
    review check_ea2533851d58_66 e = .refer ↔ directs check_ea2533851d58_66 e :=
  refer_iff check_ea2533851d58_66 e
example : tests check_ea2533851d58_66 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十八条（节选）　法律、法规对禁止开采地下水另有规定的，从其规定。
另有规定转致核对
-/
def check_85f4f6db0340_18 : Rule := ⟨"", "法律、法规对禁止开采地下水", "另有规定", .alternative⟩
theorem rule_85f4f6db0340_18 (e : Evidence) :
    review check_85f4f6db0340_18 e = .refer ↔ directs check_85f4f6db0340_18 e :=
  refer_iff check_85f4f6db0340_18 e
example : tests check_85f4f6db0340_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_85f4f6db0340_40 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_85f4f6db0340_40 (e : Evidence) :
    review check_85f4f6db0340_40 e = .refer ↔ directs check_85f4f6db0340_40 e :=
  refer_iff check_85f4f6db0340_40 e
example : tests check_85f4f6db0340_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第二十三条（节选）　违反本条例规定的行为，有关法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fc2b1d646032_23 : Rule := ⟨"违反本条例规定的行为，", "有关法律法规", "已有法律责任规定", .liability⟩
theorem rule_fc2b1d646032_23 (e : Evidence) :
    review check_fc2b1d646032_23 e = .refer ↔ directs check_fc2b1d646032_23 e :=
  refer_iff check_fc2b1d646032_23 e
example : tests check_fc2b1d646032_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_0470e0d492b7_36 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_0470e0d492b7_36 (e : Evidence) :
    review check_0470e0d492b7_36 e = .refer ↔ directs check_0470e0d492b7_36 e :=
  refer_iff check_0470e0d492b7_36 e
example : tests check_0470e0d492b7_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_ca88c5c4a100_38 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_ca88c5c4a100_38 (e : Evidence) :
    review check_ca88c5c4a100_38 e = .refer ↔ directs check_ca88c5c4a100_38 e :=
  refer_iff check_ca88c5c4a100_38 e
example : tests check_ca88c5c4a100_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_493a620375db_37 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_493a620375db_37 (e : Evidence) :
    review check_493a620375db_37 e = .refer ↔ directs check_493a620375db_37 e :=
  refer_iff check_493a620375db_37 e
example : tests check_493a620375db_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_12ed4f91317e_18 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_12ed4f91317e_18 (e : Evidence) :
    review check_12ed4f91317e_18 e = .refer ↔ directs check_12ed4f91317e_18 e :=
  refer_iff check_12ed4f91317e_18 e
example : tests check_12ed4f91317e_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
