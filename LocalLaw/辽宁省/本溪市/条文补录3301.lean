import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_3672ba66ac04_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_3672ba66ac04_30 (e : Evidence) :
    review check_3672ba66ac04_30 e = .refer ↔ directs check_3672ba66ac04_30 e :=
  refer_iff check_3672ba66ac04_30 e
example : tests check_3672ba66ac04_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文节选
第四十二条（节选）　公共交通车辆停车场、客货营运车辆停车场的规划、建设和管理，其他法规有规定的，从其规定；
已有规定转致核对
-/
def check_e342a16ff523_42 : Rule := ⟨"公共交通车辆停车场、客货营运车辆停车场的规划、建设和管理，", "其他法规", "有规定", .existing⟩
theorem rule_e342a16ff523_42 (e : Evidence) :
    review check_e342a16ff523_42 e = .refer ↔ directs check_e342a16ff523_42 e :=
  refer_iff check_e342a16ff523_42 e
example : tests check_e342a16ff523_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第十九条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_7c9f19a6f197_19 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_7c9f19a6f197_19 (e : Evidence) :
    review check_7c9f19a6f197_19 e = .refer ↔ directs check_7c9f19a6f197_19 e :=
  refer_iff check_7c9f19a6f197_19 e
example : tests check_7c9f19a6f197_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规、规章已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b347e2929cd9_36 : Rule := ⟨"违反本条例规定的行为，", "法律、法规、规章", "已有法律责任规定", .liability⟩
theorem rule_b347e2929cd9_36 (e : Evidence) :
    review check_b347e2929cd9_36 e = .refer ↔ directs check_b347e2929cd9_36 e :=
  refer_iff check_b347e2929cd9_36 e
example : tests check_b347e2929cd9_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第三十一条（节选）　违反本条例规定及《中华人民共和国水污染防治法》《辽宁省水污染防治条例》的行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ddc9b75de941_31 : Rule := ⟨"违反本条例规定及《中华人民共和国水污染防治法》《辽宁省水污染防治条例》的行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_ddc9b75de941_31 (e : Evidence) :
    review check_ddc9b75de941_31 e = .refer ↔ directs check_ddc9b75de941_31 e :=
  refer_iff check_ddc9b75de941_31 e
example : tests check_ddc9b75de941_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第十七条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_cb6c914ff5f0_17 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_cb6c914ff5f0_17 (e : Evidence) :
    review check_cb6c914ff5f0_17 e = .refer ↔ directs check_cb6c914ff5f0_17 e :=
  refer_iff check_cb6c914ff5f0_17 e
example : tests check_cb6c914ff5f0_17 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
