import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_97552dd6ac9a_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_97552dd6ac9a_3 (e : Evidence) :
    review check_97552dd6ac9a_3 e = .refer ↔ directs check_97552dd6ac9a_3 e :=
  refer_iff check_97552dd6ac9a_3 e
example : tests check_97552dd6ac9a_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第二十一条（节选）　违反本规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_0116f0dbdeb8_21 : Rule := ⟨"违反本规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_0116f0dbdeb8_21 (e : Evidence) :
    review check_0116f0dbdeb8_21 e = .refer ↔ directs check_0116f0dbdeb8_21 e :=
  refer_iff check_0116f0dbdeb8_21 e
example : tests check_0116f0dbdeb8_21 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第二十七条（节选）　违反本条例规定的其他违法行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_2a9fef91f002_27 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_2a9fef91f002_27 (e : Evidence) :
    review check_2a9fef91f002_27 e = .refer ↔ directs check_2a9fef91f002_27 e :=
  refer_iff check_2a9fef91f002_27 e
example : tests check_2a9fef91f002_27 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_9cc4ad6b4b80_36 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已经规定法律责任", .liability⟩
theorem rule_9cc4ad6b4b80_36 (e : Evidence) :
    review check_9cc4ad6b4b80_36 e = .refer ↔ directs check_9cc4ad6b4b80_36 e :=
  refer_iff check_9cc4ad6b4b80_36 e
example : tests check_9cc4ad6b4b80_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第五十条（节选）　违反本条例的其他行为，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_6ec67b33b8f9_50 : Rule := ⟨"违反本条例的其他行为，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_6ec67b33b8f9_50 (e : Evidence) :
    review check_6ec67b33b8f9_50 e = .refer ↔ directs check_6ec67b33b8f9_50 e :=
  refer_iff check_6ec67b33b8f9_50 e
example : tests check_6ec67b33b8f9_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第三十六条（节选）　对违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ccf69c6c2aaf_36 : Rule := ⟨"对违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ccf69c6c2aaf_36 (e : Evidence) :
    review check_ccf69c6c2aaf_36 e = .refer ↔ directs check_ccf69c6c2aaf_36 e :=
  refer_iff check_ccf69c6c2aaf_36 e
example : tests check_ccf69c6c2aaf_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文节选
第四条（节选）　森林防火区内野外用火管理，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_5ce60a540aba_4 : Rule := ⟨"森林防火区内野外用火管理，", "法律法规", "另有规定", .alternative⟩
theorem rule_5ce60a540aba_4 (e : Evidence) :
    review check_5ce60a540aba_4 e = .refer ↔ directs check_5ce60a540aba_4 e :=
  refer_iff check_5ce60a540aba_4 e
example : tests check_5ce60a540aba_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
