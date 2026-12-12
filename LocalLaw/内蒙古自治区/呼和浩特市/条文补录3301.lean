import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第二十二条（节选）　违反本条例规定的行为，《中华人民共和国城乡规划法》《中华人民共和国水法》等相关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_40258fe1ead0_22 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国城乡规划法》《中华人民共和国水法》等相关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_40258fe1ead0_22 (e : Evidence) :
    review check_40258fe1ead0_22 e = .refer ↔ directs check_40258fe1ead0_22 e :=
  refer_iff check_40258fe1ead0_22 e
example : tests check_40258fe1ead0_22 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四十八条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_09efb66b2d87_48 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_09efb66b2d87_48 (e : Evidence) :
    review check_09efb66b2d87_48 e = .refer ↔ directs check_09efb66b2d87_48 e :=
  refer_iff check_09efb66b2d87_48 e
example : tests check_09efb66b2d87_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十五条（节选）　违反本条例规定的行为，《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》等法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_36fb88c595ba_25 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》等法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_36fb88c595ba_25 (e : Evidence) :
    review check_36fb88c595ba_25 e = .refer ↔ directs check_36fb88c595ba_25 e :=
  refer_iff check_36fb88c595ba_25 e
example : tests check_36fb88c595ba_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第九条（节选）　法律、行政法规对地名命名规则另有规定的，从其规定。
另有规定转致核对
-/
def check_9eac690d36ba_9 : Rule := ⟨"", "法律、行政法规对地名命名规则", "另有规定", .alternative⟩
theorem rule_9eac690d36ba_9 (e : Evidence) :
    review check_9eac690d36ba_9 e = .refer ↔ directs check_9eac690d36ba_9 e :=
  refer_iff check_9eac690d36ba_9 e
example : tests check_9eac690d36ba_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_56ef24c27cfe_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_56ef24c27cfe_42 (e : Evidence) :
    review check_56ef24c27cfe_42 e = .refer ↔ directs check_56ef24c27cfe_42 e :=
  refer_iff check_56ef24c27cfe_42 e
example : tests check_56ef24c27cfe_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十五条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_8b736f9ce5ff_25 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_8b736f9ce5ff_25 (e : Evidence) :
    review check_8b736f9ce5ff_25 e = .refer ↔ directs check_8b736f9ce5ff_25 e :=
  refer_iff check_8b736f9ce5ff_25 e
example : tests check_8b736f9ce5ff_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第三十条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_ccca55c5d98f_30 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_ccca55c5d98f_30 (e : Evidence) :
    review check_ccca55c5d98f_30 e = .refer ↔ directs check_ccca55c5d98f_30 e :=
  refer_iff check_ccca55c5d98f_30 e
example : tests check_ccca55c5d98f_30 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第三十七条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_36f1bc958b6e_37 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_36f1bc958b6e_37 (e : Evidence) :
    review check_36f1bc958b6e_37 e = .refer ↔ directs check_36f1bc958b6e_37 e :=
  refer_iff check_36f1bc958b6e_37 e
example : tests check_36f1bc958b6e_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第三十五条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_31938b23826a_35 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_31938b23826a_35 (e : Evidence) :
    review check_31938b23826a_35 e = .refer ↔ directs check_31938b23826a_35 e :=
  refer_iff check_31938b23826a_35 e
example : tests check_31938b23826a_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五十三条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_88d370355f8e_53 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_88d370355f8e_53 (e : Evidence) :
    review check_88d370355f8e_53 e = .refer ↔ directs check_88d370355f8e_53 e :=
  refer_iff check_88d370355f8e_53 e
example : tests check_88d370355f8e_53 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第六十条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_926fa9078f70_60 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_926fa9078f70_60 (e : Evidence) :
    review check_926fa9078f70_60 e = .refer ↔ directs check_926fa9078f70_60 e :=
  refer_iff check_926fa9078f70_60 e
example : tests check_926fa9078f70_60 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十八条（节选）　违反本条例规定，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_c3a324e72b22_28 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_c3a324e72b22_28 (e : Evidence) :
    review check_c3a324e72b22_28 e = .refer ↔ directs check_c3a324e72b22_28 e :=
  refer_iff check_c3a324e72b22_28 e
example : tests check_c3a324e72b22_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
