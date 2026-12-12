import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第三十四条（节选）　违反本条例规定的行为，有关法律法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_81b68c1c9d14_34 : Rule := ⟨"违反本条例规定的行为，", "有关法律法规对法律责任", "已有规定", .liability⟩
theorem rule_81b68c1c9d14_34 (e : Evidence) :
    review check_81b68c1c9d14_34 e = .refer ↔ directs check_81b68c1c9d14_34 e :=
  refer_iff check_81b68c1c9d14_34 e
example : tests check_81b68c1c9d14_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第四十二条（节选）　违反本条例规定的行为，有关法律法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_fad214dbd945_42 : Rule := ⟨"违反本条例规定的行为，", "有关法律法规对法律责任", "已有规定", .liability⟩
theorem rule_fad214dbd945_42 (e : Evidence) :
    review check_fad214dbd945_42 e = .refer ↔ directs check_fad214dbd945_42 e :=
  refer_iff check_fad214dbd945_42 e
example : tests check_fad214dbd945_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第五十七条（节选）　对违反本条例规定的其他行为，法律、行政法规和本省的地方性法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_8187ee855d7d_57 : Rule := ⟨"对违反本条例规定的其他行为，", "法律、行政法规和本省的地方性法规", "有处罚规定", .penalty⟩
theorem rule_8187ee855d7d_57 (e : Evidence) :
    review check_8187ee855d7d_57 e = .refer ↔ directs check_8187ee855d7d_57 e :=
  refer_iff check_8187ee855d7d_57 e
example : tests check_8187ee855d7d_57 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第四十二条（节选）　对违反本条例规定的其他行为，法律、行政法规和本省的地方性法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_56ab34e53f30_42 : Rule := ⟨"对违反本条例规定的其他行为，", "法律、行政法规和本省的地方性法规", "有处罚规定", .penalty⟩
theorem rule_56ab34e53f30_42 (e : Evidence) :
    review check_56ab34e53f30_42 e = .refer ↔ directs check_56ab34e53f30_42 e :=
  refer_iff check_56ab34e53f30_42 e
example : tests check_56ab34e53f30_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第七十条（节选）　对违反本条例规定的行为，法律、行政法规和本省的地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a896823fe225_70 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和本省的地方性法规", "已有处罚规定", .penalty⟩
theorem rule_a896823fe225_70 (e : Evidence) :
    review check_a896823fe225_70 e = .refer ↔ directs check_a896823fe225_70 e :=
  refer_iff check_a896823fe225_70 e
example : tests check_a896823fe225_70 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第七条（节选）　法律、法规和国家电力行业标准对电力设施保护范围有规定的，从其规定；
已有规定转致核对
-/
def check_c52397c7c526_7 : Rule := ⟨"", "法律、法规和国家电力行业标准对电力设施保护范围", "有规定", .existing⟩
theorem rule_c52397c7c526_7 (e : Evidence) :
    review check_c52397c7c526_7 e = .refer ↔ directs check_c52397c7c526_7 e :=
  refer_iff check_c52397c7c526_7 e
example : tests check_c52397c7c526_7 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第三十五条（节选）　对违反本条例规定的其他行为，法律、行政法规和本省的地方性法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_c52397c7c526_35 : Rule := ⟨"对违反本条例规定的其他行为，", "法律、行政法规和本省的地方性法规", "有处罚规定", .penalty⟩
theorem rule_c52397c7c526_35 (e : Evidence) :
    review check_c52397c7c526_35 e = .refer ↔ directs check_c52397c7c526_35 e :=
  refer_iff check_c52397c7c526_35 e
example : tests check_c52397c7c526_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
