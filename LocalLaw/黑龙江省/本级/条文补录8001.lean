import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第六十二条（节选）　法律、行政法规对中医药有规定的，依照其规定。
另有规定援引核对
-/
def check_ff926fcc50f5_62 : Rule :=
  ⟨"", "法律、行政法规对中医药有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_ff926fcc50f5_62 (e : Evidence) :
    review check_ff926fcc50f5_62 e = branch check_ff926fcc50f5_62 ↔ matched check_ff926fcc50f5_62 e :=
  branch_iff check_ff926fcc50f5_62 e
example : tests check_ff926fcc50f5_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八十二条（节选）　法律、法规和规章对物业管理有规定的，依照其规定。
另有规定援引核对
-/
def check_e2ed5c52b1e0_82 : Rule :=
  ⟨"", "法律、法规和规章对物业管理有规定", "的，依照其规定", .law, [.regulation, .rules], true⟩
theorem rule_e2ed5c52b1e0_82 (e : Evidence) :
    review check_e2ed5c52b1e0_82 e = branch check_e2ed5c52b1e0_82 ↔ matched check_e2ed5c52b1e0_82 e :=
  branch_iff check_e2ed5c52b1e0_82 e
example : tests check_e2ed5c52b1e0_82 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第十五条（节选）　除法律、行政法规另有规定外，凡能通过共享获取的公共数据，公共管理和服务机构不得重复采集。
另有规定例外核对
-/
def check_c60da1b0126d_15 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，凡能通过共享获取的公共数据，公共管理和服务机构不得重复采集", .law, [.administrative], false⟩
theorem rule_c60da1b0126d_15 (e : Evidence) :
    review check_c60da1b0126d_15 e = branch check_c60da1b0126d_15 ↔ matched check_c60da1b0126d_15 e :=
  branch_iff check_c60da1b0126d_15 e
example : tests check_c60da1b0126d_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_c60da1b0126d_66 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_c60da1b0126d_66 (e : Evidence) :
    review check_c60da1b0126d_66 e = branch check_c60da1b0126d_66 ↔ matched check_c60da1b0126d_66 e :=
  branch_iff check_c60da1b0126d_66 e
example : tests check_c60da1b0126d_66 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第五十五条（节选）　法律、行政法规对农村集体资产、农村集体经济组织管理另有规定的，从其规定。
另有规定援引核对
-/
def check_dfdb2f762c2a_55 : Rule :=
  ⟨"", "法律、行政法规对农村集体资产、农村集体经济组织管理另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_dfdb2f762c2a_55 (e : Evidence) :
    review check_dfdb2f762c2a_55 e = branch check_dfdb2f762c2a_55 ↔ matched check_dfdb2f762c2a_55 e :=
  branch_iff check_dfdb2f762c2a_55 e
example : tests check_dfdb2f762c2a_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第七条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_a7757cac9279_7 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_a7757cac9279_7 (e : Evidence) :
    review check_a7757cac9279_7 e = branch check_a7757cac9279_7 ↔ matched check_a7757cac9279_7 e :=
  branch_iff check_a7757cac9279_7 e
example : tests check_a7757cac9279_7 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第四十二条（节选）　违反本条例规定应当承担法律责任，有关法律、法规已有规定的，从其规定。
另有规定援引核对
-/
def check_0a5e361c8c30_42 : Rule :=
  ⟨"违反本条例规定应当承担法律责任，", "有关法律、法规已有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_0a5e361c8c30_42 (e : Evidence) :
    review check_0a5e361c8c30_42 e = branch check_0a5e361c8c30_42 ↔ matched check_0a5e361c8c30_42 e :=
  branch_iff check_0a5e361c8c30_42 e
example : tests check_0a5e361c8c30_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第十六条（节选）　任何单位在录用职工时，应当尊重妇女的就业权利，不得以性别为由拒绝录用妇女或者提高妇女的录用标准，国家另有规定的除外。
另有规定例外核对
-/
def check_2e9ac0e0265f_16 : Rule :=
  ⟨"任何单位在录用职工时，应当尊重妇女的就业权利，不得以性别为由拒绝录用妇女或者提高妇女的录用标准，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_2e9ac0e0265f_16 (e : Evidence) :
    review check_2e9ac0e0265f_16 e = branch check_2e9ac0e0265f_16 ↔ matched check_2e9ac0e0265f_16 e :=
  branch_iff check_2e9ac0e0265f_16 e
example : tests check_2e9ac0e0265f_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第二十四条（节选）　国家另有规定的按其规定执行。
另有规定援引核对
-/
def check_d2e42380659c_24 : Rule :=
  ⟨"", "国家另有规定", "的按其规定执行", .state, [], true⟩
theorem rule_d2e42380659c_24 (e : Evidence) :
    review check_d2e42380659c_24 e = branch check_d2e42380659c_24 ↔ matched check_d2e42380659c_24 e :=
  branch_iff check_d2e42380659c_24 e
example : tests check_d2e42380659c_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第二条（节选）　法律、行政法规对工会组织和工会工作另有规定的，从其规定。
另有规定援引核对
-/
def check_d15cef4cd80c_2 : Rule :=
  ⟨"", "法律、行政法规对工会组织和工会工作另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_d15cef4cd80c_2 (e : Evidence) :
    review check_d15cef4cd80c_2 e = branch check_d15cef4cd80c_2 ↔ matched check_d15cef4cd80c_2 e :=
  branch_iff check_d15cef4cd80c_2 e
example : tests check_d15cef4cd80c_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第五十九条（节选）　法律、行政法规对建筑活动和建筑市场管理另有规定的，依照其规定。
另有规定援引核对
-/
def check_ad3088d52116_59 : Rule :=
  ⟨"", "法律、行政法规对建筑活动和建筑市场管理另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_ad3088d52116_59 (e : Evidence) :
    review check_ad3088d52116_59 e = branch check_ad3088d52116_59 ↔ matched check_ad3088d52116_59 e :=
  branch_iff check_ad3088d52116_59 e
example : tests check_ad3088d52116_59 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第四十三条（节选）　法律、行政法规对教育督导另有规定的，依照其规定。
另有规定援引核对
-/
def check_48947e66ee34_43 : Rule :=
  ⟨"", "法律、行政法规对教育督导另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_48947e66ee34_43 (e : Evidence) :
    review check_48947e66ee34_43 e = branch check_48947e66ee34_43 ↔ matched check_48947e66ee34_43 e :=
  branch_iff check_48947e66ee34_43 e
example : tests check_48947e66ee34_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十六条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_ed5cd00fb3b2_56 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_ed5cd00fb3b2_56 (e : Evidence) :
    review check_ed5cd00fb3b2_56 e = branch check_ed5cd00fb3b2_56 ↔ matched check_ed5cd00fb3b2_56 e :=
  branch_iff check_ed5cd00fb3b2_56 e
example : tests check_ed5cd00fb3b2_56 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第二十三条（节选）　除法律法规另有规定外，可以赋予职务成果完成人知识产权的所有权或者长期使用权，并就收益分配方式、分配比例以及争议解决方法作出约定。
另有规定例外核对
-/
def check_7035628d2f11_23 : Rule :=
  ⟨"除", "法律法规另有规定", "外，可以赋予职务成果完成人知识产权的所有权或者长期使用权，并就收益分配方式、分配比例以及争议解决方法作出约定", .law, [.regulation], false⟩
theorem rule_7035628d2f11_23 (e : Evidence) :
    review check_7035628d2f11_23 e = branch check_7035628d2f11_23 ↔ matched check_7035628d2f11_23 e :=
  branch_iff check_7035628d2f11_23 e
example : tests check_7035628d2f11_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十条（节选）　除法律、法规另有规定外，一般社会矛盾纠纷调解期限为十五日；
另有规定例外核对
-/
def check_982cf178c284_50 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，一般社会矛盾纠纷调解期限为十五日", .law, [.regulation], false⟩
theorem rule_982cf178c284_50 (e : Evidence) :
    review check_982cf178c284_50 e = branch check_982cf178c284_50 ↔ matched check_982cf178c284_50 e :=
  branch_iff check_982cf178c284_50 e
example : tests check_982cf178c284_50 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二条（节选）　法律、行政法规对调解工作和有关活动另有规定的，从其规定。
另有规定援引核对
-/
def check_018ffe94b876_2 : Rule :=
  ⟨"", "法律、行政法规对调解工作和有关活动另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_018ffe94b876_2 (e : Evidence) :
    review check_018ffe94b876_2 e = branch check_018ffe94b876_2 ↔ matched check_018ffe94b876_2 e :=
  branch_iff check_018ffe94b876_2 e
example : tests check_018ffe94b876_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
