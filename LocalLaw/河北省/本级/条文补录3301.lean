import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_cf896130120c_56 : Rule := ⟨"违反本条例规定的其他行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_cf896130120c_56 (e : Evidence) :
    review check_cf896130120c_56 e = .refer ↔ directs check_cf896130120c_56 e :=
  refer_iff check_cf896130120c_56 e
example : tests check_cf896130120c_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第六十条（节选）　违反本条例规定，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_c9b994ca9f88_60 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_c9b994ca9f88_60 (e : Evidence) :
    review check_c9b994ca9f88_60 e = .refer ↔ directs check_c9b994ca9f88_60 e :=
  refer_iff check_c9b994ca9f88_60 e
example : tests check_c9b994ca9f88_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_91cccdceef71_55 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_91cccdceef71_55 (e : Evidence) :
    review check_91cccdceef71_55 e = .refer ↔ directs check_91cccdceef71_55 e :=
  refer_iff check_91cccdceef71_55 e
example : tests check_91cccdceef71_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_2d3df403292f_46 : Rule := ⟨"违反本条例规定的其他行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_2d3df403292f_46 (e : Evidence) :
    review check_2d3df403292f_46 e = .refer ↔ directs check_2d3df403292f_46 e :=
  refer_iff check_2d3df403292f_46 e
example : tests check_2d3df403292f_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_d0deee9a156b_51 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_d0deee9a156b_51 (e : Evidence) :
    review check_d0deee9a156b_51 e = .refer ↔ directs check_d0deee9a156b_51 e :=
  refer_iff check_d0deee9a156b_51 e
example : tests check_d0deee9a156b_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第二条（节选）　国家对金融监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_62e00ae2e86d_2 : Rule := ⟨"", "国家对金融监督管理", "另有规定", .alternative⟩
theorem rule_62e00ae2e86d_2 (e : Evidence) :
    review check_62e00ae2e86d_2 e = .refer ↔ directs check_62e00ae2e86d_2 e :=
  refer_iff check_62e00ae2e86d_2 e
example : tests check_62e00ae2e86d_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二条（节选）　建设工程的勘察设计管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_edd9a7f1d50c_2 : Rule := ⟨"建设工程的勘察设计管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_edd9a7f1d50c_2 (e : Evidence) :
    review check_edd9a7f1d50c_2 e = .refer ↔ directs check_edd9a7f1d50c_2 e :=
  refer_iff check_edd9a7f1d50c_2 e
example : tests check_edd9a7f1d50c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十八条（节选）　法律、行政法规对专项规划编制和审批另有规定的，从其规定。
另有规定转致核对
-/
def check_0713ee63705a_18 : Rule := ⟨"", "法律、行政法规对专项规划编制和审批", "另有规定", .alternative⟩
theorem rule_0713ee63705a_18 (e : Evidence) :
    review check_0713ee63705a_18 e = .refer ↔ directs check_0713ee63705a_18 e :=
  refer_iff check_0713ee63705a_18 e
example : tests check_0713ee63705a_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第六十四条（节选）　违反本条例规定的其他行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_c9a2d7f9d701_64 : Rule := ⟨"违反本条例规定的其他行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_c9a2d7f9d701_64 (e : Evidence) :
    review check_c9a2d7f9d701_64 e = .refer ↔ directs check_c9a2d7f9d701_64 e :=
  refer_iff check_c9a2d7f9d701_64 e
example : tests check_c9a2d7f9d701_64 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第五十条（节选）　法律或者行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_8362e02d1fea_50 : Rule := ⟨"", "法律或者行政法规", "另有规定", .alternative⟩
theorem rule_8362e02d1fea_50 (e : Evidence) :
    review check_8362e02d1fea_50 e = .refer ↔ directs check_8362e02d1fea_50 e :=
  refer_iff check_8362e02d1fea_50 e
example : tests check_8362e02d1fea_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第三十三条（节选）　违反本条例规定的其他行为，有关法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_e3ca36c8df5f_33 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "已规定法律责任", .liability⟩
theorem rule_e3ca36c8df5f_33 (e : Evidence) :
    review check_e3ca36c8df5f_33 e = .refer ↔ directs check_e3ca36c8df5f_33 e :=
  refer_iff check_e3ca36c8df5f_33 e
example : tests check_e3ca36c8df5f_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_d5f07b27a876_53 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_d5f07b27a876_53 (e : Evidence) :
    review check_d5f07b27a876_53 e = .refer ↔ directs check_d5f07b27a876_53 e :=
  refer_iff check_d5f07b27a876_53 e
example : tests check_d5f07b27a876_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十五条（节选）　国家对档案开放的权限另有规定的，从其规定。
另有规定转致核对
-/
def check_eba6ccc7c2d7_35 : Rule := ⟨"", "国家对档案开放的权限", "另有规定", .alternative⟩
theorem rule_eba6ccc7c2d7_35 (e : Evidence) :
    review check_eba6ccc7c2d7_35 e = .refer ↔ directs check_eba6ccc7c2d7_35 e :=
  refer_iff check_eba6ccc7c2d7_35 e
example : tests check_eba6ccc7c2d7_35 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第六十一条（节选）　违反本条例规定的行为，《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_eba6ccc7c2d7_61 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_eba6ccc7c2d7_61 (e : Evidence) :
    review check_eba6ccc7c2d7_61 e = .refer ↔ directs check_eba6ccc7c2d7_61 e :=
  refer_iff check_eba6ccc7c2d7_61 e
example : tests check_eba6ccc7c2d7_61 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四十八条（节选）　违反本条例规定的行为，《中华人民共和国节约能源法》、《民用建筑节能条例》等法律、行政法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_b8f215997880_48 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国节约能源法》、《民用建筑节能条例》等法律、行政法规", "已有行政处罚规定", .penalty⟩
theorem rule_b8f215997880_48 (e : Evidence) :
    review check_b8f215997880_48 e = .refer ↔ directs check_b8f215997880_48 e :=
  refer_iff check_b8f215997880_48 e
example : tests check_b8f215997880_48 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第三十九条（节选）　违反本条例规定的行为，有关法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_31b9e74b77e8_39 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_31b9e74b77e8_39 (e : Evidence) :
    review check_31b9e74b77e8_39 e = .refer ↔ directs check_31b9e74b77e8_39 e :=
  refer_iff check_31b9e74b77e8_39 e
example : tests check_31b9e74b77e8_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_e832468b6ebf_70 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_e832468b6ebf_70 (e : Evidence) :
    review check_e832468b6ebf_70 e = .refer ↔ directs check_e832468b6ebf_70 e :=
  refer_iff check_e832468b6ebf_70 e
example : tests check_e832468b6ebf_70 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第五十三条（节选）　违反本条例规定的其他行为，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_abfd3a490c9c_53 : Rule := ⟨"违反本条例规定的其他行为，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_abfd3a490c9c_53 (e : Evidence) :
    review check_abfd3a490c9c_53 e = .refer ↔ directs check_abfd3a490c9c_53 e :=
  refer_iff check_abfd3a490c9c_53 e
example : tests check_abfd3a490c9c_53 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第八十条（节选）　违反本条例规定，法律法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_11bc839b1335_80 : Rule := ⟨"违反本条例规定，", "法律法规对法律责任", "已有规定", .liability⟩
theorem rule_11bc839b1335_80 (e : Evidence) :
    review check_11bc839b1335_80 e = .refer ↔ directs check_11bc839b1335_80 e :=
  refer_iff check_11bc839b1335_80 e
example : tests check_11bc839b1335_80 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_7cba8fe9d43a_63 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_7cba8fe9d43a_63 (e : Evidence) :
    review check_7cba8fe9d43a_63 e = .refer ↔ directs check_7cba8fe9d43a_63 e :=
  refer_iff check_7cba8fe9d43a_63 e
example : tests check_7cba8fe9d43a_63 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第八十四条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_072129e34398_84 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_072129e34398_84 (e : Evidence) :
    review check_072129e34398_84 e = .refer ↔ directs check_072129e34398_84 e :=
  refer_iff check_072129e34398_84 e
example : tests check_072129e34398_84 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三条（节选）　法律、行政法规或者国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_1479882e7e1d_3 : Rule := ⟨"", "法律、行政法规或者国务院", "另有规定", .alternative⟩
theorem rule_1479882e7e1d_3 (e : Evidence) :
    review check_1479882e7e1d_3 e = .refer ↔ directs check_1479882e7e1d_3 e :=
  refer_iff check_1479882e7e1d_3 e
example : tests check_1479882e7e1d_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第二条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_995bdd4c388d_2 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_995bdd4c388d_2 (e : Evidence) :
    review check_995bdd4c388d_2 e = .refer ↔ directs check_995bdd4c388d_2 e :=
  refer_iff check_995bdd4c388d_2 e
example : tests check_995bdd4c388d_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第七十五条（节选）　违反本条例规定的行为，《中华人民共和国水法》、《取水许可和水资源费征收管理条例》等法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_353a25516855_75 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国水法》、《取水许可和水资源费征收管理条例》等法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_353a25516855_75 (e : Evidence) :
    review check_353a25516855_75 e = .refer ↔ directs check_353a25516855_75 e :=
  refer_iff check_353a25516855_75 e
example : tests check_353a25516855_75 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第四十四条（节选）　法律、行政法规对处罚机关另有规定的，从其规定。
另有规定转致核对
-/
def check_e319d6a5d829_44 : Rule := ⟨"", "法律、行政法规对处罚机关", "另有规定", .alternative⟩
theorem rule_e319d6a5d829_44 (e : Evidence) :
    review check_e319d6a5d829_44 e = .refer ↔ directs check_e319d6a5d829_44 e :=
  refer_iff check_e319d6a5d829_44 e
example : tests check_e319d6a5d829_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第五十五条（节选）　违反本条例规定，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_7508e01623e8_55 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_7508e01623e8_55 (e : Evidence) :
    review check_7508e01623e8_55 e = .refer ↔ directs check_7508e01623e8_55 e :=
  refer_iff check_7508e01623e8_55 e
example : tests check_7508e01623e8_55 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_b7359f663cf3_63 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_b7359f663cf3_63 (e : Evidence) :
    review check_b7359f663cf3_63 e = .refer ↔ directs check_b7359f663cf3_63 e :=
  refer_iff check_b7359f663cf3_63 e
example : tests check_b7359f663cf3_63 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
