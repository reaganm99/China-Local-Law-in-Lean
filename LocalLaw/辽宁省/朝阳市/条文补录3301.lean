import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二条（节选）　法律法规对文物、非物质文化遗产、古树名木等的保护和管理另有规定的，从其规定。
另有规定转致核对
-/
def check_5a7a2972cd09_2 : Rule := ⟨"", "法律法规对文物、非物质文化遗产、古树名木等的保护和管理", "另有规定", .alternative⟩
theorem rule_5a7a2972cd09_2 (e : Evidence) :
    review check_5a7a2972cd09_2 e = .refer ↔ directs check_5a7a2972cd09_2 e :=
  refer_iff check_5a7a2972cd09_2 e
example : tests check_5a7a2972cd09_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十条（节选）　保护对象的认定、申报等工作，法律法规已经作出规定的，从其规定。
已有规定转致核对
-/
def check_5a7a2972cd09_10 : Rule := ⟨"保护对象的认定、申报等工作，", "法律法规", "已经作出规定", .existing⟩
theorem rule_5a7a2972cd09_10 (e : Evidence) :
    review check_5a7a2972cd09_10 e = .refer ↔ directs check_5a7a2972cd09_10 e :=
  refer_iff check_5a7a2972cd09_10 e
example : tests check_5a7a2972cd09_10 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5a7a2972cd09_36 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_5a7a2972cd09_36 (e : Evidence) :
    review check_5a7a2972cd09_36 e = .refer ↔ directs check_5a7a2972cd09_36 e :=
  refer_iff check_5a7a2972cd09_36 e
example : tests check_5a7a2972cd09_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第四十条（节选）　对违反本条例的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_61d3247671f5_40 : Rule := ⟨"对违反本条例的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_61d3247671f5_40 (e : Evidence) :
    review check_61d3247671f5_40 e = .refer ↔ directs check_61d3247671f5_40 e :=
  refer_iff check_61d3247671f5_40 e
example : tests check_61d3247671f5_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第十九条（节选）　违反城市绿化管理规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_b64c880e607e_19 : Rule := ⟨"违反城市绿化管理规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_b64c880e607e_19 (e : Evidence) :
    review check_b64c880e607e_19 e = .refer ↔ directs check_b64c880e607e_19 e :=
  refer_iff check_b64c880e607e_19 e
example : tests check_b64c880e607e_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
