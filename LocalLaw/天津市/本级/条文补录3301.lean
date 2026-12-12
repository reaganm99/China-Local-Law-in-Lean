import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十五条（节选）　违反本条例规定，国家法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_f6cb13ad1e55_25 : Rule := ⟨"违反本条例规定，", "国家法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_f6cb13ad1e55_25 (e : Evidence) :
    review check_f6cb13ad1e55_25 e = .refer ↔ directs check_f6cb13ad1e55_25 e :=
  refer_iff check_f6cb13ad1e55_25 e
example : tests check_f6cb13ad1e55_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第六条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_d4c2df3fc5cd_6 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_d4c2df3fc5cd_6 (e : Evidence) :
    review check_d4c2df3fc5cd_6 e = .refer ↔ directs check_d4c2df3fc5cd_6 e :=
  refer_iff check_d4c2df3fc5cd_6 e
example : tests check_d4c2df3fc5cd_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第七十条（节选）　违反本条例规定的行为，法律或者行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_f1fa9058ea0b_70 : Rule := ⟨"违反本条例规定的行为，", "法律或者行政法规", "已规定法律责任", .liability⟩
theorem rule_f1fa9058ea0b_70 (e : Evidence) :
    review check_f1fa9058ea0b_70 e = .refer ↔ directs check_f1fa9058ea0b_70 e :=
  refer_iff check_f1fa9058ea0b_70 e
example : tests check_f1fa9058ea0b_70 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十五条（节选）　违反本条例规定的行为，相关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_6fa23c517bf7_45 : Rule := ⟨"违反本条例规定的行为，", "相关法律、法规", "已有规定", .existing⟩
theorem rule_6fa23c517bf7_45 (e : Evidence) :
    review check_6fa23c517bf7_45 e = .refer ↔ directs check_6fa23c517bf7_45 e :=
  refer_iff check_6fa23c517bf7_45 e
example : tests check_6fa23c517bf7_45 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第五十条（节选）　单位和个人违反本条例规定，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_11b3d906f18f_50 : Rule := ⟨"单位和个人违反本条例规定，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_11b3d906f18f_50 (e : Evidence) :
    review check_11b3d906f18f_50 e = .refer ↔ directs check_11b3d906f18f_50 e :=
  refer_iff check_11b3d906f18f_50 e
example : tests check_11b3d906f18f_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二条（节选）　国家和本市对风景名胜区、自然保护区、地质遗迹保护区等区域管理另有规定的，从其规定。
另有规定转致核对
-/
def check_f36e820925ef_2 : Rule := ⟨"", "国家和本市对风景名胜区、自然保护区、地质遗迹保护区等区域管理", "另有规定", .alternative⟩
theorem rule_f36e820925ef_2 (e : Evidence) :
    review check_f36e820925ef_2 e = .refer ↔ directs check_f36e820925ef_2 e :=
  refer_iff check_f36e820925ef_2 e
example : tests check_f36e820925ef_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文节选
第二十八条（节选）　违反本条例规定的行为，法律或者行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_46b7a8148646_28 : Rule := ⟨"违反本条例规定的行为，", "法律或者行政法规", "已规定法律责任", .liability⟩
theorem rule_46b7a8148646_28 (e : Evidence) :
    review check_46b7a8148646_28 e = .refer ↔ directs check_46b7a8148646_28 e :=
  refer_iff check_46b7a8148646_28 e
example : tests check_46b7a8148646_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第二条（节选）　国家对地方金融监管另有规定的，从其规定。
另有规定转致核对
-/
def check_c6df7d35eabf_2 : Rule := ⟨"", "国家对地方金融监管", "另有规定", .alternative⟩
theorem rule_c6df7d35eabf_2 (e : Evidence) :
    review check_c6df7d35eabf_2 e = .refer ↔ directs check_c6df7d35eabf_2 e :=
  refer_iff check_c6df7d35eabf_2 e
example : tests check_c6df7d35eabf_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十八条（节选）　法律、法规对国家批准的功能区的规划管理另有规定的，从其规定。
另有规定转致核对
-/
def check_c2f1437f4504_88 : Rule := ⟨"", "法律、法规对国家批准的功能区的规划管理", "另有规定", .alternative⟩
theorem rule_c2f1437f4504_88 (e : Evidence) :
    review check_c2f1437f4504_88 e = .refer ↔ directs check_c2f1437f4504_88 e :=
  refer_iff check_c2f1437f4504_88 e
example : tests check_c2f1437f4504_88 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二条（节选）　本市对节约用水、再生水利用另有规定的，从其规定。
另有规定转致核对
-/
def check_bbd99c4fbf77_2 : Rule := ⟨"", "本市对节约用水、再生水利用", "另有规定", .alternative⟩
theorem rule_bbd99c4fbf77_2 (e : Evidence) :
    review check_bbd99c4fbf77_2 e = .refer ↔ directs check_bbd99c4fbf77_2 e :=
  refer_iff check_bbd99c4fbf77_2 e
example : tests check_bbd99c4fbf77_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第十七条（节选）　本市对新生儿等享受待遇时间另有规定的，从其规定。
另有规定转致核对
-/
def check_83ad3ddb4c04_17 : Rule := ⟨"", "本市对新生儿等享受待遇时间", "另有规定", .alternative⟩
theorem rule_83ad3ddb4c04_17 (e : Evidence) :
    review check_83ad3ddb4c04_17 e = .refer ↔ directs check_83ad3ddb4c04_17 e :=
  refer_iff check_83ad3ddb4c04_17 e
example : tests check_83ad3ddb4c04_17 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第五十条（节选）　城市园林绿化管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_2e2c415bb730_50 : Rule := ⟨"城市园林绿化管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_2e2c415bb730_50 (e : Evidence) :
    review check_2e2c415bb730_50 e = .refer ↔ directs check_2e2c415bb730_50 e :=
  refer_iff check_2e2c415bb730_50 e
example : tests check_2e2c415bb730_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第四十九条（节选）　违反本办法规定，《中华人民共和国种子法》和其他相关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_cde4d7109e23_49 : Rule := ⟨"违反本办法规定，", "《中华人民共和国种子法》和其他相关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_cde4d7109e23_49 (e : Evidence) :
    review check_cde4d7109e23_49 e = .refer ↔ directs check_cde4d7109e23_49 e :=
  refer_iff check_cde4d7109e23_49 e
example : tests check_cde4d7109e23_49 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十八条（节选）　法律、法规和国家对家庭医生签约服务另有规定的，从其规定。
另有规定转致核对
-/
def check_6fb6a990c229_18 : Rule := ⟨"", "法律、法规和国家对家庭医生签约服务", "另有规定", .alternative⟩
theorem rule_6fb6a990c229_18 (e : Evidence) :
    review check_6fb6a990c229_18 e = .refer ↔ directs check_6fb6a990c229_18 e :=
  refer_iff check_6fb6a990c229_18 e
example : tests check_6fb6a990c229_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十八条（节选）　法律、行政法规对市场主体登记和监督管理另有规定的，从其规定。
另有规定转致核对
-/
def check_7ca75783b055_18 : Rule := ⟨"", "法律、行政法规对市场主体登记和监督管理", "另有规定", .alternative⟩
theorem rule_7ca75783b055_18 (e : Evidence) :
    review check_7ca75783b055_18 e = .refer ↔ directs check_7ca75783b055_18 e :=
  refer_iff check_7ca75783b055_18 e
example : tests check_7ca75783b055_18 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第二条（节选）　法律、行政法规和国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_59b6e4cc1dc8_2 : Rule := ⟨"", "法律、行政法规和国务院决定", "另有规定", .alternative⟩
theorem rule_59b6e4cc1dc8_2 (e : Evidence) :
    review check_59b6e4cc1dc8_2 e = .refer ↔ directs check_59b6e4cc1dc8_2 e :=
  refer_iff check_59b6e4cc1dc8_2 e
example : tests check_59b6e4cc1dc8_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十三条（节选）　国家对高等学历教育招生另有规定的，从其规定。
另有规定转致核对
-/
def check_34d0618c519f_43 : Rule := ⟨"", "国家对高等学历教育招生", "另有规定", .alternative⟩
theorem rule_34d0618c519f_43 (e : Evidence) :
    review check_34d0618c519f_43 e = .refer ↔ directs check_34d0618c519f_43 e :=
  refer_iff check_34d0618c519f_43 e
example : tests check_34d0618c519f_43 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第五十条（节选）　法律、行政法规对海河流域管理另有规定的，从其规定。
另有规定转致核对
-/
def check_f3f9cd133403_50 : Rule := ⟨"", "法律、行政法规对海河流域管理", "另有规定", .alternative⟩
theorem rule_f3f9cd133403_50 (e : Evidence) :
    review check_f3f9cd133403_50 e = .refer ↔ directs check_f3f9cd133403_50 e :=
  refer_iff check_f3f9cd133403_50 e
example : tests check_f3f9cd133403_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第七十二条（节选）　违反本条例规定的行为，法律或者行政法规已有行政处罚规定的，从其规定；
处罚转致核对
-/
def check_bff3b40f8659_72 : Rule := ⟨"违反本条例规定的行为，", "法律或者行政法规", "已有行政处罚规定", .penalty⟩
theorem rule_bff3b40f8659_72 (e : Evidence) :
    review check_bff3b40f8659_72 e = .refer ↔ directs check_bff3b40f8659_72 e :=
  refer_iff check_bff3b40f8659_72 e
example : tests check_bff3b40f8659_72 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十八条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_97e8557f0368_28 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_97e8557f0368_28 (e : Evidence) :
    review check_97e8557f0368_28 e = .refer ↔ directs check_97e8557f0368_28 e :=
  refer_iff check_97e8557f0368_28 e
example : tests check_97e8557f0368_28 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十七条（节选）　对红色资源中的文物、英雄烈士纪念设施、历史文化名城名镇名村、历史风貌建筑、档案以及非物质文化遗产的保护，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_73ae437a02ae_47 : Rule := ⟨"对红色资源中的文物、英雄烈士纪念设施、历史文化名城名镇名村、历史风貌建筑、档案以及非物质文化遗产的保护，", "法律法规", "已有规定", .existing⟩
theorem rule_73ae437a02ae_47 (e : Evidence) :
    review check_73ae437a02ae_47 e = .refer ↔ directs check_73ae437a02ae_47 e :=
  refer_iff check_73ae437a02ae_47 e
example : tests check_73ae437a02ae_47 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十八条（节选）　法律、行政法规或者国家技术规范另有规定的，从其规定。
另有规定转致核对
-/
def check_a97898b6f428_28 : Rule := ⟨"", "法律、行政法规或者国家技术规范", "另有规定", .alternative⟩
theorem rule_a97898b6f428_28 (e : Evidence) :
    review check_a97898b6f428_28 e = .refer ↔ directs check_a97898b6f428_28 e :=
  refer_iff check_a97898b6f428_28 e
example : tests check_a97898b6f428_28 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五十条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_a97898b6f428_50 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_a97898b6f428_50 (e : Evidence) :
    review check_a97898b6f428_50 e = .refer ↔ directs check_a97898b6f428_50 e :=
  refer_iff check_a97898b6f428_50 e
example : tests check_a97898b6f428_50 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
