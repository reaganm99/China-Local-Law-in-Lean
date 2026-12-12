import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_493a3e7989c6_49 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_493a3e7989c6_49 (e : Evidence) :
    review check_493a3e7989c6_49 e = .refer ↔ directs check_493a3e7989c6_49 e :=
  refer_iff check_493a3e7989c6_49 e
example : tests check_493a3e7989c6_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第四十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2f28138581ab_43 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_2f28138581ab_43 (e : Evidence) :
    review check_2f28138581ab_43 e = .refer ↔ directs check_2f28138581ab_43 e :=
  refer_iff check_2f28138581ab_43 e
example : tests check_2f28138581ab_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第二条（节选）　法律法规对孝文化资源中的文物、非物质文化遗产等有规定的，从其规定。
已有规定转致核对
-/
def check_14dd5fec70dc_2 : Rule := ⟨"", "法律法规对孝文化资源中的文物、非物质文化遗产等", "有规定", .existing⟩
theorem rule_14dd5fec70dc_2 (e : Evidence) :
    review check_14dd5fec70dc_2 e = .refer ↔ directs check_14dd5fec70dc_2 e :=
  refer_iff check_14dd5fec70dc_2 e
example : tests check_14dd5fec70dc_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第二十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_14dd5fec70dc_21 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_14dd5fec70dc_21 (e : Evidence) :
    review check_14dd5fec70dc_21 e = .refer ↔ directs check_14dd5fec70dc_21 e :=
  refer_iff check_14dd5fec70dc_21 e
example : tests check_14dd5fec70dc_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第二十四条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6807aac419f3_24 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_6807aac419f3_24 (e : Evidence) :
    review check_6807aac419f3_24 e = .refer ↔ directs check_6807aac419f3_24 e :=
  refer_iff check_6807aac419f3_24 e
example : tests check_6807aac419f3_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
