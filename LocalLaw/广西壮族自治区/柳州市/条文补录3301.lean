import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fdcc39418e9d_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_fdcc39418e9d_30 (e : Evidence) :
    review check_fdcc39418e9d_30 e = .refer ↔ directs check_fdcc39418e9d_30 e :=
  refer_iff check_fdcc39418e9d_30 e
example : tests check_fdcc39418e9d_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二条（节选）　法律、法规对文物、非物质文化遗产、古树名木等保护另有规定的，从其规定。
另有规定转致核对
-/
def check_9134ee6f3886_2 : Rule := ⟨"", "法律、法规对文物、非物质文化遗产、古树名木等保护", "另有规定", .alternative⟩
theorem rule_9134ee6f3886_2 (e : Evidence) :
    review check_9134ee6f3886_2 e = .refer ↔ directs check_9134ee6f3886_2 e :=
  refer_iff check_9134ee6f3886_2 e
example : tests check_9134ee6f3886_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第五十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9134ee6f3886_50 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_9134ee6f3886_50 (e : Evidence) :
    review check_9134ee6f3886_50 e = .refer ↔ directs check_9134ee6f3886_50 e :=
  refer_iff check_9134ee6f3886_50 e
example : tests check_9134ee6f3886_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_892e1d1ea7c3_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_892e1d1ea7c3_31 (e : Evidence) :
    review check_892e1d1ea7c3_31 e = .refer ↔ directs check_892e1d1ea7c3_31 e :=
  refer_iff check_892e1d1ea7c3_31 e
example : tests check_892e1d1ea7c3_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5515cb2c5de3_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5515cb2c5de3_49 (e : Evidence) :
    review check_5515cb2c5de3_49 e = .refer ↔ directs check_5515cb2c5de3_49 e :=
  refer_iff check_5515cb2c5de3_49 e
example : tests check_5515cb2c5de3_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ced97e37df00_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_ced97e37df00_49 (e : Evidence) :
    review check_ced97e37df00_49 e = .refer ↔ directs check_ced97e37df00_49 e :=
  refer_iff check_ced97e37df00_49 e
example : tests check_ced97e37df00_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_625dff11d637_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_625dff11d637_5 (e : Evidence) :
    review check_625dff11d637_5 e = .refer ↔ directs check_625dff11d637_5 e :=
  refer_iff check_625dff11d637_5 e
example : tests check_625dff11d637_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
