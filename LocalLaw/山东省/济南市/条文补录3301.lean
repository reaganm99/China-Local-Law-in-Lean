import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_097c51d32d21_41 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_097c51d32d21_41 (e : Evidence) :
    review check_097c51d32d21_41 e = .refer ↔ directs check_097c51d32d21_41 e :=
  refer_iff check_097c51d32d21_41 e
example : tests check_097c51d32d21_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十一条（节选）　涉及不可移动文物、地下文物保护区、名泉、山体、湿地、古树名木、传统地名、工业遗产等的保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_bf198918c95b_11 : Rule := ⟨"涉及不可移动文物、地下文物保护区、名泉、山体、湿地、古树名木、传统地名、工业遗产等的保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_bf198918c95b_11 (e : Evidence) :
    review check_bf198918c95b_11 e = .refer ↔ directs check_bf198918c95b_11 e :=
  refer_iff check_bf198918c95b_11 e
example : tests check_bf198918c95b_11 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_c423a8a4710f_42 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c423a8a4710f_42 (e : Evidence) :
    review check_c423a8a4710f_42 e = .refer ↔ directs check_c423a8a4710f_42 e :=
  refer_iff check_c423a8a4710f_42 e
example : tests check_c423a8a4710f_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_ee104240cedd_45 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_ee104240cedd_45 (e : Evidence) :
    review check_ee104240cedd_45 e = .refer ↔ directs check_ee104240cedd_45 e :=
  refer_iff check_ee104240cedd_45 e
example : tests check_ee104240cedd_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_3dd15d4afca7_41 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_3dd15d4afca7_41 (e : Evidence) :
    review check_3dd15d4afca7_41 e = .refer ↔ directs check_3dd15d4afca7_41 e :=
  refer_iff check_3dd15d4afca7_41 e
example : tests check_3dd15d4afca7_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_e93ddb2ef599_30 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_e93ddb2ef599_30 (e : Evidence) :
    review check_e93ddb2ef599_30 e = .refer ↔ directs check_e93ddb2ef599_30 e :=
  refer_iff check_e93ddb2ef599_30 e
example : tests check_e93ddb2ef599_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_3c9b7394c1ce_32 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_3c9b7394c1ce_32 (e : Evidence) :
    review check_3c9b7394c1ce_32 e = .refer ↔ directs check_3c9b7394c1ce_32 e :=
  refer_iff check_3c9b7394c1ce_32 e
example : tests check_3c9b7394c1ce_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_c2dd07cbd482_38 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c2dd07cbd482_38 (e : Evidence) :
    review check_c2dd07cbd482_38 e = .refer ↔ directs check_c2dd07cbd482_38 e :=
  refer_iff check_c2dd07cbd482_38 e
example : tests check_c2dd07cbd482_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_6699a2a37f4b_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_6699a2a37f4b_39 (e : Evidence) :
    review check_6699a2a37f4b_39 e = .refer ↔ directs check_6699a2a37f4b_39 e :=
  refer_iff check_6699a2a37f4b_39 e
example : tests check_6699a2a37f4b_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十四条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_9a2180065b06_14 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_9a2180065b06_14 (e : Evidence) :
    review check_9a2180065b06_14 e = .refer ↔ directs check_9a2180065b06_14 e :=
  refer_iff check_9a2180065b06_14 e
example : tests check_9a2180065b06_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规、规章已规定法律责任的，从其规定；
责任转致核对
-/
def check_5792722dfe78_49 : Rule := ⟨"违反本条例规定的行为，", "法律、法规、规章", "已规定法律责任", .liability⟩
theorem rule_5792722dfe78_49 (e : Evidence) :
    review check_5792722dfe78_49 e = .refer ↔ directs check_5792722dfe78_49 e :=
  refer_iff check_5792722dfe78_49 e
example : tests check_5792722dfe78_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_d875caf8823f_53 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_d875caf8823f_53 (e : Evidence) :
    review check_d875caf8823f_53 e = .refer ↔ directs check_d875caf8823f_53 e :=
  refer_iff check_d875caf8823f_53 e
example : tests check_d875caf8823f_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_284707f7a9b2_35 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_284707f7a9b2_35 (e : Evidence) :
    review check_284707f7a9b2_35 e = .refer ↔ directs check_284707f7a9b2_35 e :=
  refer_iff check_284707f7a9b2_35 e
example : tests check_284707f7a9b2_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第六十四条（节选）　与高速公路有关的道路交通安全活动，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_4e3e1f2a03cc_64 : Rule := ⟨"与高速公路有关的道路交通安全活动，", "法律、法规", "另有规定", .alternative⟩
theorem rule_4e3e1f2a03cc_64 (e : Evidence) :
    review check_4e3e1f2a03cc_64 e = .refer ↔ directs check_4e3e1f2a03cc_64 e :=
  refer_iff check_4e3e1f2a03cc_64 e
example : tests check_4e3e1f2a03cc_64 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_cbf5d8cc7190_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_cbf5d8cc7190_39 (e : Evidence) :
    review check_cbf5d8cc7190_39 e = .refer ↔ directs check_cbf5d8cc7190_39 e :=
  refer_iff check_cbf5d8cc7190_39 e
example : tests check_cbf5d8cc7190_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
