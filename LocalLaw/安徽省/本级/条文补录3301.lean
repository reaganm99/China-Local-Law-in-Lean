import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第四十四条（节选）　违反本条例规定的行为，《中华人民共和国价格法》《中华人民共和国电子商务法》等法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_5ab207dc2548_44 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国价格法》《中华人民共和国电子商务法》等法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_5ab207dc2548_44 (e : Evidence) :
    review check_5ab207dc2548_44 e = .refer ↔ directs check_5ab207dc2548_44 e :=
  refer_iff check_5ab207dc2548_44 e
example : tests check_5ab207dc2548_44 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十八条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_638c84fa5d80_18 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_638c84fa5d80_18 (e : Evidence) :
    review check_638c84fa5d80_18 e = .refer ↔ directs check_638c84fa5d80_18 e :=
  refer_iff check_638c84fa5d80_18 e
example : tests check_638c84fa5d80_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第二条（节选）　传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名镇名村保护传承利用，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_83b51928d353_2 : Rule := ⟨"传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名镇名村保护传承利用，", "法律法规", "另有规定", .alternative⟩
theorem rule_83b51928d353_2 (e : Evidence) :
    review check_83b51928d353_2 e = .refer ↔ directs check_83b51928d353_2 e :=
  refer_iff check_83b51928d353_2 e
example : tests check_83b51928d353_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规对处罚另有规定的，从其规定。
处罚转致核对
-/
def check_a3468dc7078a_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规对处罚", "另有规定", .penalty⟩
theorem rule_a3468dc7078a_31 (e : Evidence) :
    review check_a3468dc7078a_31 e = .refer ↔ directs check_a3468dc7078a_31 e :=
  refer_iff check_a3468dc7078a_31 e
example : tests check_a3468dc7078a_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_1397b993d278_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_1397b993d278_2 (e : Evidence) :
    review check_1397b993d278_2 e = .refer ↔ directs check_1397b993d278_2 e :=
  refer_iff check_1397b993d278_2 e
example : tests check_1397b993d278_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十九条（节选）　法律、法规对专业规划编制、审批另有规定的，从其规定。
另有规定转致核对
-/
def check_c6e0413dde15_19 : Rule := ⟨"", "法律、法规对专业规划编制、审批", "另有规定", .alternative⟩
theorem rule_c6e0413dde15_19 (e : Evidence) :
    review check_c6e0413dde15_19 e = .refer ↔ directs check_c6e0413dde15_19 e :=
  refer_iff check_c6e0413dde15_19 e
example : tests check_c6e0413dde15_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十一条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_45e59abc919f_41 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_45e59abc919f_41 (e : Evidence) :
    review check_45e59abc919f_41 e = .refer ↔ directs check_45e59abc919f_41 e :=
  refer_iff check_45e59abc919f_41 e
example : tests check_45e59abc919f_41 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第五十一条（节选）　违反本条例的行为，法律法规对责任追究已有规定的，从其规定。
已有规定转致核对
-/
def check_45e59abc919f_51 : Rule := ⟨"违反本条例的行为，", "法律法规对责任追究", "已有规定", .existing⟩
theorem rule_45e59abc919f_51 (e : Evidence) :
    review check_45e59abc919f_51 e = .refer ↔ directs check_45e59abc919f_51 e :=
  refer_iff check_45e59abc919f_51 e
example : tests check_45e59abc919f_51 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第三十九条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_df2309c455d7_39 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_df2309c455d7_39 (e : Evidence) :
    review check_df2309c455d7_39 e = .refer ↔ directs check_df2309c455d7_39 e :=
  refer_iff check_df2309c455d7_39 e
example : tests check_df2309c455d7_39 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第三十六条（节选）　违反本办法规定，《中华人民共和国慈善法》和其他法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_60c3ae8f77e9_36 : Rule := ⟨"违反本办法规定，", "《中华人民共和国慈善法》和其他法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_60c3ae8f77e9_36 (e : Evidence) :
    review check_60c3ae8f77e9_36 e = .refer ↔ directs check_60c3ae8f77e9_36 e :=
  refer_iff check_60c3ae8f77e9_36 e
example : tests check_60c3ae8f77e9_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十一条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_88171c16cdfe_21 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_88171c16cdfe_21 (e : Evidence) :
    review check_88171c16cdfe_21 e = .refer ↔ directs check_88171c16cdfe_21 e :=
  refer_iff check_88171c16cdfe_21 e
example : tests check_88171c16cdfe_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第三十二条（节选）　涉及引江济淮工程有关航道建设、养护和保护，《安徽省引江济淮工程管理和保护条例》已有规定的，从其规定。
已有规定转致核对
-/
def check_b3248b2e4633_32 : Rule := ⟨"涉及引江济淮工程有关航道建设、养护和保护，", "《安徽省引江济淮工程管理和保护条例》", "已有规定", .existing⟩
theorem rule_b3248b2e4633_32 (e : Evidence) :
    review check_b3248b2e4633_32 e = .refer ↔ directs check_b3248b2e4633_32 e :=
  refer_iff check_b3248b2e4633_32 e
example : tests check_b3248b2e4633_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第四十三条（节选）　审计机关不得将其职责范围内的审计事项委托社会审计机构办理，法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_21f3867fc71d_43 : Rule := ⟨"审计机关不得将其职责范围内的审计事项委托社会审计机构办理，", "法律、行政法规", "另有规定", .alternative⟩
theorem rule_21f3867fc71d_43 (e : Evidence) :
    review check_21f3867fc71d_43 e = .refer ↔ directs check_21f3867fc71d_43 e :=
  refer_iff check_21f3867fc71d_43 e
example : tests check_21f3867fc71d_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二条（节选）　供电、供水、燃气、热力、园林绿化、市容环卫、通信、国防、消防、防洪、广播电视、轨道交通、公路、道路交通安全等其他公共设施的管理，法律法规有特别规定的，从其规定。
已有规定转致核对
-/
def check_e721475e534e_2 : Rule := ⟨"供电、供水、燃气、热力、园林绿化、市容环卫、通信、国防、消防、防洪、广播电视、轨道交通、公路、道路交通安全等其他公共设施的管理，", "法律法规", "有特别规定", .existing⟩
theorem rule_e721475e534e_2 (e : Evidence) :
    review check_e721475e534e_2 e = .refer ↔ directs check_e721475e534e_2 e :=
  refer_iff check_e721475e534e_2 e
example : tests check_e721475e534e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二条（节选）　法律、行政法规对建设工程和建筑市场监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_7e4076edc1b0_2 : Rule := ⟨"", "法律、行政法规对建设工程和建筑市场监督管理", "另有规定", .alternative⟩
theorem rule_7e4076edc1b0_2 (e : Evidence) :
    review check_7e4076edc1b0_2 e = .refer ↔ directs check_7e4076edc1b0_2 e :=
  refer_iff check_7e4076edc1b0_2 e
example : tests check_7e4076edc1b0_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十五条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_679c8df46a00_25 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_679c8df46a00_25 (e : Evidence) :
    review check_679c8df46a00_25 e = .refer ↔ directs check_679c8df46a00_25 e :=
  refer_iff check_679c8df46a00_25 e
example : tests check_679c8df46a00_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_2aa9dca3357f_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_2aa9dca3357f_2 (e : Evidence) :
    review check_2aa9dca3357f_2 e = .refer ↔ directs check_2aa9dca3357f_2 e :=
  refer_iff check_2aa9dca3357f_2 e
example : tests check_2aa9dca3357f_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第四十二条（节选）　违反本条例规定，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_4cf22a455649_42 : Rule := ⟨"违反本条例规定，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_4cf22a455649_42 (e : Evidence) :
    review check_4cf22a455649_42 e = .refer ↔ directs check_4cf22a455649_42 e :=
  refer_iff check_4cf22a455649_42 e
example : tests check_4cf22a455649_42 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第二条（节选）　矿区生态保护修复涉及生态保护红线和自然保护地等重要生态空间保护、耕地与林地保护、水土保持、污染防治等，法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_113bc7058f59_2 : Rule := ⟨"矿区生态保护修复涉及生态保护红线和自然保护地等重要生态空间保护、耕地与林地保护、水土保持、污染防治等，", "法律、行政法规", "另有规定", .alternative⟩
theorem rule_113bc7058f59_2 (e : Evidence) :
    review check_113bc7058f59_2 e = .refer ↔ directs check_113bc7058f59_2 e :=
  refer_iff check_113bc7058f59_2 e
example : tests check_113bc7058f59_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十八条（节选）　法律、行政法规对决定行政处罚机关另有规定的，从其规定。
另有规定转致核对
-/
def check_e8ba5ef856ed_38 : Rule := ⟨"", "法律、行政法规对决定行政处罚机关", "另有规定", .alternative⟩
theorem rule_e8ba5ef856ed_38 (e : Evidence) :
    review check_e8ba5ef856ed_38 e = .refer ↔ directs check_e8ba5ef856ed_38 e :=
  refer_iff check_e8ba5ef856ed_38 e
example : tests check_e8ba5ef856ed_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二条（节选）　有关法律、法规对饮用水水源和风景名胜区保护另有规定的，从其规定。
另有规定转致核对
-/
def check_f2a9deaf6849_2 : Rule := ⟨"", "有关法律、法规对饮用水水源和风景名胜区保护", "另有规定", .alternative⟩
theorem rule_f2a9deaf6849_2 (e : Evidence) :
    review check_f2a9deaf6849_2 e = .refer ↔ directs check_f2a9deaf6849_2 e :=
  refer_iff check_f2a9deaf6849_2 e
example : tests check_f2a9deaf6849_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
