import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_6e1c84881818_59 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_6e1c84881818_59 (e : Evidence) :
    review check_6e1c84881818_59 e = .refer ↔ directs check_6e1c84881818_59 e :=
  refer_iff check_6e1c84881818_59 e
example : tests check_6e1c84881818_59 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_38e1a8e9af7a_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_38e1a8e9af7a_6 (e : Evidence) :
    review check_38e1a8e9af7a_6 e = .refer ↔ directs check_38e1a8e9af7a_6 e :=
  refer_iff check_38e1a8e9af7a_6 e
example : tests check_38e1a8e9af7a_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_cdf153830a86_27 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_cdf153830a86_27 (e : Evidence) :
    review check_cdf153830a86_27 e = .refer ↔ directs check_cdf153830a86_27 e :=
  refer_iff check_cdf153830a86_27 e
example : tests check_cdf153830a86_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二条（节选）　汉江流域内自然保护区、湿地、饮用水水源保护区等重点区域的水质保护，法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_119ab8d99c60_2 : Rule := ⟨"汉江流域内自然保护区、湿地、饮用水水源保护区等重点区域的水质保护，", "法律法规", "有规定", .existing⟩
theorem rule_119ab8d99c60_2 (e : Evidence) :
    review check_119ab8d99c60_2 e = .refer ↔ directs check_119ab8d99c60_2 e :=
  refer_iff check_119ab8d99c60_2 e
example : tests check_119ab8d99c60_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第五十三条（节选）　违反本条例的其他破坏、污染汉江流域水质的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_119ab8d99c60_53 : Rule := ⟨"违反本条例的其他破坏、污染汉江流域水质的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_119ab8d99c60_53 (e : Evidence) :
    review check_119ab8d99c60_53 e = .refer ↔ directs check_119ab8d99c60_53 e :=
  refer_iff check_119ab8d99c60_53 e
example : tests check_119ab8d99c60_53 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十六条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_9d6f774e93e3_26 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_9d6f774e93e3_26 (e : Evidence) :
    review check_9d6f774e93e3_26 e = .refer ↔ directs check_9d6f774e93e3_26 e :=
  refer_iff check_9d6f774e93e3_26 e
example : tests check_9d6f774e93e3_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第二十三条（节选）　违反本条例规定的禁止行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_eba5f5834ae0_23 : Rule := ⟨"违反本条例规定的禁止行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_eba5f5834ae0_23 (e : Evidence) :
    review check_eba5f5834ae0_23 e = .refer ↔ directs check_eba5f5834ae0_23 e :=
  refer_iff check_eba5f5834ae0_23 e
example : tests check_eba5f5834ae0_23 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b990a0f55b61_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_b990a0f55b61_31 (e : Evidence) :
    review check_b990a0f55b61_31 e = .refer ↔ directs check_b990a0f55b61_31 e :=
  refer_iff check_b990a0f55b61_31 e
example : tests check_b990a0f55b61_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
