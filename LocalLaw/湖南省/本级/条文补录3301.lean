import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第二条（节选）　传统村落保护范围内涉及文物、非物质文化遗产、古树名木、历史建筑和历史文化名村保护，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_a313fc5eb6e1_2 : Rule := ⟨"传统村落保护范围内涉及文物、非物质文化遗产、古树名木、历史建筑和历史文化名村保护，", "法律法规", "另有规定", .alternative⟩
theorem rule_a313fc5eb6e1_2 (e : Evidence) :
    review check_a313fc5eb6e1_2 e = .refer ↔ directs check_a313fc5eb6e1_2 e :=
  refer_iff check_a313fc5eb6e1_2 e
example : tests check_a313fc5eb6e1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第十三条（节选）　商品修理、更换、退货责任期限，法律、行政法规有规定的，从其规定；
已有规定转致核对
-/
def check_4ca434741c2d_13 : Rule := ⟨"商品修理、更换、退货责任期限，", "法律、行政法规", "有规定", .existing⟩
theorem rule_4ca434741c2d_13 (e : Evidence) :
    review check_4ca434741c2d_13 e = .refer ↔ directs check_4ca434741c2d_13 e :=
  refer_iff check_4ca434741c2d_13 e
example : tests check_4ca434741c2d_13 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第二十二条（节选）　违反本规定的噪声污染行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_6363cb16537e_22 : Rule := ⟨"违反本规定的噪声污染行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_6363cb16537e_22 (e : Evidence) :
    review check_6363cb16537e_22 e = .refer ↔ directs check_6363cb16537e_22 e :=
  refer_iff check_6363cb16537e_22 e
example : tests check_6363cb16537e_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第二条（节选）　国家对地方金融监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_3267d4dc36fb_2 : Rule := ⟨"", "国家对地方金融监督管理", "另有规定", .alternative⟩
theorem rule_3267d4dc36fb_2 (e : Evidence) :
    review check_3267d4dc36fb_2 e = .refer ↔ directs check_3267d4dc36fb_2 e :=
  refer_iff check_3267d4dc36fb_2 e
example : tests check_3267d4dc36fb_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018280b114a41882
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定。
已有规定转致核对
-/
def check_3267d4dc36fb_48 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已有规定", .existing⟩
theorem rule_3267d4dc36fb_48 (e : Evidence) :
    review check_3267d4dc36fb_48 e = .refer ↔ directs check_3267d4dc36fb_48 e :=
  refer_iff check_3267d4dc36fb_48 e
example : tests check_3267d4dc36fb_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第五十二条（节选）　生产经营单位及其相关责任人违反本条例规定，《中华人民共和国安全生产法》和其他法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_a33ab50857a3_52 : Rule := ⟨"生产经营单位及其相关责任人违反本条例规定，", "《中华人民共和国安全生产法》和其他法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_a33ab50857a3_52 (e : Evidence) :
    review check_a33ab50857a3_52 e = .refer ↔ directs check_a33ab50857a3_52 e :=
  refer_iff check_a33ab50857a3_52 e
example : tests check_a33ab50857a3_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第二十五条（节选）　违反本办法规定，《中华人民共和国会计法》和其他法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_a645d43621d8_25 : Rule := ⟨"违反本办法规定，", "《中华人民共和国会计法》和其他法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_a645d43621d8_25 (e : Evidence) :
    review check_a645d43621d8_25 e = .refer ↔ directs check_a645d43621d8_25 e :=
  refer_iff check_a645d43621d8_25 e
example : tests check_a645d43621d8_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三条（节选）　有关法规对高速公路的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_34628f8b2e6d_3 : Rule := ⟨"", "有关法规对高速公路的管理", "另有规定", .alternative⟩
theorem rule_34628f8b2e6d_3 (e : Evidence) :
    review check_34628f8b2e6d_3 e = .refer ↔ directs check_34628f8b2e6d_3 e :=
  refer_iff check_34628f8b2e6d_3 e
example : tests check_34628f8b2e6d_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第二条（节选）　长江湖南段、洞庭湖以及其他省界江河、湖泊水资源的开发、利用、节约、保护、管理和水害的防治，国家法律和行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_85db4955626b_2 : Rule := ⟨"长江湖南段、洞庭湖以及其他省界江河、湖泊水资源的开发、利用、节约、保护、管理和水害的防治，", "国家法律和行政法规", "另有规定", .alternative⟩
theorem rule_85db4955626b_2 (e : Evidence) :
    review check_85db4955626b_2 e = .refer ↔ directs check_85db4955626b_2 e :=
  refer_iff check_85db4955626b_2 e
example : tests check_85db4955626b_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第二条（节选）　交通、水利等专业工程以及单建人防工程的质量和安全生产的监督管理，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c7d028f60503_2 : Rule := ⟨"交通、水利等专业工程以及单建人防工程的质量和安全生产的监督管理，", "法律法规", "另有规定", .alternative⟩
theorem rule_c7d028f60503_2 (e : Evidence) :
    review check_c7d028f60503_2 e = .refer ↔ directs check_c7d028f60503_2 e :=
  refer_iff check_c7d028f60503_2 e
example : tests check_c7d028f60503_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十八条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c7d028f60503_18 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_c7d028f60503_18 (e : Evidence) :
    review check_c7d028f60503_18 e = .refer ↔ directs check_c7d028f60503_18 e :=
  refer_iff check_c7d028f60503_18 e
example : tests check_c7d028f60503_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_8a4430e6e9e7_29 : Rule := ⟨"违反本条例规定，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_8a4430e6e9e7_29 (e : Evidence) :
    review check_8a4430e6e9e7_29 e = .refer ↔ directs check_8a4430e6e9e7_29 e :=
  refer_iff check_8a4430e6e9e7_29 e
example : tests check_8a4430e6e9e7_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二条（节选）　《湖南省小型农田水利条例》对小型农田水利设施的管理、保护和利用另有规定的，从其规定。
另有规定转致核对
-/
def check_d4af416641b6_2 : Rule := ⟨"", "《湖南省小型农田水利条例》对小型农田水利设施的管理、保护和利用", "另有规定", .alternative⟩
theorem rule_d4af416641b6_2 (e : Evidence) :
    review check_d4af416641b6_2 e = .refer ↔ directs check_d4af416641b6_2 e :=
  refer_iff check_d4af416641b6_2 e
example : tests check_d4af416641b6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第三十七条（节选）　违反本条例的行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_dae270e2313d_37 : Rule := ⟨"违反本条例的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_dae270e2313d_37 (e : Evidence) :
    review check_dae270e2313d_37 e = .refer ↔ directs check_dae270e2313d_37 e :=
  refer_iff check_dae270e2313d_37 e
example : tests check_dae270e2313d_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411174c84
原文节选
第十五条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_f565fc4ebdf5_15 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_f565fc4ebdf5_15 (e : Evidence) :
    review check_f565fc4ebdf5_15 e = .refer ↔ directs check_f565fc4ebdf5_15 e :=
  refer_iff check_f565fc4ebdf5_15 e
example : tests check_f565fc4ebdf5_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二条（节选）　在长江干流湖南段河道内从事采砂及其管理，国务院《长江河道采砂管理条例》另有规定的，从其规定。
另有规定转致核对
-/
def check_21f949f58c39_2 : Rule := ⟨"在长江干流湖南段河道内从事采砂及其管理，", "国务院《长江河道采砂管理条例》", "另有规定", .alternative⟩
theorem rule_21f949f58c39_2 (e : Evidence) :
    review check_21f949f58c39_2 e = .refer ↔ directs check_21f949f58c39_2 e :=
  refer_iff check_21f949f58c39_2 e
example : tests check_21f949f58c39_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第十九条（节选）　法律、行政法规对价格鉴证方法另有规定的，从其规定。
另有规定转致核对
-/
def check_1e5077812212_19 : Rule := ⟨"", "法律、行政法规对价格鉴证方法", "另有规定", .alternative⟩
theorem rule_1e5077812212_19 (e : Evidence) :
    review check_1e5077812212_19 e = .refer ↔ directs check_1e5077812212_19 e :=
  refer_iff check_1e5077812212_19 e
example : tests check_1e5077812212_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_6201debd981a_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_6201debd981a_35 (e : Evidence) :
    review check_6201debd981a_35 e = .refer ↔ directs check_6201debd981a_35 e :=
  refer_iff check_6201debd981a_35 e
example : tests check_6201debd981a_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d619e5ea7
原文节选
第三十三条（节选）　违反本条例其他规定，有关法律、法规已作出处罚规定的，从其规定。
处罚转致核对
-/
def check_76716ab7445e_33 : Rule := ⟨"违反本条例其他规定，", "有关法律、法规", "已作出处罚规定", .penalty⟩
theorem rule_76716ab7445e_33 (e : Evidence) :
    review check_76716ab7445e_33 e = .refer ↔ directs check_76716ab7445e_33 e :=
  refer_iff check_76716ab7445e_33 e
example : tests check_76716ab7445e_33 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三十四条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_0e36a742b807_34 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_0e36a742b807_34 (e : Evidence) :
    review check_0e36a742b807_34 e = .refer ↔ directs check_0e36a742b807_34 e :=
  refer_iff check_0e36a742b807_34 e
example : tests check_0e36a742b807_34 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第五十七条（节选）　对违反本条例规定的行为，有关法律、行政法规已经作出法律责任规定的，从其规定。
责任转致核对
-/
def check_7fc5fe70fe96_57 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、行政法规", "已经作出法律责任规定", .liability⟩
theorem rule_7fc5fe70fe96_57 (e : Evidence) :
    review check_7fc5fe70fe96_57 e = .refer ↔ directs check_7fc5fe70fe96_57 e :=
  refer_iff check_7fc5fe70fe96_57 e
example : tests check_7fc5fe70fe96_57 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第五十一条（节选）　对违反邮政管理规定的行为，法律、法规已规定行政处罚的，从其规定。
处罚转致核对
-/
def check_02f218506635_51 : Rule := ⟨"对违反邮政管理规定的行为，", "法律、法规", "已规定行政处罚", .penalty⟩
theorem rule_02f218506635_51 (e : Evidence) :
    review check_02f218506635_51 e = .refer ↔ directs check_02f218506635_51 e :=
  refer_iff check_02f218506635_51 e
example : tests check_02f218506635_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
