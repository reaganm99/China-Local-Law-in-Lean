import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df29656f29ec_68 : Rule := ⟨"df29656f29ec_68", .criminal, "构成犯罪的"⟩
theorem rule_df29656f29ec_68 (x : Evidence) :
    review check_df29656f29ec_68 x = .criminal ↔ supported check_df29656f29ec_68 x :=
  supported_iff check_df29656f29ec_68 x
example : tests check_df29656f29ec_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cdf1fbc5e57d_43 : Rule := ⟨"cdf1fbc5e57d_43", .criminal, "构成犯罪的"⟩
theorem rule_cdf1fbc5e57d_43 (x : Evidence) :
    review check_cdf1fbc5e57d_43 x = .criminal ↔ supported check_cdf1fbc5e57d_43 x :=
  supported_iff check_cdf1fbc5e57d_43 x
example : tests check_cdf1fbc5e57d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d020bc3e5b24_72 : Rule := ⟨"d020bc3e5b24_72", .criminal, "构成犯罪的"⟩
theorem rule_d020bc3e5b24_72 (x : Evidence) :
    review check_d020bc3e5b24_72 x = .criminal ↔ supported check_d020bc3e5b24_72 x :=
  supported_iff check_d020bc3e5b24_72 x
example : tests check_d020bc3e5b24_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_d171608ee244_57 : Rule := ⟨"d171608ee244_57", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_d171608ee244_57 (x : Evidence) :
    review check_d171608ee244_57 x = .follow ↔ supported check_d171608ee244_57 x :=
  supported_iff check_d171608ee244_57 x
example : tests check_d171608ee244_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97e8557f0368_72 : Rule := ⟨"97e8557f0368_72", .criminal, "构成犯罪的"⟩
theorem rule_97e8557f0368_72 (x : Evidence) :
    review check_97e8557f0368_72 x = .criminal ↔ supported check_97e8557f0368_72 x :=
  supported_iff check_97e8557f0368_72 x
example : tests check_97e8557f0368_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42d4e63e4bc2_32 : Rule := ⟨"42d4e63e4bc2_32", .criminal, "构成犯罪的"⟩
theorem rule_42d4e63e4bc2_32 (x : Evidence) :
    review check_42d4e63e4bc2_32 x = .criminal ↔ supported check_42d4e63e4bc2_32 x :=
  supported_iff check_42d4e63e4bc2_32 x
example : tests check_42d4e63e4bc2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42d4e63e4bc2_34 : Rule := ⟨"42d4e63e4bc2_34", .criminal, "构成犯罪的"⟩
theorem rule_42d4e63e4bc2_34 (x : Evidence) :
    review check_42d4e63e4bc2_34 x = .criminal ↔ supported check_42d4e63e4bc2_34 x :=
  supported_iff check_42d4e63e4bc2_34 x
example : tests check_42d4e63e4bc2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51f6bbf57ecc_46 : Rule := ⟨"51f6bbf57ecc_46", .criminal, "构成犯罪的"⟩
theorem rule_51f6bbf57ecc_46 (x : Evidence) :
    review check_51f6bbf57ecc_46 x = .criminal ↔ supported check_51f6bbf57ecc_46 x :=
  supported_iff check_51f6bbf57ecc_46 x
example : tests check_51f6bbf57ecc_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2aa8d306f41a_50 : Rule := ⟨"2aa8d306f41a_50", .criminal, "构成犯罪的"⟩
theorem rule_2aa8d306f41a_50 (x : Evidence) :
    review check_2aa8d306f41a_50 x = .criminal ↔ supported check_2aa8d306f41a_50 x :=
  supported_iff check_2aa8d306f41a_50 x
example : tests check_2aa8d306f41a_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9845eba9a994_52 : Rule := ⟨"9845eba9a994_52", .criminal, "构成犯罪的"⟩
theorem rule_9845eba9a994_52 (x : Evidence) :
    review check_9845eba9a994_52 x = .criminal ↔ supported check_9845eba9a994_52 x :=
  supported_iff check_9845eba9a994_52 x
example : tests check_9845eba9a994_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9845eba9a994_55 : Rule := ⟨"9845eba9a994_55", .criminal, "构成犯罪的"⟩
theorem rule_9845eba9a994_55 (x : Evidence) :
    review check_9845eba9a994_55 x = .criminal ↔ supported check_9845eba9a994_55 x :=
  supported_iff check_9845eba9a994_55 x
example : tests check_9845eba9a994_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9845eba9a994_57 : Rule := ⟨"9845eba9a994_57", .criminal, "构成犯罪的"⟩
theorem rule_9845eba9a994_57 (x : Evidence) :
    review check_9845eba9a994_57 x = .criminal ↔ supported check_9845eba9a994_57 x :=
  supported_iff check_9845eba9a994_57 x
example : tests check_9845eba9a994_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90dd59f693af_42 : Rule := ⟨"90dd59f693af_42", .criminal, "构成犯罪的"⟩
theorem rule_90dd59f693af_42 (x : Evidence) :
    review check_90dd59f693af_42 x = .criminal ↔ supported check_90dd59f693af_42 x :=
  supported_iff check_90dd59f693af_42 x
example : tests check_90dd59f693af_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4127df071bb_72 : Rule := ⟨"c4127df071bb_72", .criminal, "构成犯罪的"⟩
theorem rule_c4127df071bb_72 (x : Evidence) :
    review check_c4127df071bb_72 x = .criminal ↔ supported check_c4127df071bb_72 x :=
  supported_iff check_c4127df071bb_72 x
example : tests check_c4127df071bb_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4127df071bb_81 : Rule := ⟨"c4127df071bb_81", .criminal, "构成犯罪的"⟩
theorem rule_c4127df071bb_81 (x : Evidence) :
    review check_c4127df071bb_81 x = .criminal ↔ supported check_c4127df071bb_81 x :=
  supported_iff check_c4127df071bb_81 x
example : tests check_c4127df071bb_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_3f085cebdfae_11 : Rule := ⟨"3f085cebdfae_11", .regulations, "法律、法规另有规定的"⟩
theorem rule_3f085cebdfae_11 (x : Evidence) :
    review check_3f085cebdfae_11 x = .follow ↔ supported check_3f085cebdfae_11 x :=
  supported_iff check_3f085cebdfae_11 x
example : tests check_3f085cebdfae_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f085cebdfae_62 : Rule := ⟨"3f085cebdfae_62", .criminal, "构成犯罪的"⟩
theorem rule_3f085cebdfae_62 (x : Evidence) :
    review check_3f085cebdfae_62 x = .criminal ↔ supported check_3f085cebdfae_62 x :=
  supported_iff check_3f085cebdfae_62 x
example : tests check_3f085cebdfae_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65f63c8970f6_26 : Rule := ⟨"65f63c8970f6_26", .criminal, "构成犯罪的"⟩
theorem rule_65f63c8970f6_26 (x : Evidence) :
    review check_65f63c8970f6_26 x = .criminal ↔ supported check_65f63c8970f6_26 x :=
  supported_iff check_65f63c8970f6_26 x
example : tests check_65f63c8970f6_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73ae437a02ae_44 : Rule := ⟨"73ae437a02ae_44", .criminal, "构成犯罪的"⟩
theorem rule_73ae437a02ae_44 (x : Evidence) :
    review check_73ae437a02ae_44 x = .criminal ↔ supported check_73ae437a02ae_44 x :=
  supported_iff check_73ae437a02ae_44 x
example : tests check_73ae437a02ae_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73ae437a02ae_45 : Rule := ⟨"73ae437a02ae_45", .criminal, "构成犯罪的"⟩
theorem rule_73ae437a02ae_45 (x : Evidence) :
    review check_73ae437a02ae_45 x = .criminal ↔ supported check_73ae437a02ae_45 x :=
  supported_iff check_73ae437a02ae_45 x
example : tests check_73ae437a02ae_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f213ae6c14b_27 : Rule := ⟨"4f213ae6c14b_27", .criminal, "构成犯罪的"⟩
theorem rule_4f213ae6c14b_27 (x : Evidence) :
    review check_4f213ae6c14b_27 x = .criminal ↔ supported check_4f213ae6c14b_27 x :=
  supported_iff check_4f213ae6c14b_27 x
example : tests check_4f213ae6c14b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f213ae6c14b_33 : Rule := ⟨"4f213ae6c14b_33", .criminal, "构成犯罪的"⟩
theorem rule_4f213ae6c14b_33 (x : Evidence) :
    review check_4f213ae6c14b_33 x = .criminal ↔ supported check_4f213ae6c14b_33 x :=
  supported_iff check_4f213ae6c14b_33 x
example : tests check_4f213ae6c14b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f213ae6c14b_35 : Rule := ⟨"4f213ae6c14b_35", .criminal, "构成犯罪的"⟩
theorem rule_4f213ae6c14b_35 (x : Evidence) :
    review check_4f213ae6c14b_35 x = .criminal ↔ supported check_4f213ae6c14b_35 x :=
  supported_iff check_4f213ae6c14b_35 x
example : tests check_4f213ae6c14b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99faa2112e8c_66 : Rule := ⟨"99faa2112e8c_66", .criminal, "构成犯罪的"⟩
theorem rule_99faa2112e8c_66 (x : Evidence) :
    review check_99faa2112e8c_66 x = .criminal ↔ supported check_99faa2112e8c_66 x :=
  supported_iff check_99faa2112e8c_66 x
example : tests check_99faa2112e8c_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61ba3e15cbbf_28 : Rule := ⟨"61ba3e15cbbf_28", .criminal, "构成犯罪的"⟩
theorem rule_61ba3e15cbbf_28 (x : Evidence) :
    review check_61ba3e15cbbf_28 x = .criminal ↔ supported check_61ba3e15cbbf_28 x :=
  supported_iff check_61ba3e15cbbf_28 x
example : tests check_61ba3e15cbbf_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61ba3e15cbbf_29 : Rule := ⟨"61ba3e15cbbf_29", .criminal, "构成犯罪的"⟩
theorem rule_61ba3e15cbbf_29 (x : Evidence) :
    review check_61ba3e15cbbf_29 x = .criminal ↔ supported check_61ba3e15cbbf_29 x :=
  supported_iff check_61ba3e15cbbf_29 x
example : tests check_61ba3e15cbbf_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b60a6dd5fd31_51 : Rule := ⟨"b60a6dd5fd31_51", .criminal, "构成犯罪的"⟩
theorem rule_b60a6dd5fd31_51 (x : Evidence) :
    review check_b60a6dd5fd31_51 x = .criminal ↔ supported check_b60a6dd5fd31_51 x :=
  supported_iff check_b60a6dd5fd31_51 x
example : tests check_b60a6dd5fd31_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d81165adba48_42 : Rule := ⟨"d81165adba48_42", .criminal, "构成犯罪的"⟩
theorem rule_d81165adba48_42 (x : Evidence) :
    review check_d81165adba48_42 x = .criminal ↔ supported check_d81165adba48_42 x :=
  supported_iff check_d81165adba48_42 x
example : tests check_d81165adba48_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b2b9d4ca953_59 : Rule := ⟨"8b2b9d4ca953_59", .criminal, "构成犯罪的"⟩
theorem rule_8b2b9d4ca953_59 (x : Evidence) :
    review check_8b2b9d4ca953_59 x = .criminal ↔ supported check_8b2b9d4ca953_59 x :=
  supported_iff check_8b2b9d4ca953_59 x
example : tests check_8b2b9d4ca953_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f226822ee1b4_40 : Rule := ⟨"f226822ee1b4_40", .criminal, "构成犯罪的"⟩
theorem rule_f226822ee1b4_40 (x : Evidence) :
    review check_f226822ee1b4_40 x = .criminal ↔ supported check_f226822ee1b4_40 x :=
  supported_iff check_f226822ee1b4_40 x
example : tests check_f226822ee1b4_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f226822ee1b4_46 : Rule := ⟨"f226822ee1b4_46", .criminal, "构成犯罪的"⟩
theorem rule_f226822ee1b4_46 (x : Evidence) :
    review check_f226822ee1b4_46 x = .criminal ↔ supported check_f226822ee1b4_46 x :=
  supported_iff check_f226822ee1b4_46 x
example : tests check_f226822ee1b4_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d01c3ceb63c_59 : Rule := ⟨"4d01c3ceb63c_59", .criminal, "构成犯罪的"⟩
theorem rule_4d01c3ceb63c_59 (x : Evidence) :
    review check_4d01c3ceb63c_59 x = .criminal ↔ supported check_4d01c3ceb63c_59 x :=
  supported_iff check_4d01c3ceb63c_59 x
example : tests check_4d01c3ceb63c_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd5974a5473a_64 : Rule := ⟨"bd5974a5473a_64", .criminal, "构成犯罪的"⟩
theorem rule_bd5974a5473a_64 (x : Evidence) :
    review check_bd5974a5473a_64 x = .criminal ↔ supported check_bd5974a5473a_64 x :=
  supported_iff check_bd5974a5473a_64 x
example : tests check_bd5974a5473a_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd5974a5473a_65 : Rule := ⟨"bd5974a5473a_65", .criminal, "构成犯罪的"⟩
theorem rule_bd5974a5473a_65 (x : Evidence) :
    review check_bd5974a5473a_65 x = .criminal ↔ supported check_bd5974a5473a_65 x :=
  supported_iff check_bd5974a5473a_65 x
example : tests check_bd5974a5473a_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0445e0254d69_22 : Rule := ⟨"0445e0254d69_22", .criminal, "构成犯罪的"⟩
theorem rule_0445e0254d69_22 (x : Evidence) :
    review check_0445e0254d69_22 x = .criminal ↔ supported check_0445e0254d69_22 x :=
  supported_iff check_0445e0254d69_22 x
example : tests check_0445e0254d69_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0445e0254d69_25 : Rule := ⟨"0445e0254d69_25", .criminal, "构成犯罪的"⟩
theorem rule_0445e0254d69_25 (x : Evidence) :
    review check_0445e0254d69_25 x = .criminal ↔ supported check_0445e0254d69_25 x :=
  supported_iff check_0445e0254d69_25 x
example : tests check_0445e0254d69_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43572fc1f7f1_34 : Rule := ⟨"43572fc1f7f1_34", .criminal, "构成犯罪的"⟩
theorem rule_43572fc1f7f1_34 (x : Evidence) :
    review check_43572fc1f7f1_34 x = .criminal ↔ supported check_43572fc1f7f1_34 x :=
  supported_iff check_43572fc1f7f1_34 x
example : tests check_43572fc1f7f1_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a93d9ae69e7_41 : Rule := ⟨"7a93d9ae69e7_41", .criminal, "构成犯罪的"⟩
theorem rule_7a93d9ae69e7_41 (x : Evidence) :
    review check_7a93d9ae69e7_41 x = .criminal ↔ supported check_7a93d9ae69e7_41 x :=
  supported_iff check_7a93d9ae69e7_41 x
example : tests check_7a93d9ae69e7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a93d9ae69e7_42 : Rule := ⟨"7a93d9ae69e7_42", .criminal, "构成犯罪的"⟩
theorem rule_7a93d9ae69e7_42 (x : Evidence) :
    review check_7a93d9ae69e7_42 x = .criminal ↔ supported check_7a93d9ae69e7_42 x :=
  supported_iff check_7a93d9ae69e7_42 x
example : tests check_7a93d9ae69e7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a93d9ae69e7_43 : Rule := ⟨"7a93d9ae69e7_43", .criminal, "构成犯罪的"⟩
theorem rule_7a93d9ae69e7_43 (x : Evidence) :
    review check_7a93d9ae69e7_43 x = .criminal ↔ supported check_7a93d9ae69e7_43 x :=
  supported_iff check_7a93d9ae69e7_43 x
example : tests check_7a93d9ae69e7_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a93d9ae69e7_45 : Rule := ⟨"7a93d9ae69e7_45", .criminal, "构成犯罪的"⟩
theorem rule_7a93d9ae69e7_45 (x : Evidence) :
    review check_7a93d9ae69e7_45 x = .criminal ↔ supported check_7a93d9ae69e7_45 x :=
  supported_iff check_7a93d9ae69e7_45 x
example : tests check_7a93d9ae69e7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_c1d7edb43805_50 : Rule := ⟨"c1d7edb43805_50", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_c1d7edb43805_50 (x : Evidence) :
    review check_c1d7edb43805_50 x = .follow ↔ supported check_c1d7edb43805_50 x :=
  supported_iff check_c1d7edb43805_50 x
example : tests check_c1d7edb43805_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a97898b6f428_67 : Rule := ⟨"a97898b6f428_67", .criminal, "构成犯罪的"⟩
theorem rule_a97898b6f428_67 (x : Evidence) :
    review check_a97898b6f428_67 x = .criminal ↔ supported check_a97898b6f428_67 x :=
  supported_iff check_a97898b6f428_67 x
example : tests check_a97898b6f428_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b31ded5f9ff3_62 : Rule := ⟨"b31ded5f9ff3_62", .criminal, "构成犯罪的"⟩
theorem rule_b31ded5f9ff3_62 (x : Evidence) :
    review check_b31ded5f9ff3_62 x = .criminal ↔ supported check_b31ded5f9ff3_62 x :=
  supported_iff check_b31ded5f9ff3_62 x
example : tests check_b31ded5f9ff3_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_898ca07b41fa_36 : Rule := ⟨"898ca07b41fa_36", .criminal, "构成犯罪的"⟩
theorem rule_898ca07b41fa_36 (x : Evidence) :
    review check_898ca07b41fa_36 x = .criminal ↔ supported check_898ca07b41fa_36 x :=
  supported_iff check_898ca07b41fa_36 x
example : tests check_898ca07b41fa_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_898ca07b41fa_39 : Rule := ⟨"898ca07b41fa_39", .criminal, "构成犯罪的"⟩
theorem rule_898ca07b41fa_39 (x : Evidence) :
    review check_898ca07b41fa_39 x = .criminal ↔ supported check_898ca07b41fa_39 x :=
  supported_iff check_898ca07b41fa_39 x
example : tests check_898ca07b41fa_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_846e66bfed8a_45 : Rule := ⟨"846e66bfed8a_45", .criminal, "构成犯罪的"⟩
theorem rule_846e66bfed8a_45 (x : Evidence) :
    review check_846e66bfed8a_45 x = .criminal ↔ supported check_846e66bfed8a_45 x :=
  supported_iff check_846e66bfed8a_45 x
example : tests check_846e66bfed8a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_846e66bfed8a_46 : Rule := ⟨"846e66bfed8a_46", .criminal, "构成犯罪的"⟩
theorem rule_846e66bfed8a_46 (x : Evidence) :
    review check_846e66bfed8a_46 x = .criminal ↔ supported check_846e66bfed8a_46 x :=
  supported_iff check_846e66bfed8a_46 x
example : tests check_846e66bfed8a_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15cc1f10c5cf_47 : Rule := ⟨"15cc1f10c5cf_47", .criminal, "构成犯罪的"⟩
theorem rule_15cc1f10c5cf_47 (x : Evidence) :
    review check_15cc1f10c5cf_47 x = .criminal ↔ supported check_15cc1f10c5cf_47 x :=
  supported_iff check_15cc1f10c5cf_47 x
example : tests check_15cc1f10c5cf_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c815777aa26_39 : Rule := ⟨"7c815777aa26_39", .criminal, "构成犯罪的"⟩
theorem rule_7c815777aa26_39 (x : Evidence) :
    review check_7c815777aa26_39 x = .criminal ↔ supported check_7c815777aa26_39 x :=
  supported_iff check_7c815777aa26_39 x
example : tests check_7c815777aa26_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c815777aa26_41 : Rule := ⟨"7c815777aa26_41", .criminal, "构成犯罪的"⟩
theorem rule_7c815777aa26_41 (x : Evidence) :
    review check_7c815777aa26_41 x = .criminal ↔ supported check_7c815777aa26_41 x :=
  supported_iff check_7c815777aa26_41 x
example : tests check_7c815777aa26_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第九十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19272fb95564_91 : Rule := ⟨"19272fb95564_91", .criminal, "构成犯罪的"⟩
theorem rule_19272fb95564_91 (x : Evidence) :
    review check_19272fb95564_91 x = .criminal ↔ supported check_19272fb95564_91 x :=
  supported_iff check_19272fb95564_91 x
example : tests check_19272fb95564_91 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82fe368a224f_34 : Rule := ⟨"82fe368a224f_34", .criminal, "构成犯罪的"⟩
theorem rule_82fe368a224f_34 (x : Evidence) :
    review check_82fe368a224f_34 x = .criminal ↔ supported check_82fe368a224f_34 x :=
  supported_iff check_82fe368a224f_34 x
example : tests check_82fe368a224f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
