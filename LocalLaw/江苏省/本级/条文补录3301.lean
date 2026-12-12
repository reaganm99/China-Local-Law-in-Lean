import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第六条（节选）　法律、行政法规对继续教育管理另有规定的，从其规定。
另有规定转致核对
-/
def check_f57fb986f099_6 : Rule := ⟨"", "法律、行政法规对继续教育管理", "另有规定", .alternative⟩
theorem rule_f57fb986f099_6 (e : Evidence) :
    review check_f57fb986f099_6 e = .refer ↔ directs check_f57fb986f099_6 e :=
  refer_iff check_f57fb986f099_6 e
example : tests check_f57fb986f099_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十三条（节选）　违反本条例其他规定，法律、行政法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_e1ae4f51926f_73 : Rule := ⟨"违反本条例其他规定，", "法律、行政法规", "有处罚规定", .penalty⟩
theorem rule_e1ae4f51926f_73 (e : Evidence) :
    review check_e1ae4f51926f_73 e = .refer ↔ directs check_e1ae4f51926f_73 e :=
  refer_iff check_e1ae4f51926f_73 e
example : tests check_e1ae4f51926f_73 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第七十七条（节选）　法律、法规对高速公路有特别规定的，从其规定。
已有规定转致核对
-/
def check_e1ae4f51926f_77 : Rule := ⟨"", "法律、法规对高速公路", "有特别规定", .existing⟩
theorem rule_e1ae4f51926f_77 (e : Evidence) :
    review check_e1ae4f51926f_77 e = .refer ↔ directs check_e1ae4f51926f_77 e :=
  refer_iff check_e1ae4f51926f_77 e
example : tests check_e1ae4f51926f_77 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第二十一条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_10687ce7411d_21 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_10687ce7411d_21 (e : Evidence) :
    review check_10687ce7411d_21 e = .refer ↔ directs check_10687ce7411d_21 e :=
  refer_iff check_10687ce7411d_21 e
example : tests check_10687ce7411d_21 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五十五条（节选）　涉及县道、乡道的规划、建设、管理、养护和运营活动，《中华人民共和国公路法》和国务院《公路安全保护条例》等法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_d1053381eeca_55 : Rule := ⟨"涉及县道、乡道的规划、建设、管理、养护和运营活动，", "《中华人民共和国公路法》和国务院《公路安全保护条例》等法律、法规", "已有规定", .existing⟩
theorem rule_d1053381eeca_55 (e : Evidence) :
    review check_d1053381eeca_55 e = .refer ↔ directs check_d1053381eeca_55 e :=
  refer_iff check_d1053381eeca_55 e
example : tests check_d1053381eeca_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第五十六条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_f9e081984c0b_56 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_f9e081984c0b_56 (e : Evidence) :
    review check_f9e081984c0b_56 e = .refer ↔ directs check_f9e081984c0b_56 e :=
  refer_iff check_f9e081984c0b_56 e
example : tests check_f9e081984c0b_56 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第七十二条（节选）　对违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0a2b1f5bf235_72 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_0a2b1f5bf235_72 (e : Evidence) :
    review check_0a2b1f5bf235_72 e = .refer ↔ directs check_0a2b1f5bf235_72 e :=
  refer_iff check_0a2b1f5bf235_72 e
example : tests check_0a2b1f5bf235_72 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十五条（节选）　国家对金融机构风险防范与处置职责另有规定的，从其规定。
另有规定转致核对
-/
def check_76758f2bcbd7_35 : Rule := ⟨"", "国家对金融机构风险防范与处置职责", "另有规定", .alternative⟩
theorem rule_76758f2bcbd7_35 (e : Evidence) :
    review check_76758f2bcbd7_35 e = .refer ↔ directs check_76758f2bcbd7_35 e :=
  refer_iff check_76758f2bcbd7_35 e
example : tests check_76758f2bcbd7_35 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第四十六条（节选）　违反本条例规定行为的法律责任及其实施机关，《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《建设工程质量管理条例》等法律、法规已有规定的，从其规定；
已有规定转致核对
-/
def check_1c8035c2d78a_46 : Rule := ⟨"违反本条例规定行为的法律责任及其实施机关，", "《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《建设工程质量管理条例》等法律、法规", "已有规定", .existing⟩
theorem rule_1c8035c2d78a_46 (e : Evidence) :
    review check_1c8035c2d78a_46 e = .refer ↔ directs check_1c8035c2d78a_46 e :=
  refer_iff check_1c8035c2d78a_46 e
example : tests check_1c8035c2d78a_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第五十条（节选）　对违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_8efdf5b0b9d4_50 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_8efdf5b0b9d4_50 (e : Evidence) :
    review check_8efdf5b0b9d4_50 e = .refer ↔ directs check_8efdf5b0b9d4_50 e :=
  refer_iff check_8efdf5b0b9d4_50 e
example : tests check_8efdf5b0b9d4_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十八条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_65364a9ef3d4_28 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_65364a9ef3d4_28 (e : Evidence) :
    review check_65364a9ef3d4_28 e = .refer ↔ directs check_65364a9ef3d4_28 e :=
  refer_iff check_65364a9ef3d4_28 e
example : tests check_65364a9ef3d4_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第十九条（节选）　法律、法规和部门规章对分包另有规定的，从其规定。
另有规定转致核对
-/
def check_b8e7e3acf88d_19 : Rule := ⟨"", "法律、法规和部门规章对分包", "另有规定", .alternative⟩
theorem rule_b8e7e3acf88d_19 (e : Evidence) :
    review check_b8e7e3acf88d_19 e = .refer ↔ directs check_b8e7e3acf88d_19 e :=
  refer_iff check_b8e7e3acf88d_19 e
example : tests check_b8e7e3acf88d_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第七十四条（节选）　违反本条例规定，侵害民营经济组织及其经营者合法权益，法律、法规已有行政处罚规定的，从其规定；
处罚转致核对
-/
def check_4db926376db4_74 : Rule := ⟨"违反本条例规定，侵害民营经济组织及其经营者合法权益，", "法律、法规", "已有行政处罚规定", .penalty⟩
theorem rule_4db926376db4_74 (e : Evidence) :
    review check_4db926376db4_74 e = .refer ↔ directs check_4db926376db4_74 e :=
  refer_iff check_4db926376db4_74 e
example : tests check_4db926376db4_74 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第三十二条（节选）　违反本条例规定的行为，《中华人民共和国水文条例》已有处罚规定的，从其规定。
处罚转致核对
-/
def check_ea3356327426_32 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国水文条例》", "已有处罚规定", .penalty⟩
theorem rule_ea3356327426_32 (e : Evidence) :
    review check_ea3356327426_32 e = .refer ↔ directs check_ea3356327426_32 e :=
  refer_iff check_ea3356327426_32 e
example : tests check_ea3356327426_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第七十六条（节选）　对违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_68c7c935e7ba_76 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_68c7c935e7ba_76 (e : Evidence) :
    review check_68c7c935e7ba_76 e = .refer ↔ directs check_68c7c935e7ba_76 e :=
  refer_iff check_68c7c935e7ba_76 e
example : tests check_68c7c935e7ba_76 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四十四条（节选）　对违反本条例规定的其他行为，有关法律、法规对处罚及处罚机关有规定的，从其规定。
已有规定转致核对
-/
def check_9467bd115ba2_44 : Rule := ⟨"对违反本条例规定的其他行为，", "有关法律、法规对处罚及处罚机关", "有规定", .existing⟩
theorem rule_9467bd115ba2_44 (e : Evidence) :
    review check_9467bd115ba2_44 e = .refer ↔ directs check_9467bd115ba2_44 e :=
  refer_iff check_9467bd115ba2_44 e
example : tests check_9467bd115ba2_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第二条（节选）　国家对电力、铁路、民用航空等行业领域的安全风险管理另有规定的，从其规定。
另有规定转致核对
-/
def check_b926d136596c_2 : Rule := ⟨"", "国家对电力、铁路、民用航空等行业领域的安全风险管理", "另有规定", .alternative⟩
theorem rule_b926d136596c_2 (e : Evidence) :
    review check_b926d136596c_2 e = .refer ↔ directs check_b926d136596c_2 e :=
  refer_iff check_b926d136596c_2 e
example : tests check_b926d136596c_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第六十二条（节选）　对新型农村合作医疗基金的监督检查，国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_c4ffbea6240c_62 : Rule := ⟨"对新型农村合作医疗基金的监督检查，", "国家和省", "另有规定", .alternative⟩
theorem rule_c4ffbea6240c_62 (e : Evidence) :
    review check_c4ffbea6240c_62 e = .refer ↔ directs check_c4ffbea6240c_62 e :=
  refer_iff check_c4ffbea6240c_62 e
example : tests check_c4ffbea6240c_62 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第三十三条（节选）　鉴证类社会中介机构组成的行业协会或者法律、行政法规规定执业人员必须加入的行业协会，法律、行政法规有规定的，从其规定；
已有规定转致核对
-/
def check_13a0435d95ff_33 : Rule := ⟨"鉴证类社会中介机构组成的行业协会或者法律、行政法规规定执业人员必须加入的行业协会，", "法律、行政法规", "有规定", .existing⟩
theorem rule_13a0435d95ff_33 (e : Evidence) :
    review check_13a0435d95ff_33 e = .refer ↔ directs check_13a0435d95ff_33 e :=
  refer_iff check_13a0435d95ff_33 e
example : tests check_13a0435d95ff_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百六十四条（节选）　法律、行政法规、部门规章对行政程序另有规定的，从其规定。
另有规定转致核对
-/
def check_9058c6e11002_164 : Rule := ⟨"", "法律、行政法规、部门规章对行政程序", "另有规定", .alternative⟩
theorem rule_9058c6e11002_164 (e : Evidence) :
    review check_9058c6e11002_164 e = .refer ↔ directs check_9058c6e11002_164 e :=
  refer_iff check_9058c6e11002_164 e
example : tests check_9058c6e11002_164 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_4f7a9ca15ba2_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_4f7a9ca15ba2_2 (e : Evidence) :
    review check_4f7a9ca15ba2_2 e = .refer ↔ directs check_4f7a9ca15ba2_2 e :=
  refer_iff check_4f7a9ca15ba2_2 e
example : tests check_4f7a9ca15ba2_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十八条（节选）　有关法律、法规对电动自行车管理、高速公路交通安全管理等有特别规定的，从其规定。
已有规定转致核对
-/
def check_ea992f929534_88 : Rule := ⟨"", "有关法律、法规对电动自行车管理、高速公路交通安全管理等", "有特别规定", .existing⟩
theorem rule_ea992f929534_88 (e : Evidence) :
    review check_ea992f929534_88 e = .refer ↔ directs check_ea992f929534_88 e :=
  refer_iff check_ea992f929534_88 e
example : tests check_ea992f929534_88 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十四条（节选）　对违反本条例规定的行为，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_cb938474e9d3_34 : Rule := ⟨"对违反本条例规定的行为，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_cb938474e9d3_34 (e : Evidence) :
    review check_cb938474e9d3_34 e = .refer ↔ directs check_cb938474e9d3_34 e :=
  refer_iff check_cb938474e9d3_34 e
example : tests check_cb938474e9d3_34 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
