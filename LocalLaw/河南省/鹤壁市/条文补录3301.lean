import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第二十三条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dae0d98ef92d_23 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_dae0d98ef92d_23 (e : Evidence) :
    review check_dae0d98ef92d_23 e = .refer ↔ directs check_dae0d98ef92d_23 e :=
  refer_iff check_dae0d98ef92d_23 e
example : tests check_dae0d98ef92d_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第二十七条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5c0c15245c16_27 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_5c0c15245c16_27 (e : Evidence) :
    review check_5c0c15245c16_27 e = .refer ↔ directs check_5c0c15245c16_27 e :=
  refer_iff check_5c0c15245c16_27 e
example : tests check_5c0c15245c16_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第二十三条（节选）　违反本条例，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dbaa281283b3_23 : Rule := ⟨"违反本条例，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_dbaa281283b3_23 (e : Evidence) :
    review check_dbaa281283b3_23 e = .refer ↔ directs check_dbaa281283b3_23 e :=
  refer_iff check_dbaa281283b3_23 e
example : tests check_dbaa281283b3_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第四十二条（节选）　违反本条例，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1b642e31db52_42 : Rule := ⟨"违反本条例，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_1b642e31db52_42 (e : Evidence) :
    review check_1b642e31db52_42 e = .refer ↔ directs check_1b642e31db52_42 e :=
  refer_iff check_1b642e31db52_42 e
example : tests check_1b642e31db52_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四十四条（节选）　违反本条例规定，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_815670e9a2aa_44 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_815670e9a2aa_44 (e : Evidence) :
    review check_815670e9a2aa_44 e = .refer ↔ directs check_815670e9a2aa_44 e :=
  refer_iff check_815670e9a2aa_44 e
example : tests check_815670e9a2aa_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第三十六条（节选）　违反本条例，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7ba15b4c85b7_36 : Rule := ⟨"违反本条例，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_7ba15b4c85b7_36 (e : Evidence) :
    review check_7ba15b4c85b7_36 e = .refer ↔ directs check_7ba15b4c85b7_36 e :=
  refer_iff check_7ba15b4c85b7_36 e
example : tests check_7ba15b4c85b7_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第三十六条（节选）　违反本条例，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a41118621cb2_36 : Rule := ⟨"违反本条例，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_a41118621cb2_36 (e : Evidence) :
    review check_a41118621cb2_36 e = .refer ↔ directs check_a41118621cb2_36 e :=
  refer_iff check_a41118621cb2_36 e
example : tests check_a41118621cb2_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第二十二条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5b8ddd52f0e3_22 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_5b8ddd52f0e3_22 (e : Evidence) :
    review check_5b8ddd52f0e3_22 e = .refer ↔ directs check_5b8ddd52f0e3_22 e :=
  refer_iff check_5b8ddd52f0e3_22 e
example : tests check_5b8ddd52f0e3_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
