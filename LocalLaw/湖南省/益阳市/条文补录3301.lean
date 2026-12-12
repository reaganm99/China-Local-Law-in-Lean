import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_239aa8b2b51d_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_239aa8b2b51d_5 (e : Evidence) :
    review check_239aa8b2b51d_5 e = .refer ↔ directs check_239aa8b2b51d_5 e :=
  refer_iff check_239aa8b2b51d_5 e
example : tests check_239aa8b2b51d_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三十三条（节选）　违反本条例规定的行为，其他法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_22518f8f11f9_33 : Rule := ⟨"违反本条例规定的行为，", "其他法律法规", "已有规定", .existing⟩
theorem rule_22518f8f11f9_33 (e : Evidence) :
    review check_22518f8f11f9_33 e = .refer ↔ directs check_22518f8f11f9_33 e :=
  refer_iff check_22518f8f11f9_33 e
example : tests check_22518f8f11f9_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文节选
第十六条（节选）　违反本规定的其他行为，相关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4e949b3e656c_16 : Rule := ⟨"违反本规定的其他行为，", "相关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_4e949b3e656c_16 (e : Evidence) :
    review check_4e949b3e656c_16 e = .refer ↔ directs check_4e949b3e656c_16 e :=
  refer_iff check_4e949b3e656c_16 e
example : tests check_4e949b3e656c_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第四十一条（节选）　违反本条例规定的其他行为，有关法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_729396205fcc_41 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律法规", "已有处罚规定", .penalty⟩
theorem rule_729396205fcc_41 (e : Evidence) :
    review check_729396205fcc_41 e = .refer ↔ directs check_729396205fcc_41 e :=
  refer_iff check_729396205fcc_41 e
example : tests check_729396205fcc_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第三十四条（节选）　违反本条例规定的其他不文明行为，法律、法规已规定处罚的，从其规定。
处罚转致核对
-/
def check_9c19719dea49_34 : Rule := ⟨"违反本条例规定的其他不文明行为，", "法律、法规", "已规定处罚", .penalty⟩
theorem rule_9c19719dea49_34 (e : Evidence) :
    review check_9c19719dea49_34 e = .refer ↔ directs check_9c19719dea49_34 e :=
  refer_iff check_9c19719dea49_34 e
example : tests check_9c19719dea49_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第二十九条（节选）　违反本条例规定，其他法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_6b431ce82e03_29 : Rule := ⟨"违反本条例规定，", "其他法律、法规", "已经规定法律责任", .liability⟩
theorem rule_6b431ce82e03_29 (e : Evidence) :
    review check_6b431ce82e03_29 e = .refer ↔ directs check_6b431ce82e03_29 e :=
  refer_iff check_6b431ce82e03_29 e
example : tests check_6b431ce82e03_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_dde632f7bb66_41 : Rule := ⟨"违反本条例规定的行为，", "有关法律法规", "已有处罚规定", .penalty⟩
theorem rule_dde632f7bb66_41 (e : Evidence) :
    review check_dde632f7bb66_41 e = .refer ↔ directs check_dde632f7bb66_41 e :=
  refer_iff check_dde632f7bb66_41 e
example : tests check_dde632f7bb66_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第十一条（节选）　违反本规定的行为，相关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_adc1c9c70277_11 : Rule := ⟨"违反本规定的行为，", "相关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_adc1c9c70277_11 (e : Evidence) :
    review check_adc1c9c70277_11 e = .refer ↔ directs check_adc1c9c70277_11 e :=
  refer_iff check_adc1c9c70277_11 e
example : tests check_adc1c9c70277_11 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
