import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e398a73395eb_33 : Rule := ⟨"e398a73395eb_33", .criminal, "构成犯罪的"⟩
theorem rule_e398a73395eb_33 (x : Evidence) :
    review check_e398a73395eb_33 x = .criminal ↔ supported check_e398a73395eb_33 x :=
  supported_iff check_e398a73395eb_33 x
example : tests check_e398a73395eb_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第五十一条（节选）　违反本条例规定，法律、行政法规另有处罚规定的，从其规定；
法律行政法规转致
-/
def check_f5980266d9bc_51 : Rule := ⟨"f5980266d9bc_51", .administrative, "违反本条例规定，法律、行政法规另有处罚规定的"⟩
theorem rule_f5980266d9bc_51 (x : Evidence) :
    review check_f5980266d9bc_51 x = .follow ↔ supported check_f5980266d9bc_51 x :=
  supported_iff check_f5980266d9bc_51 x
example : tests check_f5980266d9bc_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_bf5cddcf6d71_68 : Rule := ⟨"bf5cddcf6d71_68", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_bf5cddcf6d71_68 (x : Evidence) :
    review check_bf5cddcf6d71_68 x = .follow ↔ supported check_bf5cddcf6d71_68 x :=
  supported_iff check_bf5cddcf6d71_68 x
example : tests check_bf5cddcf6d71_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第五十四条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_9979e6132a52_54 : Rule := ⟨"9979e6132a52_54", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_9979e6132a52_54 (x : Evidence) :
    review check_9979e6132a52_54 x = .follow ↔ supported check_9979e6132a52_54 x :=
  supported_iff check_9979e6132a52_54 x
example : tests check_9979e6132a52_54 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_638c84fa5d80_28 : Rule := ⟨"638c84fa5d80_28", .criminal, "构成犯罪的"⟩
theorem rule_638c84fa5d80_28 (x : Evidence) :
    review check_638c84fa5d80_28 x = .criminal ↔ supported check_638c84fa5d80_28 x :=
  supported_iff check_638c84fa5d80_28 x
example : tests check_638c84fa5d80_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_83b51928d353_43 : Rule := ⟨"83b51928d353_43", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_83b51928d353_43 (x : Evidence) :
    review check_83b51928d353_43 x = .follow ↔ supported check_83b51928d353_43 x :=
  supported_iff check_83b51928d353_43 x
example : tests check_83b51928d353_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第六十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_7e7f5cd456b2_60 : Rule := ⟨"7e7f5cd456b2_60", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_7e7f5cd456b2_60 (x : Evidence) :
    review check_7e7f5cd456b2_60 x = .follow ↔ supported check_7e7f5cd456b2_60 x :=
  supported_iff check_7e7f5cd456b2_60 x
example : tests check_7e7f5cd456b2_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第六十二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_7e7f5cd456b2_62 : Rule := ⟨"7e7f5cd456b2_62", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_7e7f5cd456b2_62 (x : Evidence) :
    review check_7e7f5cd456b2_62 x = .follow ↔ supported check_7e7f5cd456b2_62 x :=
  supported_iff check_7e7f5cd456b2_62 x
example : tests check_7e7f5cd456b2_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b856d81d772a_45 : Rule := ⟨"b856d81d772a_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b856d81d772a_45 (x : Evidence) :
    review check_b856d81d772a_45 x = .follow ↔ supported check_b856d81d772a_45 x :=
  supported_iff check_b856d81d772a_45 x
example : tests check_b856d81d772a_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_295adec6670b_41 : Rule := ⟨"295adec6670b_41", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_295adec6670b_41 (x : Evidence) :
    review check_295adec6670b_41 x = .follow ↔ supported check_295adec6670b_41 x :=
  supported_iff check_295adec6670b_41 x
example : tests check_295adec6670b_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第四十一条（节选）　违反本条例的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_ef64308d471f_41 : Rule := ⟨"ef64308d471f_41", .administrative, "违反本条例的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_ef64308d471f_41 (x : Evidence) :
    review check_ef64308d471f_41 x = .follow ↔ supported check_ef64308d471f_41 x :=
  supported_iff check_ef64308d471f_41 x
example : tests check_ef64308d471f_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76c26e2caae5_45 : Rule := ⟨"76c26e2caae5_45", .criminal, "构成犯罪的"⟩
theorem rule_76c26e2caae5_45 (x : Evidence) :
    review check_76c26e2caae5_45 x = .criminal ↔ supported check_76c26e2caae5_45 x :=
  supported_iff check_76c26e2caae5_45 x
example : tests check_76c26e2caae5_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1546c9175fe3_51 : Rule := ⟨"1546c9175fe3_51", .criminal, "构成犯罪的"⟩
theorem rule_1546c9175fe3_51 (x : Evidence) :
    review check_1546c9175fe3_51 x = .criminal ↔ supported check_1546c9175fe3_51 x :=
  supported_iff check_1546c9175fe3_51 x
example : tests check_1546c9175fe3_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第六十九条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_11ce53b2c413_69 : Rule := ⟨"11ce53b2c413_69", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_11ce53b2c413_69 (x : Evidence) :
    review check_11ce53b2c413_69 x = .follow ↔ supported check_11ce53b2c413_69 x :=
  supported_iff check_11ce53b2c413_69 x
example : tests check_11ce53b2c413_69 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第三十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_41386f0ad75b_35 : Rule := ⟨"41386f0ad75b_35", .regulations, "法律、法规另有规定的"⟩
theorem rule_41386f0ad75b_35 (x : Evidence) :
    review check_41386f0ad75b_35 x = .follow ↔ supported check_41386f0ad75b_35 x :=
  supported_iff check_41386f0ad75b_35 x
example : tests check_41386f0ad75b_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第三十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_41386f0ad75b_38 : Rule := ⟨"41386f0ad75b_38", .regulations, "法律、法规另有规定的"⟩
theorem rule_41386f0ad75b_38 (x : Evidence) :
    review check_41386f0ad75b_38 x = .follow ↔ supported check_41386f0ad75b_38 x :=
  supported_iff check_41386f0ad75b_38 x
example : tests check_41386f0ad75b_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41386f0ad75b_42 : Rule := ⟨"41386f0ad75b_42", .criminal, "构成犯罪的"⟩
theorem rule_41386f0ad75b_42 (x : Evidence) :
    review check_41386f0ad75b_42 x = .criminal ↔ supported check_41386f0ad75b_42 x :=
  supported_iff check_41386f0ad75b_42 x
example : tests check_41386f0ad75b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_13d312b14424_33 : Rule := ⟨"13d312b14424_33", .criminal, "构成犯罪的"⟩
theorem rule_13d312b14424_33 (x : Evidence) :
    review check_13d312b14424_33 x = .criminal ↔ supported check_13d312b14424_33 x :=
  supported_iff check_13d312b14424_33 x
example : tests check_13d312b14424_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4d620c48defe_35 : Rule := ⟨"4d620c48defe_35", .judicial, "构成犯罪的"⟩
theorem rule_4d620c48defe_35 (x : Evidence) :
    review check_4d620c48defe_35 x = .judicial ↔ supported check_4d620c48defe_35 x :=
  supported_iff check_4d620c48defe_35 x
example : tests check_4d620c48defe_35 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4d620c48defe_36 : Rule := ⟨"4d620c48defe_36", .judicial, "构成犯罪的"⟩
theorem rule_4d620c48defe_36 (x : Evidence) :
    review check_4d620c48defe_36 x = .judicial ↔ supported check_4d620c48defe_36 x :=
  supported_iff check_4d620c48defe_36 x
example : tests check_4d620c48defe_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_5546a2343297_39 : Rule := ⟨"5546a2343297_39", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_5546a2343297_39 (x : Evidence) :
    review check_5546a2343297_39 x = .follow ↔ supported check_5546a2343297_39 x :=
  supported_iff check_5546a2343297_39 x
example : tests check_5546a2343297_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第四十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_4c8391f57392_47 : Rule := ⟨"4c8391f57392_47", .criminal, "构成犯罪的"⟩
theorem rule_4c8391f57392_47 (x : Evidence) :
    review check_4c8391f57392_47 x = .criminal ↔ supported check_4c8391f57392_47 x :=
  supported_iff check_4c8391f57392_47 x
example : tests check_4c8391f57392_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c8391f57392_50 : Rule := ⟨"4c8391f57392_50", .criminal, "构成犯罪的"⟩
theorem rule_4c8391f57392_50 (x : Evidence) :
    review check_4c8391f57392_50 x = .criminal ↔ supported check_4c8391f57392_50 x :=
  supported_iff check_4c8391f57392_50 x
example : tests check_4c8391f57392_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dac0ab1fb2e_42 : Rule := ⟨"9dac0ab1fb2e_42", .criminal, "构成犯罪的"⟩
theorem rule_9dac0ab1fb2e_42 (x : Evidence) :
    review check_9dac0ab1fb2e_42 x = .criminal ↔ supported check_9dac0ab1fb2e_42 x :=
  supported_iff check_9dac0ab1fb2e_42 x
example : tests check_9dac0ab1fb2e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dac0ab1fb2e_43 : Rule := ⟨"9dac0ab1fb2e_43", .criminal, "构成犯罪的"⟩
theorem rule_9dac0ab1fb2e_43 (x : Evidence) :
    review check_9dac0ab1fb2e_43 x = .criminal ↔ supported check_9dac0ab1fb2e_43 x :=
  supported_iff check_9dac0ab1fb2e_43 x
example : tests check_9dac0ab1fb2e_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f331111242ed_27 : Rule := ⟨"f331111242ed_27", .criminal, "构成犯罪的"⟩
theorem rule_f331111242ed_27 (x : Evidence) :
    review check_f331111242ed_27 x = .criminal ↔ supported check_f331111242ed_27 x :=
  supported_iff check_f331111242ed_27 x
example : tests check_f331111242ed_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f331111242ed_28 : Rule := ⟨"f331111242ed_28", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f331111242ed_28 (x : Evidence) :
    review check_f331111242ed_28 x = .follow ↔ supported check_f331111242ed_28 x :=
  supported_iff check_f331111242ed_28 x
example : tests check_f331111242ed_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_f750bbe7913a_2 : Rule := ⟨"f750bbe7913a_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_f750bbe7913a_2 (x : Evidence) :
    review check_f750bbe7913a_2 x = .follow ↔ supported check_f750bbe7913a_2 x :=
  supported_iff check_f750bbe7913a_2 x
example : tests check_f750bbe7913a_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f750bbe7913a_51 : Rule := ⟨"f750bbe7913a_51", .criminal, "构成犯罪的"⟩
theorem rule_f750bbe7913a_51 (x : Evidence) :
    review check_f750bbe7913a_51 x = .criminal ↔ supported check_f750bbe7913a_51 x :=
  supported_iff check_f750bbe7913a_51 x
example : tests check_f750bbe7913a_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a790cf29f769_37 : Rule := ⟨"a790cf29f769_37", .criminal, "构成犯罪的"⟩
theorem rule_a790cf29f769_37 (x : Evidence) :
    review check_a790cf29f769_37 x = .criminal ↔ supported check_a790cf29f769_37 x :=
  supported_iff check_a790cf29f769_37 x
example : tests check_a790cf29f769_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a790cf29f769_38 : Rule := ⟨"a790cf29f769_38", .judicial, "构成犯罪的"⟩
theorem rule_a790cf29f769_38 (x : Evidence) :
    review check_a790cf29f769_38 x = .judicial ↔ supported check_a790cf29f769_38 x :=
  supported_iff check_a790cf29f769_38 x
example : tests check_a790cf29f769_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6cdff15f2dab_25 : Rule := ⟨"6cdff15f2dab_25", .criminal, "构成犯罪的"⟩
theorem rule_6cdff15f2dab_25 (x : Evidence) :
    review check_6cdff15f2dab_25 x = .criminal ↔ supported check_6cdff15f2dab_25 x :=
  supported_iff check_6cdff15f2dab_25 x
example : tests check_6cdff15f2dab_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_49950c55d872_31 : Rule := ⟨"49950c55d872_31", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_49950c55d872_31 (x : Evidence) :
    review check_49950c55d872_31 x = .follow ↔ supported check_49950c55d872_31 x :=
  supported_iff check_49950c55d872_31 x
example : tests check_49950c55d872_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb83bd2a6dde_21 : Rule := ⟨"bb83bd2a6dde_21", .criminal, "构成犯罪的"⟩
theorem rule_bb83bd2a6dde_21 (x : Evidence) :
    review check_bb83bd2a6dde_21 x = .criminal ↔ supported check_bb83bd2a6dde_21 x :=
  supported_iff check_bb83bd2a6dde_21 x
example : tests check_bb83bd2a6dde_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1397b993d278_60 : Rule := ⟨"1397b993d278_60", .criminal, "构成犯罪的"⟩
theorem rule_1397b993d278_60 (x : Evidence) :
    review check_1397b993d278_60 x = .criminal ↔ supported check_1397b993d278_60 x :=
  supported_iff check_1397b993d278_60 x
example : tests check_1397b993d278_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dc27f4d1066_32 : Rule := ⟨"3dc27f4d1066_32", .criminal, "构成犯罪的"⟩
theorem rule_3dc27f4d1066_32 (x : Evidence) :
    review check_3dc27f4d1066_32 x = .criminal ↔ supported check_3dc27f4d1066_32 x :=
  supported_iff check_3dc27f4d1066_32 x
example : tests check_3dc27f4d1066_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第四十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_1c86b9f9bc44_47 : Rule := ⟨"1c86b9f9bc44_47", .criminal, "构成犯罪的"⟩
theorem rule_1c86b9f9bc44_47 (x : Evidence) :
    review check_1c86b9f9bc44_47 x = .criminal ↔ supported check_1c86b9f9bc44_47 x :=
  supported_iff check_1c86b9f9bc44_47 x
example : tests check_1c86b9f9bc44_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ba6a20c9171_24 : Rule := ⟨"3ba6a20c9171_24", .criminal, "构成犯罪的"⟩
theorem rule_3ba6a20c9171_24 (x : Evidence) :
    review check_3ba6a20c9171_24 x = .criminal ↔ supported check_3ba6a20c9171_24 x :=
  supported_iff check_3ba6a20c9171_24 x
example : tests check_3ba6a20c9171_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3134aba95732_37 : Rule := ⟨"3134aba95732_37", .criminal, "构成犯罪的"⟩
theorem rule_3134aba95732_37 (x : Evidence) :
    review check_3134aba95732_37 x = .criminal ↔ supported check_3134aba95732_37 x :=
  supported_iff check_3134aba95732_37 x
example : tests check_3134aba95732_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a97323663a8_54 : Rule := ⟨"5a97323663a8_54", .criminal, "构成犯罪的"⟩
theorem rule_5a97323663a8_54 (x : Evidence) :
    review check_5a97323663a8_54 x = .criminal ↔ supported check_5a97323663a8_54 x :=
  supported_iff check_5a97323663a8_54 x
example : tests check_5a97323663a8_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_65c0a827f5db_29 : Rule := ⟨"65c0a827f5db_29", .regulations, "法律、法规另有规定的"⟩
theorem rule_65c0a827f5db_29 (x : Evidence) :
    review check_65c0a827f5db_29 x = .follow ↔ supported check_65c0a827f5db_29 x :=
  supported_iff check_65c0a827f5db_29 x
example : tests check_65c0a827f5db_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9e07fee6bf6_47 : Rule := ⟨"c9e07fee6bf6_47", .criminal, "构成犯罪的"⟩
theorem rule_c9e07fee6bf6_47 (x : Evidence) :
    review check_c9e07fee6bf6_47 x = .criminal ↔ supported check_c9e07fee6bf6_47 x :=
  supported_iff check_c9e07fee6bf6_47 x
example : tests check_c9e07fee6bf6_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a2203e96636_55 : Rule := ⟨"4a2203e96636_55", .criminal, "构成犯罪的"⟩
theorem rule_4a2203e96636_55 (x : Evidence) :
    review check_4a2203e96636_55 x = .criminal ↔ supported check_4a2203e96636_55 x :=
  supported_iff check_4a2203e96636_55 x
example : tests check_4a2203e96636_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a2203e96636_56 : Rule := ⟨"4a2203e96636_56", .criminal, "构成犯罪的"⟩
theorem rule_4a2203e96636_56 (x : Evidence) :
    review check_4a2203e96636_56 x = .criminal ↔ supported check_4a2203e96636_56 x :=
  supported_iff check_4a2203e96636_56 x
example : tests check_4a2203e96636_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_1e50f183f091_52 : Rule := ⟨"1e50f183f091_52", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_1e50f183f091_52 (x : Evidence) :
    review check_1e50f183f091_52 x = .follow ↔ supported check_1e50f183f091_52 x :=
  supported_iff check_1e50f183f091_52 x
example : tests check_1e50f183f091_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_685a58746ce8_60 : Rule := ⟨"685a58746ce8_60", .criminal, "构成犯罪的"⟩
theorem rule_685a58746ce8_60 (x : Evidence) :
    review check_685a58746ce8_60 x = .criminal ↔ supported check_685a58746ce8_60 x :=
  supported_iff check_685a58746ce8_60 x
example : tests check_685a58746ce8_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第六十一条（节选）　违反本条例规定，法律、行政法规另有处罚规定的，从其规定；
法律行政法规转致
-/
def check_761811f510b9_61 : Rule := ⟨"761811f510b9_61", .administrative, "违反本条例规定，法律、行政法规另有处罚规定的"⟩
theorem rule_761811f510b9_61 (x : Evidence) :
    review check_761811f510b9_61 x = .follow ↔ supported check_761811f510b9_61 x :=
  supported_iff check_761811f510b9_61 x
example : tests check_761811f510b9_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13a30ea78c84_48 : Rule := ⟨"13a30ea78c84_48", .criminal, "构成犯罪的"⟩
theorem rule_13a30ea78c84_48 (x : Evidence) :
    review check_13a30ea78c84_48 x = .criminal ↔ supported check_13a30ea78c84_48 x :=
  supported_iff check_13a30ea78c84_48 x
example : tests check_13a30ea78c84_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e178674ad6ff_52 : Rule := ⟨"e178674ad6ff_52", .criminal, "构成犯罪的"⟩
theorem rule_e178674ad6ff_52 (x : Evidence) :
    review check_e178674ad6ff_52 x = .criminal ↔ supported check_e178674ad6ff_52 x :=
  supported_iff check_e178674ad6ff_52 x
example : tests check_e178674ad6ff_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_071f394fdd6b_34 : Rule := ⟨"071f394fdd6b_34", .criminal, "构成犯罪的"⟩
theorem rule_071f394fdd6b_34 (x : Evidence) :
    review check_071f394fdd6b_34 x = .criminal ↔ supported check_071f394fdd6b_34 x :=
  supported_iff check_071f394fdd6b_34 x
example : tests check_071f394fdd6b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df2309c455d7_42 : Rule := ⟨"df2309c455d7_42", .criminal, "构成犯罪的"⟩
theorem rule_df2309c455d7_42 (x : Evidence) :
    review check_df2309c455d7_42 x = .criminal ↔ supported check_df2309c455d7_42 x :=
  supported_iff check_df2309c455d7_42 x
example : tests check_df2309c455d7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c36008aaeb7_25 : Rule := ⟨"5c36008aaeb7_25", .criminal, "构成犯罪的"⟩
theorem rule_5c36008aaeb7_25 (x : Evidence) :
    review check_5c36008aaeb7_25 x = .criminal ↔ supported check_5c36008aaeb7_25 x :=
  supported_iff check_5c36008aaeb7_25 x
example : tests check_5c36008aaeb7_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第二十九条（节选）　违反本办法规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_d3fa09ece13e_29 : Rule := ⟨"d3fa09ece13e_29", .administrative, "违反本办法规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_d3fa09ece13e_29 (x : Evidence) :
    review check_d3fa09ece13e_29 x = .follow ↔ supported check_d3fa09ece13e_29 x :=
  supported_iff check_d3fa09ece13e_29 x
example : tests check_d3fa09ece13e_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f9032ecef29_59 : Rule := ⟨"0f9032ecef29_59", .criminal, "构成犯罪的"⟩
theorem rule_0f9032ecef29_59 (x : Evidence) :
    review check_0f9032ecef29_59 x = .criminal ↔ supported check_0f9032ecef29_59 x :=
  supported_iff check_0f9032ecef29_59 x
example : tests check_0f9032ecef29_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f8569187095_69 : Rule := ⟨"9f8569187095_69", .criminal, "构成犯罪的"⟩
theorem rule_9f8569187095_69 (x : Evidence) :
    review check_9f8569187095_69 x = .criminal ↔ supported check_9f8569187095_69 x :=
  supported_iff check_9f8569187095_69 x
example : tests check_9f8569187095_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f81f171ae96c_44 : Rule := ⟨"f81f171ae96c_44", .criminal, "构成犯罪的"⟩
theorem rule_f81f171ae96c_44 (x : Evidence) :
    review check_f81f171ae96c_44 x = .criminal ↔ supported check_f81f171ae96c_44 x :=
  supported_iff check_f81f171ae96c_44 x
example : tests check_f81f171ae96c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十七条（节选）　违反本办法规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_a8e4bc7c704c_37 : Rule := ⟨"a8e4bc7c704c_37", .administrative, "违反本办法规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_a8e4bc7c704c_37 (x : Evidence) :
    review check_a8e4bc7c704c_37 x = .follow ↔ supported check_a8e4bc7c704c_37 x :=
  supported_iff check_a8e4bc7c704c_37 x
example : tests check_a8e4bc7c704c_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62a0a78be093_43 : Rule := ⟨"62a0a78be093_43", .criminal, "构成犯罪的"⟩
theorem rule_62a0a78be093_43 (x : Evidence) :
    review check_62a0a78be093_43 x = .criminal ↔ supported check_62a0a78be093_43 x :=
  supported_iff check_62a0a78be093_43 x
example : tests check_62a0a78be093_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62a0a78be093_47 : Rule := ⟨"62a0a78be093_47", .criminal, "构成犯罪的"⟩
theorem rule_62a0a78be093_47 (x : Evidence) :
    review check_62a0a78be093_47 x = .criminal ↔ supported check_62a0a78be093_47 x :=
  supported_iff check_62a0a78be093_47 x
example : tests check_62a0a78be093_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a387c888d0f2_28 : Rule := ⟨"a387c888d0f2_28", .criminal, "构成犯罪的"⟩
theorem rule_a387c888d0f2_28 (x : Evidence) :
    review check_a387c888d0f2_28 x = .criminal ↔ supported check_a387c888d0f2_28 x :=
  supported_iff check_a387c888d0f2_28 x
example : tests check_a387c888d0f2_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a387c888d0f2_30 : Rule := ⟨"a387c888d0f2_30", .criminal, "构成犯罪的"⟩
theorem rule_a387c888d0f2_30 (x : Evidence) :
    review check_a387c888d0f2_30 x = .criminal ↔ supported check_a387c888d0f2_30 x :=
  supported_iff check_a387c888d0f2_30 x
example : tests check_a387c888d0f2_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第三十四条（节选）　违反本办法规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_2e0a6486a30a_34 : Rule := ⟨"2e0a6486a30a_34", .administrative, "违反本办法规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_2e0a6486a30a_34 (x : Evidence) :
    review check_2e0a6486a30a_34 x = .follow ↔ supported check_2e0a6486a30a_34 x :=
  supported_iff check_2e0a6486a30a_34 x
example : tests check_2e0a6486a30a_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_772ad1cc7705_17 : Rule := ⟨"772ad1cc7705_17", .criminal, "构成犯罪的"⟩
theorem rule_772ad1cc7705_17 (x : Evidence) :
    review check_772ad1cc7705_17 x = .criminal ↔ supported check_772ad1cc7705_17 x :=
  supported_iff check_772ad1cc7705_17 x
example : tests check_772ad1cc7705_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3156a40e9e32_58 : Rule := ⟨"3156a40e9e32_58", .criminal, "构成犯罪的"⟩
theorem rule_3156a40e9e32_58 (x : Evidence) :
    review check_3156a40e9e32_58 x = .criminal ↔ supported check_3156a40e9e32_58 x :=
  supported_iff check_3156a40e9e32_58 x
example : tests check_3156a40e9e32_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfc8f1578083_30 : Rule := ⟨"cfc8f1578083_30", .criminal, "构成犯罪的"⟩
theorem rule_cfc8f1578083_30 (x : Evidence) :
    review check_cfc8f1578083_30 x = .criminal ↔ supported check_cfc8f1578083_30 x :=
  supported_iff check_cfc8f1578083_30 x
example : tests check_cfc8f1578083_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第二十二条（节选）　违反本办法规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_b50419df9aef_22 : Rule := ⟨"b50419df9aef_22", .administrative, "违反本办法规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_b50419df9aef_22 (x : Evidence) :
    review check_b50419df9aef_22 x = .follow ↔ supported check_b50419df9aef_22 x :=
  supported_iff check_b50419df9aef_22 x
example : tests check_b50419df9aef_22 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第三十二条（节选）　违反本办法规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_ae52862f7280_32 : Rule := ⟨"ae52862f7280_32", .administrative, "违反本办法规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_ae52862f7280_32 (x : Evidence) :
    review check_ae52862f7280_32 x = .follow ↔ supported check_ae52862f7280_32 x :=
  supported_iff check_ae52862f7280_32 x
example : tests check_ae52862f7280_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b06286f3bb1d_60 : Rule := ⟨"b06286f3bb1d_60", .criminal, "构成犯罪的"⟩
theorem rule_b06286f3bb1d_60 (x : Evidence) :
    review check_b06286f3bb1d_60 x = .criminal ↔ supported check_b06286f3bb1d_60 x :=
  supported_iff check_b06286f3bb1d_60 x
example : tests check_b06286f3bb1d_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第十五条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_f641ea2e23fc_15 : Rule := ⟨"f641ea2e23fc_15", .statutes, "法律另有规定的"⟩
theorem rule_f641ea2e23fc_15 (x : Evidence) :
    review check_f641ea2e23fc_15 x = .follow ↔ supported check_f641ea2e23fc_15 x :=
  supported_iff check_f641ea2e23fc_15 x
example : tests check_f641ea2e23fc_15 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第三十四条（节选）　违反本办法规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_6af9ac4b316a_34 : Rule := ⟨"6af9ac4b316a_34", .administrative, "违反本办法规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_6af9ac4b316a_34 (x : Evidence) :
    review check_6af9ac4b316a_34 x = .follow ↔ supported check_6af9ac4b316a_34 x :=
  supported_iff check_6af9ac4b316a_34 x
example : tests check_6af9ac4b316a_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第二十三条（节选）　违反本办法规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_91d7f8d04b25_23 : Rule := ⟨"91d7f8d04b25_23", .administrative, "违反本办法规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_91d7f8d04b25_23 (x : Evidence) :
    review check_91d7f8d04b25_23 x = .follow ↔ supported check_91d7f8d04b25_23 x :=
  supported_iff check_91d7f8d04b25_23 x
example : tests check_91d7f8d04b25_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第二十五条（节选）　违反本办法规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_dcaaf31cb32e_25 : Rule := ⟨"dcaaf31cb32e_25", .administrative, "违反本办法规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_dcaaf31cb32e_25 (x : Evidence) :
    review check_dcaaf31cb32e_25 x = .follow ↔ supported check_dcaaf31cb32e_25 x :=
  supported_iff check_dcaaf31cb32e_25 x
example : tests check_dcaaf31cb32e_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第七十二条（节选）　违反本办法规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_c7d8836680aa_72 : Rule := ⟨"c7d8836680aa_72", .administrative, "违反本办法规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_c7d8836680aa_72 (x : Evidence) :
    review check_c7d8836680aa_72 x = .follow ↔ supported check_c7d8836680aa_72 x :=
  supported_iff check_c7d8836680aa_72 x
example : tests check_c7d8836680aa_72 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第三十一条（节选）　违反本办法规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_b3248b2e4633_31 : Rule := ⟨"b3248b2e4633_31", .administrative, "违反本办法规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_b3248b2e4633_31 (x : Evidence) :
    review check_b3248b2e4633_31 x = .follow ↔ supported check_b3248b2e4633_31 x :=
  supported_iff check_b3248b2e4633_31 x
example : tests check_b3248b2e4633_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第八十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aef7a980b8d3_84 : Rule := ⟨"aef7a980b8d3_84", .criminal, "构成犯罪的"⟩
theorem rule_aef7a980b8d3_84 (x : Evidence) :
    review check_aef7a980b8d3_84 x = .criminal ↔ supported check_aef7a980b8d3_84 x :=
  supported_iff check_aef7a980b8d3_84 x
example : tests check_aef7a980b8d3_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第四十三条（节选）　违反本办法规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ef072dd92fd9_43 : Rule := ⟨"ef072dd92fd9_43", .criminal, "违反本办法规定，构成犯罪的"⟩
theorem rule_ef072dd92fd9_43 (x : Evidence) :
    review check_ef072dd92fd9_43 x = .criminal ↔ supported check_ef072dd92fd9_43 x :=
  supported_iff check_ef072dd92fd9_43 x
example : tests check_ef072dd92fd9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e15fc4cfeab0_50 : Rule := ⟨"e15fc4cfeab0_50", .criminal, "构成犯罪的"⟩
theorem rule_e15fc4cfeab0_50 (x : Evidence) :
    review check_e15fc4cfeab0_50 x = .criminal ↔ supported check_e15fc4cfeab0_50 x :=
  supported_iff check_e15fc4cfeab0_50 x
example : tests check_e15fc4cfeab0_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e15fc4cfeab0_51 : Rule := ⟨"e15fc4cfeab0_51", .criminal, "构成犯罪的"⟩
theorem rule_e15fc4cfeab0_51 (x : Evidence) :
    review check_e15fc4cfeab0_51 x = .criminal ↔ supported check_e15fc4cfeab0_51 x :=
  supported_iff check_e15fc4cfeab0_51 x
example : tests check_e15fc4cfeab0_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21f3867fc71d_49 : Rule := ⟨"21f3867fc71d_49", .criminal, "构成犯罪的"⟩
theorem rule_21f3867fc71d_49 (x : Evidence) :
    review check_21f3867fc71d_49 x = .criminal ↔ supported check_21f3867fc71d_49 x :=
  supported_iff check_21f3867fc71d_49 x
example : tests check_21f3867fc71d_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_129b2d25c469_48 : Rule := ⟨"129b2d25c469_48", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_129b2d25c469_48 (x : Evidence) :
    review check_129b2d25c469_48 x = .follow ↔ supported check_129b2d25c469_48 x :=
  supported_iff check_129b2d25c469_48 x
example : tests check_129b2d25c469_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第三十一条（节选）　违反本条例的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_eb2a0b9854ef_31 : Rule := ⟨"eb2a0b9854ef_31", .administrative, "违反本条例的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_eb2a0b9854ef_31 (x : Evidence) :
    review check_eb2a0b9854ef_31 x = .follow ↔ supported check_eb2a0b9854ef_31 x :=
  supported_iff check_eb2a0b9854ef_31 x
example : tests check_eb2a0b9854ef_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e721475e534e_47 : Rule := ⟨"e721475e534e_47", .criminal, "构成犯罪的"⟩
theorem rule_e721475e534e_47 (x : Evidence) :
    review check_e721475e534e_47 x = .criminal ↔ supported check_e721475e534e_47 x :=
  supported_iff check_e721475e534e_47 x
example : tests check_e721475e534e_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_7e4076edc1b0_51 : Rule := ⟨"7e4076edc1b0_51", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_7e4076edc1b0_51 (x : Evidence) :
    review check_7e4076edc1b0_51 x = .follow ↔ supported check_7e4076edc1b0_51 x :=
  supported_iff check_7e4076edc1b0_51 x
example : tests check_7e4076edc1b0_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9a55d8ca21e_46 : Rule := ⟨"f9a55d8ca21e_46", .criminal, "构成犯罪的"⟩
theorem rule_f9a55d8ca21e_46 (x : Evidence) :
    review check_f9a55d8ca21e_46 x = .criminal ↔ supported check_f9a55d8ca21e_46 x :=
  supported_iff check_f9a55d8ca21e_46 x
example : tests check_f9a55d8ca21e_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第四十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_f9a55d8ca21e_48 : Rule := ⟨"f9a55d8ca21e_48", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_f9a55d8ca21e_48 (x : Evidence) :
    review check_f9a55d8ca21e_48 x = .follow ↔ supported check_f9a55d8ca21e_48 x :=
  supported_iff check_f9a55d8ca21e_48 x
example : tests check_f9a55d8ca21e_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69948308459d_45 : Rule := ⟨"69948308459d_45", .criminal, "构成犯罪的"⟩
theorem rule_69948308459d_45 (x : Evidence) :
    review check_69948308459d_45 x = .criminal ↔ supported check_69948308459d_45 x :=
  supported_iff check_69948308459d_45 x
example : tests check_69948308459d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_57076d6f3e8a_42 : Rule := ⟨"57076d6f3e8a_42", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_57076d6f3e8a_42 (x : Evidence) :
    review check_57076d6f3e8a_42 x = .follow ↔ supported check_57076d6f3e8a_42 x :=
  supported_iff check_57076d6f3e8a_42 x
example : tests check_57076d6f3e8a_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第四十三条（节选）　违反本条例的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_66b8747fe55b_43 : Rule := ⟨"66b8747fe55b_43", .administrative, "违反本条例的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_66b8747fe55b_43 (x : Evidence) :
    review check_66b8747fe55b_43 x = .follow ↔ supported check_66b8747fe55b_43 x :=
  supported_iff check_66b8747fe55b_43 x
example : tests check_66b8747fe55b_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38276d6bed22_33 : Rule := ⟨"38276d6bed22_33", .criminal, "构成犯罪的"⟩
theorem rule_38276d6bed22_33 (x : Evidence) :
    review check_38276d6bed22_33 x = .criminal ↔ supported check_38276d6bed22_33 x :=
  supported_iff check_38276d6bed22_33 x
example : tests check_38276d6bed22_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_95cb8e645411_43 : Rule := ⟨"95cb8e645411_43", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_95cb8e645411_43 (x : Evidence) :
    review check_95cb8e645411_43 x = .follow ↔ supported check_95cb8e645411_43 x :=
  supported_iff check_95cb8e645411_43 x
example : tests check_95cb8e645411_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe34fe33036a_46 : Rule := ⟨"fe34fe33036a_46", .criminal, "构成犯罪的"⟩
theorem rule_fe34fe33036a_46 (x : Evidence) :
    review check_fe34fe33036a_46 x = .criminal ↔ supported check_fe34fe33036a_46 x :=
  supported_iff check_fe34fe33036a_46 x
example : tests check_fe34fe33036a_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第二十三条（节选）　违反本规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_e09639a590d7_23 : Rule := ⟨"e09639a590d7_23", .administrative, "违反本规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_e09639a590d7_23 (x : Evidence) :
    review check_e09639a590d7_23 x = .follow ↔ supported check_e09639a590d7_23 x :=
  supported_iff check_e09639a590d7_23 x
example : tests check_e09639a590d7_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_950f5ebbbdd9_69 : Rule := ⟨"950f5ebbbdd9_69", .criminal, "构成犯罪的"⟩
theorem rule_950f5ebbbdd9_69 (x : Evidence) :
    review check_950f5ebbbdd9_69 x = .criminal ↔ supported check_950f5ebbbdd9_69 x :=
  supported_iff check_950f5ebbbdd9_69 x
example : tests check_950f5ebbbdd9_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第四十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_679c8df46a00_41 : Rule := ⟨"679c8df46a00_41", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_679c8df46a00_41 (x : Evidence) :
    review check_679c8df46a00_41 x = .follow ↔ supported check_679c8df46a00_41 x :=
  supported_iff check_679c8df46a00_41 x
example : tests check_679c8df46a00_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_679c8df46a00_52 : Rule := ⟨"679c8df46a00_52", .criminal, "构成犯罪的"⟩
theorem rule_679c8df46a00_52 (x : Evidence) :
    review check_679c8df46a00_52 x = .criminal ↔ supported check_679c8df46a00_52 x :=
  supported_iff check_679c8df46a00_52 x
example : tests check_679c8df46a00_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_c64f875be52e_63 : Rule := ⟨"c64f875be52e_63", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_c64f875be52e_63 (x : Evidence) :
    review check_c64f875be52e_63 x = .follow ↔ supported check_c64f875be52e_63 x :=
  supported_iff check_c64f875be52e_63 x
example : tests check_c64f875be52e_63 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9e3feb27a86_32 : Rule := ⟨"c9e3feb27a86_32", .criminal, "构成犯罪的"⟩
theorem rule_c9e3feb27a86_32 (x : Evidence) :
    review check_c9e3feb27a86_32 x = .criminal ↔ supported check_c9e3feb27a86_32 x :=
  supported_iff check_c9e3feb27a86_32 x
example : tests check_c9e3feb27a86_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60c97001bf12_54 : Rule := ⟨"60c97001bf12_54", .criminal, "构成犯罪的"⟩
theorem rule_60c97001bf12_54 (x : Evidence) :
    review check_60c97001bf12_54 x = .criminal ↔ supported check_60c97001bf12_54 x :=
  supported_iff check_60c97001bf12_54 x
example : tests check_60c97001bf12_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bad1e7055965_43 : Rule := ⟨"bad1e7055965_43", .criminal, "构成犯罪的"⟩
theorem rule_bad1e7055965_43 (x : Evidence) :
    review check_bad1e7055965_43 x = .criminal ↔ supported check_bad1e7055965_43 x :=
  supported_iff check_bad1e7055965_43 x
example : tests check_bad1e7055965_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76b96af48ee4_34 : Rule := ⟨"76b96af48ee4_34", .criminal, "构成犯罪的"⟩
theorem rule_76b96af48ee4_34 (x : Evidence) :
    review check_76b96af48ee4_34 x = .criminal ↔ supported check_76b96af48ee4_34 x :=
  supported_iff check_76b96af48ee4_34 x
example : tests check_76b96af48ee4_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ecdabc431c35_47 : Rule := ⟨"ecdabc431c35_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ecdabc431c35_47 (x : Evidence) :
    review check_ecdabc431c35_47 x = .follow ↔ supported check_ecdabc431c35_47 x :=
  supported_iff check_ecdabc431c35_47 x
example : tests check_ecdabc431c35_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63873c4e4175_32 : Rule := ⟨"63873c4e4175_32", .criminal, "构成犯罪的"⟩
theorem rule_63873c4e4175_32 (x : Evidence) :
    review check_63873c4e4175_32 x = .criminal ↔ supported check_63873c4e4175_32 x :=
  supported_iff check_63873c4e4175_32 x
example : tests check_63873c4e4175_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_fedb2f4f837a_32 : Rule := ⟨"fedb2f4f837a_32", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_fedb2f4f837a_32 (x : Evidence) :
    review check_fedb2f4f837a_32 x = .follow ↔ supported check_fedb2f4f837a_32 x :=
  supported_iff check_fedb2f4f837a_32 x
example : tests check_fedb2f4f837a_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90df118e1e40_39 : Rule := ⟨"90df118e1e40_39", .criminal, "构成犯罪的"⟩
theorem rule_90df118e1e40_39 (x : Evidence) :
    review check_90df118e1e40_39 x = .criminal ↔ supported check_90df118e1e40_39 x :=
  supported_iff check_90df118e1e40_39 x
example : tests check_90df118e1e40_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb3019d1c5c5_64 : Rule := ⟨"eb3019d1c5c5_64", .criminal, "构成犯罪的"⟩
theorem rule_eb3019d1c5c5_64 (x : Evidence) :
    review check_eb3019d1c5c5_64 x = .criminal ↔ supported check_eb3019d1c5c5_64 x :=
  supported_iff check_eb3019d1c5c5_64 x
example : tests check_eb3019d1c5c5_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第七十六条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_797aea3f5e44_76 : Rule := ⟨"797aea3f5e44_76", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_797aea3f5e44_76 (x : Evidence) :
    review check_797aea3f5e44_76 x = .follow ↔ supported check_797aea3f5e44_76 x :=
  supported_iff check_797aea3f5e44_76 x
example : tests check_797aea3f5e44_76 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第四十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_859254ef0180_49 : Rule := ⟨"859254ef0180_49", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_859254ef0180_49 (x : Evidence) :
    review check_859254ef0180_49 x = .follow ↔ supported check_859254ef0180_49 x :=
  supported_iff check_859254ef0180_49 x
example : tests check_859254ef0180_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_e5f7a5454c9e_48 : Rule := ⟨"e5f7a5454c9e_48", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e5f7a5454c9e_48 (x : Evidence) :
    review check_e5f7a5454c9e_48 x = .follow ↔ supported check_e5f7a5454c9e_48 x :=
  supported_iff check_e5f7a5454c9e_48 x
example : tests check_e5f7a5454c9e_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百零一条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_4e5abe519af4_101 : Rule := ⟨"4e5abe519af4_101", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_4e5abe519af4_101 (x : Evidence) :
    review check_4e5abe519af4_101 x = .follow ↔ supported check_4e5abe519af4_101 x :=
  supported_iff check_4e5abe519af4_101 x
example : tests check_4e5abe519af4_101 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87282fd196db_30 : Rule := ⟨"87282fd196db_30", .criminal, "构成犯罪的"⟩
theorem rule_87282fd196db_30 (x : Evidence) :
    review check_87282fd196db_30 x = .criminal ↔ supported check_87282fd196db_30 x :=
  supported_iff check_87282fd196db_30 x
example : tests check_87282fd196db_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9818ce7a0287_60 : Rule := ⟨"9818ce7a0287_60", .criminal, "构成犯罪的"⟩
theorem rule_9818ce7a0287_60 (x : Evidence) :
    review check_9818ce7a0287_60 x = .criminal ↔ supported check_9818ce7a0287_60 x :=
  supported_iff check_9818ce7a0287_60 x
example : tests check_9818ce7a0287_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10eb88f5813f_47 : Rule := ⟨"10eb88f5813f_47", .criminal, "构成犯罪的"⟩
theorem rule_10eb88f5813f_47 (x : Evidence) :
    review check_10eb88f5813f_47 x = .criminal ↔ supported check_10eb88f5813f_47 x :=
  supported_iff check_10eb88f5813f_47 x
example : tests check_10eb88f5813f_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d623e5a040e0_38 : Rule := ⟨"d623e5a040e0_38", .regulations, "法律、法规另有规定的"⟩
theorem rule_d623e5a040e0_38 (x : Evidence) :
    review check_d623e5a040e0_38 x = .follow ↔ supported check_d623e5a040e0_38 x :=
  supported_iff check_d623e5a040e0_38 x
example : tests check_d623e5a040e0_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_8b0b2a698710_47 : Rule := ⟨"8b0b2a698710_47", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_8b0b2a698710_47 (x : Evidence) :
    review check_8b0b2a698710_47 x = .follow ↔ supported check_8b0b2a698710_47 x :=
  supported_iff check_8b0b2a698710_47 x
example : tests check_8b0b2a698710_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_5bf7acbd44e9_32 : Rule := ⟨"5bf7acbd44e9_32", .criminal, "构成犯罪的"⟩
theorem rule_5bf7acbd44e9_32 (x : Evidence) :
    review check_5bf7acbd44e9_32 x = .criminal ↔ supported check_5bf7acbd44e9_32 x :=
  supported_iff check_5bf7acbd44e9_32 x
example : tests check_5bf7acbd44e9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_113bc7058f59_30 : Rule := ⟨"113bc7058f59_30", .criminal, "构成犯罪的"⟩
theorem rule_113bc7058f59_30 (x : Evidence) :
    review check_113bc7058f59_30 x = .criminal ↔ supported check_113bc7058f59_30 x :=
  supported_iff check_113bc7058f59_30 x
example : tests check_113bc7058f59_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5438c35b5889_58 : Rule := ⟨"5438c35b5889_58", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5438c35b5889_58 (x : Evidence) :
    review check_5438c35b5889_58 x = .follow ↔ supported check_5438c35b5889_58 x :=
  supported_iff check_5438c35b5889_58 x
example : tests check_5438c35b5889_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac090430a75e_22 : Rule := ⟨"ac090430a75e_22", .criminal, "构成犯罪的"⟩
theorem rule_ac090430a75e_22 (x : Evidence) :
    review check_ac090430a75e_22 x = .criminal ↔ supported check_ac090430a75e_22 x :=
  supported_iff check_ac090430a75e_22 x
example : tests check_ac090430a75e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac090430a75e_23 : Rule := ⟨"ac090430a75e_23", .criminal, "构成犯罪的"⟩
theorem rule_ac090430a75e_23 (x : Evidence) :
    review check_ac090430a75e_23 x = .criminal ↔ supported check_ac090430a75e_23 x :=
  supported_iff check_ac090430a75e_23 x
example : tests check_ac090430a75e_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_e62c607305a7_53 : Rule := ⟨"e62c607305a7_53", .regulations, "违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_e62c607305a7_53 (x : Evidence) :
    review check_e62c607305a7_53 x = .follow ↔ supported check_e62c607305a7_53 x :=
  supported_iff check_e62c607305a7_53 x
example : tests check_e62c607305a7_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0a440e9a47d_38 : Rule := ⟨"f0a440e9a47d_38", .criminal, "构成犯罪的"⟩
theorem rule_f0a440e9a47d_38 (x : Evidence) :
    review check_f0a440e9a47d_38 x = .criminal ↔ supported check_f0a440e9a47d_38 x :=
  supported_iff check_f0a440e9a47d_38 x
example : tests check_f0a440e9a47d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_43e4e6395104_26 : Rule := ⟨"43e4e6395104_26", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_43e4e6395104_26 (x : Evidence) :
    review check_43e4e6395104_26 x = .follow ↔ supported check_43e4e6395104_26 x :=
  supported_iff check_43e4e6395104_26 x
example : tests check_43e4e6395104_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_79468768a60d_29 : Rule := ⟨"79468768a60d_29", .criminal, "构成犯罪的"⟩
theorem rule_79468768a60d_29 (x : Evidence) :
    review check_79468768a60d_29 x = .criminal ↔ supported check_79468768a60d_29 x :=
  supported_iff check_79468768a60d_29 x
example : tests check_79468768a60d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49216ee8e179_39 : Rule := ⟨"49216ee8e179_39", .criminal, "构成犯罪的"⟩
theorem rule_49216ee8e179_39 (x : Evidence) :
    review check_49216ee8e179_39 x = .criminal ↔ supported check_49216ee8e179_39 x :=
  supported_iff check_49216ee8e179_39 x
example : tests check_49216ee8e179_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b082d3eb167_53 : Rule := ⟨"2b082d3eb167_53", .criminal, "构成犯罪的"⟩
theorem rule_2b082d3eb167_53 (x : Evidence) :
    review check_2b082d3eb167_53 x = .criminal ↔ supported check_2b082d3eb167_53 x :=
  supported_iff check_2b082d3eb167_53 x
example : tests check_2b082d3eb167_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第二十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_8caffbd33df9_21 : Rule := ⟨"8caffbd33df9_21", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_8caffbd33df9_21 (x : Evidence) :
    review check_8caffbd33df9_21 x = .follow ↔ supported check_8caffbd33df9_21 x :=
  supported_iff check_8caffbd33df9_21 x
example : tests check_8caffbd33df9_21 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24a5bc6495e9_39 : Rule := ⟨"24a5bc6495e9_39", .criminal, "构成犯罪的"⟩
theorem rule_24a5bc6495e9_39 (x : Evidence) :
    review check_24a5bc6495e9_39 x = .criminal ↔ supported check_24a5bc6495e9_39 x :=
  supported_iff check_24a5bc6495e9_39 x
example : tests check_24a5bc6495e9_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24a5bc6495e9_43 : Rule := ⟨"24a5bc6495e9_43", .criminal, "构成犯罪的"⟩
theorem rule_24a5bc6495e9_43 (x : Evidence) :
    review check_24a5bc6495e9_43 x = .criminal ↔ supported check_24a5bc6495e9_43 x :=
  supported_iff check_24a5bc6495e9_43 x
example : tests check_24a5bc6495e9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e8ba5ef856ed_47 : Rule := ⟨"e8ba5ef856ed_47", .criminal, "构成犯罪的"⟩
theorem rule_e8ba5ef856ed_47 (x : Evidence) :
    review check_e8ba5ef856ed_47 x = .criminal ↔ supported check_e8ba5ef856ed_47 x :=
  supported_iff check_e8ba5ef856ed_47 x
example : tests check_e8ba5ef856ed_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76ddd516d4d6_30 : Rule := ⟨"76ddd516d4d6_30", .criminal, "构成犯罪的"⟩
theorem rule_76ddd516d4d6_30 (x : Evidence) :
    review check_76ddd516d4d6_30 x = .criminal ↔ supported check_76ddd516d4d6_30 x :=
  supported_iff check_76ddd516d4d6_30 x
example : tests check_76ddd516d4d6_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76ddd516d4d6_31 : Rule := ⟨"76ddd516d4d6_31", .criminal, "构成犯罪的"⟩
theorem rule_76ddd516d4d6_31 (x : Evidence) :
    review check_76ddd516d4d6_31 x = .criminal ↔ supported check_76ddd516d4d6_31 x :=
  supported_iff check_76ddd516d4d6_31 x
example : tests check_76ddd516d4d6_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36842c2a0965_70 : Rule := ⟨"36842c2a0965_70", .criminal, "构成犯罪的"⟩
theorem rule_36842c2a0965_70 (x : Evidence) :
    review check_36842c2a0965_70 x = .criminal ↔ supported check_36842c2a0965_70 x :=
  supported_iff check_36842c2a0965_70 x
example : tests check_36842c2a0965_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38ca8aab94c8_52 : Rule := ⟨"38ca8aab94c8_52", .criminal, "构成犯罪的"⟩
theorem rule_38ca8aab94c8_52 (x : Evidence) :
    review check_38ca8aab94c8_52 x = .criminal ↔ supported check_38ca8aab94c8_52 x :=
  supported_iff check_38ca8aab94c8_52 x
example : tests check_38ca8aab94c8_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_312269b9ddcc_58 : Rule := ⟨"312269b9ddcc_58", .criminal, "构成犯罪的"⟩
theorem rule_312269b9ddcc_58 (x : Evidence) :
    review check_312269b9ddcc_58 x = .criminal ↔ supported check_312269b9ddcc_58 x :=
  supported_iff check_312269b9ddcc_58 x
example : tests check_312269b9ddcc_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0207cd7bf41_59 : Rule := ⟨"a0207cd7bf41_59", .criminal, "构成犯罪的"⟩
theorem rule_a0207cd7bf41_59 (x : Evidence) :
    review check_a0207cd7bf41_59 x = .criminal ↔ supported check_a0207cd7bf41_59 x :=
  supported_iff check_a0207cd7bf41_59 x
example : tests check_a0207cd7bf41_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a6a6185dab3_41 : Rule := ⟨"9a6a6185dab3_41", .criminal, "构成犯罪的"⟩
theorem rule_9a6a6185dab3_41 (x : Evidence) :
    review check_9a6a6185dab3_41 x = .criminal ↔ supported check_9a6a6185dab3_41 x :=
  supported_iff check_9a6a6185dab3_41 x
example : tests check_9a6a6185dab3_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_375558b297a5_42 : Rule := ⟨"375558b297a5_42", .criminal, "构成犯罪的"⟩
theorem rule_375558b297a5_42 (x : Evidence) :
    review check_375558b297a5_42 x = .criminal ↔ supported check_375558b297a5_42 x :=
  supported_iff check_375558b297a5_42 x
example : tests check_375558b297a5_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_03ed492b3fcc_33 : Rule := ⟨"03ed492b3fcc_33", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_03ed492b3fcc_33 (x : Evidence) :
    review check_03ed492b3fcc_33 x = .follow ↔ supported check_03ed492b3fcc_33 x :=
  supported_iff check_03ed492b3fcc_33 x
example : tests check_03ed492b3fcc_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc44524b33ec_94 : Rule := ⟨"fc44524b33ec_94", .criminal, "构成犯罪的"⟩
theorem rule_fc44524b33ec_94 (x : Evidence) :
    review check_fc44524b33ec_94 x = .criminal ↔ supported check_fc44524b33ec_94 x :=
  supported_iff check_fc44524b33ec_94 x
example : tests check_fc44524b33ec_94 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18b619e11c8a_35 : Rule := ⟨"18b619e11c8a_35", .criminal, "构成犯罪的"⟩
theorem rule_18b619e11c8a_35 (x : Evidence) :
    review check_18b619e11c8a_35 x = .criminal ↔ supported check_18b619e11c8a_35 x :=
  supported_iff check_18b619e11c8a_35 x
example : tests check_18b619e11c8a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
