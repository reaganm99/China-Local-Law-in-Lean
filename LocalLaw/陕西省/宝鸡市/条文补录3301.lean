import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_15b3136bd09d_51 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_15b3136bd09d_51 (e : Evidence) :
    review check_15b3136bd09d_51 e = .refer ↔ directs check_15b3136bd09d_51 e :=
  refer_iff check_15b3136bd09d_51 e
example : tests check_15b3136bd09d_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第七条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_b74a5cc24ea3_7 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_b74a5cc24ea3_7 (e : Evidence) :
    review check_b74a5cc24ea3_7 e = .refer ↔ directs check_b74a5cc24ea3_7 e :=
  refer_iff check_b74a5cc24ea3_7 e
example : tests check_b74a5cc24ea3_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9eb9a0c108b6_48 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_9eb9a0c108b6_48 (e : Evidence) :
    review check_9eb9a0c108b6_48 e = .refer ↔ directs check_9eb9a0c108b6_48 e :=
  refer_iff check_9eb9a0c108b6_48 e
example : tests check_9eb9a0c108b6_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5fac70c1f092_40 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_5fac70c1f092_40 (e : Evidence) :
    review check_5fac70c1f092_40 e = .refer ↔ directs check_5fac70c1f092_40 e :=
  refer_iff check_5fac70c1f092_40 e
example : tests check_5fac70c1f092_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
