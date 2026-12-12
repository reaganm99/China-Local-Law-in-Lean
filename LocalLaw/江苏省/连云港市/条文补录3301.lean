import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第二十六条（节选）　违反本条例规定的行为，其他法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_93087593f13e_26 : Rule := ⟨"违反本条例规定的行为，", "其他法律法规", "已有规定", .existing⟩
theorem rule_93087593f13e_26 (e : Evidence) :
    review check_93087593f13e_26 e = .refer ↔ directs check_93087593f13e_26 e :=
  refer_iff check_93087593f13e_26 e
example : tests check_93087593f13e_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第五十七条（节选）　违反本条例规定的行为，其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_fa42ff21b7f9_57 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_fa42ff21b7f9_57 (e : Evidence) :
    review check_fa42ff21b7f9_57 e = .refer ↔ directs check_fa42ff21b7f9_57 e :=
  refer_iff check_fa42ff21b7f9_57 e
example : tests check_fa42ff21b7f9_57 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_f3d48d5c2350_10 : Rule := ⟨"", "法律对制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_f3d48d5c2350_10 (e : Evidence) :
    review check_f3d48d5c2350_10 e = .refer ↔ directs check_f3d48d5c2350_10 e :=
  refer_iff check_f3d48d5c2350_10 e
example : tests check_f3d48d5c2350_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三十四条（节选）　违反本条例规定实施不文明行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f27d0c44ca15_34 : Rule := ⟨"违反本条例规定实施不文明行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_f27d0c44ca15_34 (e : Evidence) :
    review check_f27d0c44ca15_34 e = .refer ↔ directs check_f27d0c44ca15_34 e :=
  refer_iff check_f27d0c44ca15_34 e
example : tests check_f27d0c44ca15_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第三十九条（节选）　违反本条例规定的行为，其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a6b684cc7f61_39 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_a6b684cc7f61_39 (e : Evidence) :
    review check_a6b684cc7f61_39 e = .refer ↔ directs check_a6b684cc7f61_39 e :=
  refer_iff check_a6b684cc7f61_39 e
example : tests check_a6b684cc7f61_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十八条（节选）　违反本条例规定的行为，其他法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d34e704fd617_38 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有处罚规定", .penalty⟩
theorem rule_d34e704fd617_38 (e : Evidence) :
    review check_d34e704fd617_38 e = .refer ↔ directs check_d34e704fd617_38 e :=
  refer_iff check_d34e704fd617_38 e
example : tests check_d34e704fd617_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第二条（节选）　法律、法规对石刻保护另有规定的，从其规定。
另有规定转致核对
-/
def check_8d82ef973d90_2 : Rule := ⟨"", "法律、法规对石刻保护", "另有规定", .alternative⟩
theorem rule_8d82ef973d90_2 (e : Evidence) :
    review check_8d82ef973d90_2 e = .refer ↔ directs check_8d82ef973d90_2 e :=
  refer_iff check_8d82ef973d90_2 e
example : tests check_8d82ef973d90_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
