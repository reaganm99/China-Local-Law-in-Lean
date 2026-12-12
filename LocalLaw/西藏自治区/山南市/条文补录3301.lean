import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1e7beb315855_39 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1e7beb315855_39 (e : Evidence) :
    review check_1e7beb315855_39 e = .refer ↔ directs check_1e7beb315855_39 e :=
  refer_iff check_1e7beb315855_39 e
example : tests check_1e7beb315855_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第三十四条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_7e072be06668_34 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_7e072be06668_34 (e : Evidence) :
    review check_7e072be06668_34 e = .refer ↔ directs check_7e072be06668_34 e :=
  refer_iff check_7e072be06668_34 e
example : tests check_7e072be06668_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第二条（节选）　涉及自然保护区、自然公园、风景名胜区内沙棘林的保护和管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_3a5d26d120e7_2 : Rule := ⟨"涉及自然保护区、自然公园、风景名胜区内沙棘林的保护和管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_3a5d26d120e7_2 (e : Evidence) :
    review check_3a5d26d120e7_2 e = .refer ↔ directs check_3a5d26d120e7_2 e :=
  refer_iff check_3a5d26d120e7_2 e
example : tests check_3a5d26d120e7_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_c9885e79679d_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_c9885e79679d_4 (e : Evidence) :
    review check_c9885e79679d_4 e = .refer ↔ directs check_c9885e79679d_4 e :=
  refer_iff check_c9885e79679d_4 e
example : tests check_c9885e79679d_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十七条（节选）　违反本条例有关规定，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5b6f965d9a34_37 : Rule := ⟨"违反本条例有关规定，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_5b6f965d9a34_37 (e : Evidence) :
    review check_5b6f965d9a34_37 e = .refer ↔ directs check_5b6f965d9a34_37 e :=
  refer_iff check_5b6f965d9a34_37 e
example : tests check_5b6f965d9a34_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第三十七条（节选）　羊卓雍错保护范围涉及西藏雅鲁藏布江中游河谷黑颈鹤国家级自然保护区（山南片区）区域的管理，《中华人民共和国自然保护区条例》已有规定的，从其规定。
已有规定转致核对
-/
def check_0a781e34c219_37 : Rule := ⟨"羊卓雍错保护范围涉及西藏雅鲁藏布江中游河谷黑颈鹤国家级自然保护区（山南片区）区域的管理，", "《中华人民共和国自然保护区条例》", "已有规定", .existing⟩
theorem rule_0a781e34c219_37 (e : Evidence) :
    review check_0a781e34c219_37 e = .refer ↔ directs check_0a781e34c219_37 e :=
  refer_iff check_0a781e34c219_37 e
example : tests check_0a781e34c219_37 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_aa2f5b14d9e3_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_aa2f5b14d9e3_29 (e : Evidence) :
    review check_aa2f5b14d9e3_29 e = .refer ↔ directs check_aa2f5b14d9e3_29 e :=
  refer_iff check_aa2f5b14d9e3_29 e
example : tests check_aa2f5b14d9e3_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
