import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第二条（节选）　法律、法规已经作出规定的，从其规定。
已有规定转致核对
-/
def check_b76a7efce8a9_2 : Rule := ⟨"", "法律、法规", "已经作出规定", .existing⟩
theorem rule_b76a7efce8a9_2 (e : Evidence) :
    review check_b76a7efce8a9_2 e = .refer ↔ directs check_b76a7efce8a9_2 e :=
  refer_iff check_b76a7efce8a9_2 e
example : tests check_b76a7efce8a9_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_9a8ce6c14dde_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_9a8ce6c14dde_3 (e : Evidence) :
    review check_9a8ce6c14dde_3 e = .refer ↔ directs check_9a8ce6c14dde_3 e :=
  refer_iff check_9a8ce6c14dde_3 e
example : tests check_9a8ce6c14dde_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十八条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_9f28d338bd12_58 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_9f28d338bd12_58 (e : Evidence) :
    review check_9f28d338bd12_58 e = .refer ↔ directs check_9f28d338bd12_58 e :=
  refer_iff check_9f28d338bd12_58 e
example : tests check_9f28d338bd12_58 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第四十六条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_1a31f5ffe9b1_46 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_1a31f5ffe9b1_46 (e : Evidence) :
    review check_1a31f5ffe9b1_46 e = .refer ↔ directs check_1a31f5ffe9b1_46 e :=
  refer_iff check_1a31f5ffe9b1_46 e
example : tests check_1a31f5ffe9b1_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_0e45be31b32d_34 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_0e45be31b32d_34 (e : Evidence) :
    review check_0e45be31b32d_34 e = .refer ↔ directs check_0e45be31b32d_34 e :=
  refer_iff check_0e45be31b32d_34 e
example : tests check_0e45be31b32d_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十六条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_3d709e33ad1e_46 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_3d709e33ad1e_46 (e : Evidence) :
    review check_3d709e33ad1e_46 e = .refer ↔ directs check_3d709e33ad1e_46 e :=
  refer_iff check_3d709e33ad1e_46 e
example : tests check_3d709e33ad1e_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第三十七条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_d1405020d9d6_37 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_d1405020d9d6_37 (e : Evidence) :
    review check_d1405020d9d6_37 e = .refer ↔ directs check_d1405020d9d6_37 e :=
  refer_iff check_d1405020d9d6_37 e
example : tests check_d1405020d9d6_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十九条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_23258f84f155_39 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_23258f84f155_39 (e : Evidence) :
    review check_23258f84f155_39 e = .refer ↔ directs check_23258f84f155_39 e :=
  refer_iff check_23258f84f155_39 e
example : tests check_23258f84f155_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十七条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_f34818534d4b_47 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_f34818534d4b_47 (e : Evidence) :
    review check_f34818534d4b_47 e = .refer ↔ directs check_f34818534d4b_47 e :=
  refer_iff check_f34818534d4b_47 e
example : tests check_f34818534d4b_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_031a5ec38e46_31 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_031a5ec38e46_31 (e : Evidence) :
    review check_031a5ec38e46_31 e = .refer ↔ directs check_031a5ec38e46_31 e :=
  refer_iff check_031a5ec38e46_31 e
example : tests check_031a5ec38e46_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第五十四条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_acf0f3999ed2_54 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_acf0f3999ed2_54 (e : Evidence) :
    review check_acf0f3999ed2_54 e = .refer ↔ directs check_acf0f3999ed2_54 e :=
  refer_iff check_acf0f3999ed2_54 e
example : tests check_acf0f3999ed2_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_7071c553e9c2_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_7071c553e9c2_42 (e : Evidence) :
    review check_7071c553e9c2_42 e = .refer ↔ directs check_7071c553e9c2_42 e :=
  refer_iff check_7071c553e9c2_42 e
example : tests check_7071c553e9c2_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_4a2dd4f781f3_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_4a2dd4f781f3_42 (e : Evidence) :
    review check_4a2dd4f781f3_42 e = .refer ↔ directs check_4a2dd4f781f3_42 e :=
  refer_iff check_4a2dd4f781f3_42 e
example : tests check_4a2dd4f781f3_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第三十二条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_97982fe04933_32 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_97982fe04933_32 (e : Evidence) :
    review check_97982fe04933_32 e = .refer ↔ directs check_97982fe04933_32 e :=
  refer_iff check_97982fe04933_32 e
example : tests check_97982fe04933_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
