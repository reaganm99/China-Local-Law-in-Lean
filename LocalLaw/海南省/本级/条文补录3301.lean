import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第五条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_70956bc8fbc7_5 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_70956bc8fbc7_5 (e : Evidence) :
    review check_70956bc8fbc7_5 e = .refer ↔ directs check_70956bc8fbc7_5 e :=
  refer_iff check_70956bc8fbc7_5 e
example : tests check_70956bc8fbc7_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三十七条（节选）　违反本条例，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ce186ae79d0c_37 : Rule := ⟨"违反本条例，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_ce186ae79d0c_37 (e : Evidence) :
    review check_ce186ae79d0c_37 e = .refer ↔ directs check_ce186ae79d0c_37 e :=
  refer_iff check_ce186ae79d0c_37 e
example : tests check_ce186ae79d0c_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十三条（节选）　国家对已注册登记的小型非营运载客汽车跨区域流通另有规定的，从其规定。
另有规定转致核对
-/
def check_2d7c3fc23df0_23 : Rule := ⟨"", "国家对已注册登记的小型非营运载客汽车跨区域流通", "另有规定", .alternative⟩
theorem rule_2d7c3fc23df0_23 (e : Evidence) :
    review check_2d7c3fc23df0_23 e = .refer ↔ directs check_2d7c3fc23df0_23 e :=
  refer_iff check_2d7c3fc23df0_23 e
example : tests check_2d7c3fc23df0_23 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第十三条（节选）　违反本规定的行为，国家有处罚规定的，从其规定。
处罚转致核对
-/
def check_01f12d90b26e_13 : Rule := ⟨"违反本规定的行为，", "国家", "有处罚规定", .penalty⟩
theorem rule_01f12d90b26e_13 (e : Evidence) :
    review check_01f12d90b26e_13 e = .refer ↔ directs check_01f12d90b26e_13 e :=
  refer_iff check_01f12d90b26e_13 e
example : tests check_01f12d90b26e_13 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十七条（节选）　法律、行政法规对母婴保健违法行为另有处罚规定的，从其规定。
处罚转致核对
-/
def check_f3c812443516_27 : Rule := ⟨"", "法律、行政法规对母婴保健违法行为", "另有处罚规定", .penalty⟩
theorem rule_f3c812443516_27 (e : Evidence) :
    review check_f3c812443516_27 e = .refer ↔ directs check_f3c812443516_27 e :=
  refer_iff check_f3c812443516_27 e
example : tests check_f3c812443516_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第六条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_8cd26a304bbc_6 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_8cd26a304bbc_6 (e : Evidence) :
    review check_8cd26a304bbc_6 e = .refer ↔ directs check_8cd26a304bbc_6 e :=
  refer_iff check_8cd26a304bbc_6 e
example : tests check_8cd26a304bbc_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十八条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_0e1f08581592_38 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_0e1f08581592_38 (e : Evidence) :
    review check_0e1f08581592_38 e = .refer ↔ directs check_0e1f08581592_38 e :=
  refer_iff check_0e1f08581592_38 e
example : tests check_0e1f08581592_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第三十八条（节选）　其他违反本规定规定的行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_cf28889c0d39_38 : Rule := ⟨"其他违反本规定规定的行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_cf28889c0d39_38 (e : Evidence) :
    review check_cf28889c0d39_38 e = .refer ↔ directs check_cf28889c0d39_38 e :=
  refer_iff check_cf28889c0d39_38 e
example : tests check_cf28889c0d39_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十六条（节选）　法律、行政法规对生态保护补偿另有规定的，从其规定。
另有规定转致核对
-/
def check_edc8d98f497f_26 : Rule := ⟨"", "法律、行政法规对生态保护补偿", "另有规定", .alternative⟩
theorem rule_edc8d98f497f_26 (e : Evidence) :
    review check_edc8d98f497f_26 e = .refer ↔ directs check_edc8d98f497f_26 e :=
  refer_iff check_edc8d98f497f_26 e
example : tests check_edc8d98f497f_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十一条（节选）　国家对国家级自然保护区总体规划另有规定的，从其规定。
另有规定转致核对
-/
def check_91fccf5c65b4_11 : Rule := ⟨"", "国家对国家级自然保护区总体规划", "另有规定", .alternative⟩
theorem rule_91fccf5c65b4_11 (e : Evidence) :
    review check_91fccf5c65b4_11 e = .refer ↔ directs check_91fccf5c65b4_11 e :=
  refer_iff check_91fccf5c65b4_11 e
example : tests check_91fccf5c65b4_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
