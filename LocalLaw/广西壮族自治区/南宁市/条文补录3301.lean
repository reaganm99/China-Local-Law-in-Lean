import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三条（节选）　法律、法规对风景名胜区、自然保护区、湿地公园、森林公园等的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_53f630ee850d_3 : Rule := ⟨"", "法律、法规对风景名胜区、自然保护区、湿地公园、森林公园等的管理", "另有规定", .alternative⟩
theorem rule_53f630ee850d_3 (e : Evidence) :
    review check_53f630ee850d_3 e = .refer ↔ directs check_53f630ee850d_3 e :=
  refer_iff check_53f630ee850d_3 e
example : tests check_53f630ee850d_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第三条（节选）　法律、法规对宾阳炮龙文化保护对象中文物、非物质文化遗产已有规定的，从其规定。
已有规定转致核对
-/
def check_b451cc6968c0_3 : Rule := ⟨"", "法律、法规对宾阳炮龙文化保护对象中文物、非物质文化遗产", "已有规定", .existing⟩
theorem rule_b451cc6968c0_3 (e : Evidence) :
    review check_b451cc6968c0_3 e = .refer ↔ directs check_b451cc6968c0_3 e :=
  refer_iff check_b451cc6968c0_3 e
example : tests check_b451cc6968c0_3 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第二十八条（节选）　国家法律、行政法规和广西壮族自治区地方性法规对殡葬管理另有规定的，从其规定。
另有规定转致核对
-/
def check_cb2c1575f409_28 : Rule := ⟨"", "国家法律、行政法规和广西壮族自治区地方性法规对殡葬管理", "另有规定", .alternative⟩
theorem rule_cb2c1575f409_28 (e : Evidence) :
    review check_cb2c1575f409_28 e = .refer ↔ directs check_cb2c1575f409_28 e :=
  refer_iff check_cb2c1575f409_28 e
example : tests check_cb2c1575f409_28 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第十七条（节选）　违反本规定的违法行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_18dd069506f0_17 : Rule := ⟨"违反本规定的违法行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_18dd069506f0_17 (e : Evidence) :
    review check_18dd069506f0_17 e = .refer ↔ directs check_18dd069506f0_17 e :=
  refer_iff check_18dd069506f0_17 e
example : tests check_18dd069506f0_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
