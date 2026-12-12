import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_4f0a86bc985c_2 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_4f0a86bc985c_2 (e : Evidence) :
    review check_4f0a86bc985c_2 e = .refer ↔ directs check_4f0a86bc985c_2 e :=
  refer_iff check_4f0a86bc985c_2 e
example : tests check_4f0a86bc985c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第八条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_4f0a86bc985c_8 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_4f0a86bc985c_8 (e : Evidence) :
    review check_4f0a86bc985c_8 e = .refer ↔ directs check_4f0a86bc985c_8 e :=
  refer_iff check_4f0a86bc985c_8 e
example : tests check_4f0a86bc985c_8 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第二十九条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_4f0a86bc985c_29 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_4f0a86bc985c_29 (e : Evidence) :
    review check_4f0a86bc985c_29 e = .refer ↔ directs check_4f0a86bc985c_29 e :=
  refer_iff check_4f0a86bc985c_29 e
example : tests check_4f0a86bc985c_29 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第三十八条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_4f0a86bc985c_38 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_4f0a86bc985c_38 (e : Evidence) :
    review check_4f0a86bc985c_38 e = .refer ↔ directs check_4f0a86bc985c_38 e :=
  refer_iff check_4f0a86bc985c_38 e
example : tests check_4f0a86bc985c_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第二条（节选）　国家对会展业和会展活动管理另有规定的，从其规定。
另有规定转致核对
-/
def check_a8758115b564_2 : Rule := ⟨"", "国家对会展业和会展活动管理", "另有规定", .alternative⟩
theorem rule_a8758115b564_2 (e : Evidence) :
    review check_a8758115b564_2 e = .refer ↔ directs check_a8758115b564_2 e :=
  refer_iff check_a8758115b564_2 e
example : tests check_a8758115b564_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四十七条（节选）　违反本条例规定，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_6c397e3ba8c3_47 : Rule := ⟨"违反本条例规定，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_6c397e3ba8c3_47 (e : Evidence) :
    review check_6c397e3ba8c3_47 e = .refer ↔ directs check_6c397e3ba8c3_47 e :=
  refer_iff check_6c397e3ba8c3_47 e
example : tests check_6c397e3ba8c3_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十六条（节选）　违反本条例规定的行为，《中华人民共和国道路交通安全法》《河南省道路交通安全条例》已规定处罚的，从其规定；
处罚转致核对
-/
def check_aa2dbb1b1725_36 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国道路交通安全法》《河南省道路交通安全条例》", "已规定处罚", .penalty⟩
theorem rule_aa2dbb1b1725_36 (e : Evidence) :
    review check_aa2dbb1b1725_36 e = .refer ↔ directs check_aa2dbb1b1725_36 e :=
  refer_iff check_aa2dbb1b1725_36 e
example : tests check_aa2dbb1b1725_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_2e5743afd033_36 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_2e5743afd033_36 (e : Evidence) :
    review check_2e5743afd033_36 e = .refer ↔ directs check_2e5743afd033_36 e :=
  refer_iff check_2e5743afd033_36 e
example : tests check_2e5743afd033_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十八条（节选）　违反本条例规定的行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_3cff60a6dfe5_38 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_3cff60a6dfe5_38 (e : Evidence) :
    review check_3cff60a6dfe5_38 e = .refer ↔ directs check_3cff60a6dfe5_38 e :=
  refer_iff check_3cff60a6dfe5_38 e
example : tests check_3cff60a6dfe5_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第二条（节选）　水利、交通、电力等专业工程的施工活动，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_679eae8673c3_2 : Rule := ⟨"水利、交通、电力等专业工程的施工活动，", "法律、法规", "另有规定", .alternative⟩
theorem rule_679eae8673c3_2 (e : Evidence) :
    review check_679eae8673c3_2 e = .refer ↔ directs check_679eae8673c3_2 e :=
  refer_iff check_679eae8673c3_2 e
example : tests check_679eae8673c3_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_679eae8673c3_41 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_679eae8673c3_41 (e : Evidence) :
    review check_679eae8673c3_41 e = .refer ↔ directs check_679eae8673c3_41 e :=
  refer_iff check_679eae8673c3_41 e
example : tests check_679eae8673c3_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第十二条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_0db41c3d6b38_12 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_0db41c3d6b38_12 (e : Evidence) :
    review check_0db41c3d6b38_12 e = .refer ↔ directs check_0db41c3d6b38_12 e :=
  refer_iff check_0db41c3d6b38_12 e
example : tests check_0db41c3d6b38_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
