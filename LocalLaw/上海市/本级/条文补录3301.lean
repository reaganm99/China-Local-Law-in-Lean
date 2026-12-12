import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文节选
第二十八条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_762eb46939fe_28 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_762eb46939fe_28 (e : Evidence) :
    review check_762eb46939fe_28 e = .refer ↔ directs check_762eb46939fe_28 e :=
  refer_iff check_762eb46939fe_28 e
example : tests check_762eb46939fe_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第二条（节选）　国家对会展业和会展活动管理另有规定的，从其规定。
另有规定转致核对
-/
def check_56181f5cf451_2 : Rule := ⟨"", "国家对会展业和会展活动管理", "另有规定", .alternative⟩
theorem rule_56181f5cf451_2 (e : Evidence) :
    review check_56181f5cf451_2 e = .refer ↔ directs check_56181f5cf451_2 e :=
  refer_iff check_56181f5cf451_2 e
example : tests check_56181f5cf451_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第三十六条（节选）　违反本条例的规定，法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_bcdf40d25b74_36 : Rule := ⟨"违反本条例的规定，", "法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_bcdf40d25b74_36 (e : Evidence) :
    review check_bcdf40d25b74_36 e = .refer ↔ directs check_bcdf40d25b74_36 e :=
  refer_iff check_bcdf40d25b74_36 e
example : tests check_bcdf40d25b74_36 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十七条（节选）　国家和本市对新生儿等特殊群体参加城乡居民基本医疗保险以及缴费、待遇享受另有规定的，从其规定。
另有规定转致核对
-/
def check_ce5b2d44e722_17 : Rule := ⟨"", "国家和本市对新生儿等特殊群体参加城乡居民基本医疗保险以及缴费、待遇享受", "另有规定", .alternative⟩
theorem rule_ce5b2d44e722_17 (e : Evidence) :
    review check_ce5b2d44e722_17 e = .refer ↔ directs check_ce5b2d44e722_17 e :=
  refer_iff check_ce5b2d44e722_17 e
example : tests check_ce5b2d44e722_17 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第三十八条（节选）　法律、法规或者国家另有规定的，从其规定。
另有规定转致核对
-/
def check_99fe222c87bb_38 : Rule := ⟨"", "法律、法规或者国家", "另有规定", .alternative⟩
theorem rule_99fe222c87bb_38 (e : Evidence) :
    review check_99fe222c87bb_38 e = .refer ↔ directs check_99fe222c87bb_38 e :=
  refer_iff check_99fe222c87bb_38 e
example : tests check_99fe222c87bb_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第二十五条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_0cdb7b1f3301_25 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_0cdb7b1f3301_25 (e : Evidence) :
    review check_0cdb7b1f3301_25 e = .refer ↔ directs check_0cdb7b1f3301_25 e :=
  refer_iff check_0cdb7b1f3301_25 e
example : tests check_0cdb7b1f3301_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第二十七条（节选）　违反本条例有关规定的行为，《中华人民共和国国防教育法》和其他法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0da91c4e8402_27 : Rule := ⟨"违反本条例有关规定的行为，", "《中华人民共和国国防教育法》和其他法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_0da91c4e8402_27 (e : Evidence) :
    review check_0da91c4e8402_27 e = .refer ↔ directs check_0da91c4e8402_27 e :=
  refer_iff check_0da91c4e8402_27 e
example : tests check_0da91c4e8402_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第三十条（节选）　违反本条例规定的行为，《中华人民共和国城乡规划法》及其他法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_4e0a855a74b7_30 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国城乡规划法》及其他法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_4e0a855a74b7_30 (e : Evidence) :
    review check_4e0a855a74b7_30 e = .refer ↔ directs check_4e0a855a74b7_30 e :=
  refer_iff check_4e0a855a74b7_30 e
example : tests check_4e0a855a74b7_30 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第二条（节选）　国家对地方金融监督管理另有规定的，从其规定；
另有规定转致核对
-/
def check_973b23b2ff80_2 : Rule := ⟨"", "国家对地方金融监督管理", "另有规定", .alternative⟩
theorem rule_973b23b2ff80_2 (e : Evidence) :
    review check_973b23b2ff80_2 e = .refer ↔ directs check_973b23b2ff80_2 e :=
  refer_iff check_973b23b2ff80_2 e
example : tests check_973b23b2ff80_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第五十条（节选）　法律、行政法规或者国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_c9d2e14e3855_50 : Rule := ⟨"", "法律、行政法规或者国务院", "另有规定", .alternative⟩
theorem rule_c9d2e14e3855_50 (e : Evidence) :
    review check_c9d2e14e3855_50 e = .refer ↔ directs check_c9d2e14e3855_50 e :=
  refer_iff check_c9d2e14e3855_50 e
example : tests check_c9d2e14e3855_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第七十四条（节选）　违反本条例规定的行为，法律和行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_8cf39f0bccc5_74 : Rule := ⟨"违反本条例规定的行为，", "法律和行政法规", "已有处罚规定", .penalty⟩
theorem rule_8cf39f0bccc5_74 (e : Evidence) :
    review check_8cf39f0bccc5_74 e = .refer ↔ directs check_8cf39f0bccc5_74 e :=
  refer_iff check_8cf39f0bccc5_74 e
example : tests check_8cf39f0bccc5_74 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第九十条（节选）　法律、行政法规另有规定的，从其规定。
另有规定转致核对
-/
def check_73ae098bb7c2_90 : Rule := ⟨"", "法律、行政法规", "另有规定", .alternative⟩
theorem rule_73ae098bb7c2_90 (e : Evidence) :
    review check_73ae098bb7c2_90 e = .refer ↔ directs check_73ae098bb7c2_90 e :=
  refer_iff check_73ae098bb7c2_90 e
example : tests check_73ae098bb7c2_90 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第六十六条（节选）　旅游经营者及其从业人员违反旅游经营管理的规定，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_e522a675232f_66 : Rule := ⟨"旅游经营者及其从业人员违反旅游经营管理的规定，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_e522a675232f_66 (e : Evidence) :
    review check_e522a675232f_66 e = .refer ↔ directs check_e522a675232f_66 e :=
  refer_iff check_e522a675232f_66 e
example : tests check_e522a675232f_66 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第二条（节选）　法律、法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_374ee63cd649_2 : Rule := ⟨"", "法律、法规和国家", "另有规定", .alternative⟩
theorem rule_374ee63cd649_2 (e : Evidence) :
    review check_374ee63cd649_2 e = .refer ↔ directs check_374ee63cd649_2 e :=
  refer_iff check_374ee63cd649_2 e
example : tests check_374ee63cd649_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二条（节选）　法律、行政法规和国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_d4b3f4024383_2 : Rule := ⟨"", "法律、行政法规和国务院决定", "另有规定", .alternative⟩
theorem rule_d4b3f4024383_2 (e : Evidence) :
    review check_d4b3f4024383_2 e = .refer ↔ directs check_d4b3f4024383_2 e :=
  refer_iff check_d4b3f4024383_2 e
example : tests check_d4b3f4024383_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第四十条（节选）　企业事业单位或者其他组织、个体工商户违反本条例规定，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_09241ef1afe9_40 : Rule := ⟨"企业事业单位或者其他组织、个体工商户违反本条例规定，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_09241ef1afe9_40 (e : Evidence) :
    review check_09241ef1afe9_40 e = .refer ↔ directs check_09241ef1afe9_40 e :=
  refer_iff check_09241ef1afe9_40 e
example : tests check_09241ef1afe9_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二条（节选）　法律、行政法规对行业协会商会另有规定的，从其规定。
另有规定转致核对
-/
def check_3795c534d58a_2 : Rule := ⟨"", "法律、行政法规对行业协会商会", "另有规定", .alternative⟩
theorem rule_3795c534d58a_2 (e : Evidence) :
    review check_3795c534d58a_2 e = .refer ↔ directs check_3795c534d58a_2 e :=
  refer_iff check_3795c534d58a_2 e
example : tests check_3795c534d58a_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十七条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a0188ff8101d_47 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_a0188ff8101d_47 (e : Evidence) :
    review check_a0188ff8101d_47 e = .refer ↔ directs check_a0188ff8101d_47 e :=
  refer_iff check_a0188ff8101d_47 e
example : tests check_a0188ff8101d_47 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第六十八条（节选）　国家和本市对中国（上海）自由贸易试验区临港新片区另有规定的，从其规定。
另有规定转致核对
-/
def check_61edc11408c6_68 : Rule := ⟨"", "国家和本市对中国（上海）自由贸易试验区临港新片区", "另有规定", .alternative⟩
theorem rule_61edc11408c6_68 (e : Evidence) :
    review check_61edc11408c6_68 e = .refer ↔ directs check_61edc11408c6_68 e :=
  refer_iff check_61edc11408c6_68 e
example : tests check_61edc11408c6_68 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
