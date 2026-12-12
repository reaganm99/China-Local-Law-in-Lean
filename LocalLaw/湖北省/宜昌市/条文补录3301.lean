import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_661ebb005e7d_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_661ebb005e7d_3 (e : Evidence) :
    review check_661ebb005e7d_3 e = .refer ↔ directs check_661ebb005e7d_3 e :=
  refer_iff check_661ebb005e7d_3 e
example : tests check_661ebb005e7d_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第五十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_e2d60c21cc54_51 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_e2d60c21cc54_51 (e : Evidence) :
    review check_e2d60c21cc54_51 e = .refer ↔ directs check_e2d60c21cc54_51 e :=
  refer_iff check_e2d60c21cc54_51 e
example : tests check_e2d60c21cc54_51 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第三十一条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6274aa828133_31 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_6274aa828133_31 (e : Evidence) :
    review check_6274aa828133_31 e = .refer ↔ directs check_6274aa828133_31 e :=
  refer_iff check_6274aa828133_31 e
example : tests check_6274aa828133_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第二十三条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_31de57e66cc9_23 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_31de57e66cc9_23 (e : Evidence) :
    review check_31de57e66cc9_23 e = .refer ↔ directs check_31de57e66cc9_23 e :=
  refer_iff check_31de57e66cc9_23 e
example : tests check_31de57e66cc9_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_1c53010df2f2_31 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_1c53010df2f2_31 (e : Evidence) :
    review check_1c53010df2f2_31 e = .refer ↔ directs check_1c53010df2f2_31 e :=
  refer_iff check_1c53010df2f2_31 e
example : tests check_1c53010df2f2_31 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第二十七条（节选）　违反本条例，法律、法规有规定的，从其规定。
已有规定转致核对
-/
def check_66c0ca4d7260_27 : Rule := ⟨"违反本条例，", "法律、法规", "有规定", .existing⟩
theorem rule_66c0ca4d7260_27 (e : Evidence) :
    review check_66c0ca4d7260_27 e = .refer ↔ directs check_66c0ca4d7260_27 e :=
  refer_iff check_66c0ca4d7260_27 e
example : tests check_66c0ca4d7260_27 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第三十二条（节选）　违反本条例，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_97c124674c42_32 : Rule := ⟨"违反本条例，", "法律法规", "有规定", .existing⟩
theorem rule_97c124674c42_32 (e : Evidence) :
    review check_97c124674c42_32 e = .refer ↔ directs check_97c124674c42_32 e :=
  refer_iff check_97c124674c42_32 e
example : tests check_97c124674c42_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
