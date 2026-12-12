import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_512b1c21eed5_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_512b1c21eed5_31 (e : Evidence) :
    review check_512b1c21eed5_31 e = .refer ↔ directs check_512b1c21eed5_31 e :=
  refer_iff check_512b1c21eed5_31 e
example : tests check_512b1c21eed5_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第三十六条（节选）　违反本条例规定的其他违法行为，有关法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_45ea263bbe27_36 : Rule := ⟨"违反本条例规定的其他违法行为，", "有关法律法规", "有处罚规定", .penalty⟩
theorem rule_45ea263bbe27_36 (e : Evidence) :
    review check_45ea263bbe27_36 e = .refer ↔ directs check_45ea263bbe27_36 e :=
  refer_iff check_45ea263bbe27_36 e
example : tests check_45ea263bbe27_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_8fba0bbacc4f_41 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_8fba0bbacc4f_41 (e : Evidence) :
    review check_8fba0bbacc4f_41 e = .refer ↔ directs check_8fba0bbacc4f_41 e :=
  refer_iff check_8fba0bbacc4f_41 e
example : tests check_8fba0bbacc4f_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_6e353f3c5383_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_6e353f3c5383_31 (e : Evidence) :
    review check_6e353f3c5383_31 e = .refer ↔ directs check_6e353f3c5383_31 e :=
  refer_iff check_6e353f3c5383_31 e
example : tests check_6e353f3c5383_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第二条（节选）　红色文化遗存中涉及的有关文物、档案、烈士纪念设施、历史建筑、遗址遗迹等，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_450d4ff73c7e_2 : Rule := ⟨"红色文化遗存中涉及的有关文物、档案、烈士纪念设施、历史建筑、遗址遗迹等，", "法律、法规", "已有规定", .existing⟩
theorem rule_450d4ff73c7e_2 (e : Evidence) :
    review check_450d4ff73c7e_2 e = .refer ↔ directs check_450d4ff73c7e_2 e :=
  refer_iff check_450d4ff73c7e_2 e
example : tests check_450d4ff73c7e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
