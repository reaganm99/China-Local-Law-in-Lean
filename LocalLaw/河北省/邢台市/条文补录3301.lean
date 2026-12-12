import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_4c5890a747ac_26 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有处罚规定", .penalty⟩
theorem rule_4c5890a747ac_26 (e : Evidence) :
    review check_4c5890a747ac_26 e = .refer ↔ directs check_4c5890a747ac_26 e :=
  refer_iff check_4c5890a747ac_26 e
example : tests check_4c5890a747ac_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第二十四条（节选）　违反本规定的行为，法律、行政法规和本省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7ea45063f623_24 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和本省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_7ea45063f623_24 (e : Evidence) :
    review check_7ea45063f623_24 e = .refer ↔ directs check_7ea45063f623_24 e :=
  refer_iff check_7ea45063f623_24 e
example : tests check_7ea45063f623_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第四十五条（节选）　违反本条例有关规定的行为，法律、法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_b4d157941a6c_45 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "另有处罚规定", .penalty⟩
theorem rule_b4d157941a6c_45 (e : Evidence) :
    review check_b4d157941a6c_45 e = .refer ↔ directs check_b4d157941a6c_45 e :=
  refer_iff check_b4d157941a6c_45 e
example : tests check_b4d157941a6c_45 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规和本省省级地方性法规另有处罚规定的，从其规定。
处罚转致核对
-/
def check_30d470be526d_31 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和本省省级地方性法规", "另有处罚规定", .penalty⟩
theorem rule_30d470be526d_31 (e : Evidence) :
    review check_30d470be526d_31 e = .refer ↔ directs check_30d470be526d_31 e :=
  refer_iff check_30d470be526d_31 e
example : tests check_30d470be526d_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规和本省地方性法规另有规定的，从其规定。
另有规定转致核对
-/
def check_b29cbe1416e3_61 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和本省地方性法规", "另有规定", .alternative⟩
theorem rule_b29cbe1416e3_61 (e : Evidence) :
    review check_b29cbe1416e3_61 e = .refer ↔ directs check_b29cbe1416e3_61 e :=
  refer_iff check_b29cbe1416e3_61 e
example : tests check_b29cbe1416e3_61 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规和本省省级地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bae0cf870a55_46 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和本省省级地方性法规", "已有处罚规定", .penalty⟩
theorem rule_bae0cf870a55_46 (e : Evidence) :
    review check_bae0cf870a55_46 e = .refer ↔ directs check_bae0cf870a55_46 e :=
  refer_iff check_bae0cf870a55_46 e
example : tests check_bae0cf870a55_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规和本省省级地方性法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_34e1cbc683f0_32 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和本省省级地方性法规", "已规定法律责任", .liability⟩
theorem rule_34e1cbc683f0_32 (e : Evidence) :
    review check_34e1cbc683f0_32 e = .refer ↔ directs check_34e1cbc683f0_32 e :=
  refer_iff check_34e1cbc683f0_32 e
example : tests check_34e1cbc683f0_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规和本省地方性法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_f181d0377f91_58 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和本省地方性法规对法律责任", "已有规定", .liability⟩
theorem rule_f181d0377f91_58 (e : Evidence) :
    review check_f181d0377f91_58 e = .refer ↔ directs check_f181d0377f91_58 e :=
  refer_iff check_f181d0377f91_58 e
example : tests check_f181d0377f91_58 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_21bfd8a7fbb4_35 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有处罚规定", .penalty⟩
theorem rule_21bfd8a7fbb4_35 (e : Evidence) :
    review check_21bfd8a7fbb4_35 e = .refer ↔ directs check_21bfd8a7fbb4_35 e :=
  refer_iff check_21bfd8a7fbb4_35 e
example : tests check_21bfd8a7fbb4_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律、行政法规和省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_256c269c871b_41 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规和省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_256c269c871b_41 (e : Evidence) :
    review check_256c269c871b_41 e = .refer ↔ directs check_256c269c871b_41 e :=
  refer_iff check_256c269c871b_41 e
example : tests check_256c269c871b_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
