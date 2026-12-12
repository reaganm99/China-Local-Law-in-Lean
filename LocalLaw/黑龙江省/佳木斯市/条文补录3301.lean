import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第三十五条（节选）　法律、法规对城市机动车停车管理有规定的，从其规定。
已有规定转致核对
-/
def check_8f469c6285a3_35 : Rule := ⟨"", "法律、法规对城市机动车停车管理", "有规定", .existing⟩
theorem rule_8f469c6285a3_35 (e : Evidence) :
    review check_8f469c6285a3_35 e = .refer ↔ directs check_8f469c6285a3_35 e :=
  refer_iff check_8f469c6285a3_35 e
example : tests check_8f469c6285a3_35 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第十七条（节选）　法律法规对祭祀活动有规定的，从其规定。
已有规定转致核对
-/
def check_7f0e6b209e7f_17 : Rule := ⟨"", "法律法规对祭祀活动", "有规定", .existing⟩
theorem rule_7f0e6b209e7f_17 (e : Evidence) :
    review check_7f0e6b209e7f_17 e = .refer ↔ directs check_7f0e6b209e7f_17 e :=
  refer_iff check_7f0e6b209e7f_17 e
example : tests check_7f0e6b209e7f_17 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第七十一条（节选）　对违反本条例规定的其他行为，法律、行政法规和本省的地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1e496df3e292_71 : Rule := ⟨"对违反本条例规定的其他行为，", "法律、行政法规和本省的地方性法规", "已有处罚规定", .penalty⟩
theorem rule_1e496df3e292_71 (e : Evidence) :
    review check_1e496df3e292_71 e = .refer ↔ directs check_1e496df3e292_71 e :=
  refer_iff check_1e496df3e292_71 e
example : tests check_1e496df3e292_71 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第三十四条（节选）　法律、法规对电梯安全另有规定的，从其规定。
另有规定转致核对
-/
def check_f9bdb0fbea7b_34 : Rule := ⟨"", "法律、法规对电梯安全", "另有规定", .alternative⟩
theorem rule_f9bdb0fbea7b_34 (e : Evidence) :
    review check_f9bdb0fbea7b_34 e = .refer ↔ directs check_f9bdb0fbea7b_34 e :=
  refer_iff check_f9bdb0fbea7b_34 e
example : tests check_f9bdb0fbea7b_34 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
