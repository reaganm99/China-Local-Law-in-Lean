import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第四十七条（节选）　其他违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bc9b53592022_47 : Rule := ⟨"其他违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_bc9b53592022_47 (e : Evidence) :
    review check_bc9b53592022_47 e = .refer ↔ directs check_bc9b53592022_47 e :=
  refer_iff check_bc9b53592022_47 e
example : tests check_bc9b53592022_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第三十四条（节选）　违反本条例规定的行为，其他法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_7ada2b8e38d2_34 : Rule := ⟨"违反本条例规定的行为，", "其他法律法规", "已有规定", .existing⟩
theorem rule_7ada2b8e38d2_34 (e : Evidence) :
    review check_7ada2b8e38d2_34 e = .refer ↔ directs check_7ada2b8e38d2_34 e :=
  refer_iff check_7ada2b8e38d2_34 e
example : tests check_7ada2b8e38d2_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第五十八条（节选）　其他违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_2de1d706e95b_58 : Rule := ⟨"其他违反本条例规定的行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_2de1d706e95b_58 (e : Evidence) :
    review check_2de1d706e95b_58 e = .refer ↔ directs check_2de1d706e95b_58 e :=
  refer_iff check_2de1d706e95b_58 e
example : tests check_2de1d706e95b_58 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_52a38d29d67c_41 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_52a38d29d67c_41 (e : Evidence) :
    review check_52a38d29d67c_41 e = .refer ↔ directs check_52a38d29d67c_41 e :=
  refer_iff check_52a38d29d67c_41 e
example : tests check_52a38d29d67c_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_a2b58e7ec9d4_39 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_a2b58e7ec9d4_39 (e : Evidence) :
    review check_a2b58e7ec9d4_39 e = .refer ↔ directs check_a2b58e7ec9d4_39 e :=
  refer_iff check_a2b58e7ec9d4_39 e
example : tests check_a2b58e7ec9d4_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_9a320f1e1525_50 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_9a320f1e1525_50 (e : Evidence) :
    review check_9a320f1e1525_50 e = .refer ↔ directs check_9a320f1e1525_50 e :=
  refer_iff check_9a320f1e1525_50 e
example : tests check_9a320f1e1525_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
