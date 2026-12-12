import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7def60b050f4_41 : Rule := ⟨"7def60b050f4_41", .criminal, "构成犯罪的"⟩
theorem rule_7def60b050f4_41 (x : Evidence) :
    review check_7def60b050f4_41 x = .criminal ↔ supported check_7def60b050f4_41 x :=
  supported_iff check_7def60b050f4_41 x
example : tests check_7def60b050f4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7def60b050f4_43 : Rule := ⟨"7def60b050f4_43", .criminal, "构成犯罪的"⟩
theorem rule_7def60b050f4_43 (x : Evidence) :
    review check_7def60b050f4_43 x = .criminal ↔ supported check_7def60b050f4_43 x :=
  supported_iff check_7def60b050f4_43 x
example : tests check_7def60b050f4_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市专利保护和促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bde2e7c170964
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_710ef395e3dc_19 : Rule := ⟨"710ef395e3dc_19", .criminal, "构成犯罪的"⟩
theorem rule_710ef395e3dc_19 (x : Evidence) :
    review check_710ef395e3dc_19 x = .criminal ↔ supported check_710ef395e3dc_19 x :=
  supported_iff check_710ef395e3dc_19 x
example : tests check_710ef395e3dc_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdab1d75184a_34 : Rule := ⟨"bdab1d75184a_34", .criminal, "构成犯罪的"⟩
theorem rule_bdab1d75184a_34 (x : Evidence) :
    review check_bdab1d75184a_34 x = .criminal ↔ supported check_bdab1d75184a_34 x :=
  supported_iff check_bdab1d75184a_34 x
example : tests check_bdab1d75184a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十七条（节选）　对违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_49c462488d24_57 : Rule := ⟨"49c462488d24_57", .regulations, "对违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_49c462488d24_57 (x : Evidence) :
    review check_49c462488d24_57 x = .follow ↔ supported check_49c462488d24_57 x :=
  supported_iff check_49c462488d24_57 x
example : tests check_49c462488d24_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c678874e1e1_28 : Rule := ⟨"4c678874e1e1_28", .criminal, "构成犯罪的"⟩
theorem rule_4c678874e1e1_28 (x : Evidence) :
    review check_4c678874e1e1_28 x = .criminal ↔ supported check_4c678874e1e1_28 x :=
  supported_iff check_4c678874e1e1_28 x
example : tests check_4c678874e1e1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_0b518ae15e59_23 : Rule := ⟨"0b518ae15e59_23", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_0b518ae15e59_23 (x : Evidence) :
    review check_0b518ae15e59_23 x = .follow ↔ supported check_0b518ae15e59_23 x :=
  supported_iff check_0b518ae15e59_23 x
example : tests check_0b518ae15e59_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_565ba11932a5_38 : Rule := ⟨"565ba11932a5_38", .criminal, "构成犯罪的"⟩
theorem rule_565ba11932a5_38 (x : Evidence) :
    review check_565ba11932a5_38 x = .criminal ↔ supported check_565ba11932a5_38 x :=
  supported_iff check_565ba11932a5_38 x
example : tests check_565ba11932a5_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_565ba11932a5_39 : Rule := ⟨"565ba11932a5_39", .criminal, "构成犯罪的"⟩
theorem rule_565ba11932a5_39 (x : Evidence) :
    review check_565ba11932a5_39 x = .criminal ↔ supported check_565ba11932a5_39 x :=
  supported_iff check_565ba11932a5_39 x
example : tests check_565ba11932a5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29dd1a75d8ad_45 : Rule := ⟨"29dd1a75d8ad_45", .criminal, "构成犯罪的"⟩
theorem rule_29dd1a75d8ad_45 (x : Evidence) :
    review check_29dd1a75d8ad_45 x = .criminal ↔ supported check_29dd1a75d8ad_45 x :=
  supported_iff check_29dd1a75d8ad_45 x
example : tests check_29dd1a75d8ad_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee33a9bef93f_56 : Rule := ⟨"ee33a9bef93f_56", .criminal, "构成犯罪的"⟩
theorem rule_ee33a9bef93f_56 (x : Evidence) :
    review check_ee33a9bef93f_56 x = .criminal ↔ supported check_ee33a9bef93f_56 x :=
  supported_iff check_ee33a9bef93f_56 x
example : tests check_ee33a9bef93f_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf1f06d0e7b9_28 : Rule := ⟨"bf1f06d0e7b9_28", .criminal, "构成犯罪的"⟩
theorem rule_bf1f06d0e7b9_28 (x : Evidence) :
    review check_bf1f06d0e7b9_28 x = .criminal ↔ supported check_bf1f06d0e7b9_28 x :=
  supported_iff check_bf1f06d0e7b9_28 x
example : tests check_bf1f06d0e7b9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8e710213dd4_41 : Rule := ⟨"f8e710213dd4_41", .criminal, "构成犯罪的"⟩
theorem rule_f8e710213dd4_41 (x : Evidence) :
    review check_f8e710213dd4_41 x = .criminal ↔ supported check_f8e710213dd4_41 x :=
  supported_iff check_f8e710213dd4_41 x
example : tests check_f8e710213dd4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8e710213dd4_43 : Rule := ⟨"f8e710213dd4_43", .criminal, "构成犯罪的"⟩
theorem rule_f8e710213dd4_43 (x : Evidence) :
    review check_f8e710213dd4_43 x = .criminal ↔ supported check_f8e710213dd4_43 x :=
  supported_iff check_f8e710213dd4_43 x
example : tests check_f8e710213dd4_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8e710213dd4_47 : Rule := ⟨"f8e710213dd4_47", .criminal, "构成犯罪的"⟩
theorem rule_f8e710213dd4_47 (x : Evidence) :
    review check_f8e710213dd4_47 x = .criminal ↔ supported check_f8e710213dd4_47 x :=
  supported_iff check_f8e710213dd4_47 x
example : tests check_f8e710213dd4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b5e15663763_10 : Rule := ⟨"6b5e15663763_10", .criminal, "构成犯罪的"⟩
theorem rule_6b5e15663763_10 (x : Evidence) :
    review check_6b5e15663763_10 x = .criminal ↔ supported check_6b5e15663763_10 x :=
  supported_iff check_6b5e15663763_10 x
example : tests check_6b5e15663763_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac70a1a9a5c4_60 : Rule := ⟨"ac70a1a9a5c4_60", .criminal, "构成犯罪的"⟩
theorem rule_ac70a1a9a5c4_60 (x : Evidence) :
    review check_ac70a1a9a5c4_60 x = .criminal ↔ supported check_ac70a1a9a5c4_60 x :=
  supported_iff check_ac70a1a9a5c4_60 x
example : tests check_ac70a1a9a5c4_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c559b71113f0_60 : Rule := ⟨"c559b71113f0_60", .criminal, "构成犯罪的"⟩
theorem rule_c559b71113f0_60 (x : Evidence) :
    review check_c559b71113f0_60 x = .criminal ↔ supported check_c559b71113f0_60 x :=
  supported_iff check_c559b71113f0_60 x
example : tests check_c559b71113f0_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9082bdd79955_74 : Rule := ⟨"9082bdd79955_74", .criminal, "构成犯罪的"⟩
theorem rule_9082bdd79955_74 (x : Evidence) :
    review check_9082bdd79955_74 x = .criminal ↔ supported check_9082bdd79955_74 x :=
  supported_iff check_9082bdd79955_74 x
example : tests check_9082bdd79955_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a711f98c7327_29 : Rule := ⟨"a711f98c7327_29", .criminal, "构成犯罪的"⟩
theorem rule_a711f98c7327_29 (x : Evidence) :
    review check_a711f98c7327_29 x = .criminal ↔ supported check_a711f98c7327_29 x :=
  supported_iff check_a711f98c7327_29 x
example : tests check_a711f98c7327_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9130055c8cc_55 : Rule := ⟨"f9130055c8cc_55", .criminal, "构成犯罪的"⟩
theorem rule_f9130055c8cc_55 (x : Evidence) :
    review check_f9130055c8cc_55 x = .criminal ↔ supported check_f9130055c8cc_55 x :=
  supported_iff check_f9130055c8cc_55 x
example : tests check_f9130055c8cc_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9130055c8cc_56 : Rule := ⟨"f9130055c8cc_56", .criminal, "构成犯罪的"⟩
theorem rule_f9130055c8cc_56 (x : Evidence) :
    review check_f9130055c8cc_56 x = .criminal ↔ supported check_f9130055c8cc_56 x :=
  supported_iff check_f9130055c8cc_56 x
example : tests check_f9130055c8cc_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2697bb2360ec_16 : Rule := ⟨"2697bb2360ec_16", .criminal, "构成犯罪的"⟩
theorem rule_2697bb2360ec_16 (x : Evidence) :
    review check_2697bb2360ec_16 x = .criminal ↔ supported check_2697bb2360ec_16 x :=
  supported_iff check_2697bb2360ec_16 x
example : tests check_2697bb2360ec_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_2697bb2360ec_17 : Rule := ⟨"2697bb2360ec_17", .criminal, "构成犯罪的"⟩
theorem rule_2697bb2360ec_17 (x : Evidence) :
    review check_2697bb2360ec_17 x = .criminal ↔ supported check_2697bb2360ec_17 x :=
  supported_iff check_2697bb2360ec_17 x
example : tests check_2697bb2360ec_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd6d64d17615_35 : Rule := ⟨"bd6d64d17615_35", .criminal, "构成犯罪的"⟩
theorem rule_bd6d64d17615_35 (x : Evidence) :
    review check_bd6d64d17615_35 x = .criminal ↔ supported check_bd6d64d17615_35 x :=
  supported_iff check_bd6d64d17615_35 x
example : tests check_bd6d64d17615_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd6d64d17615_38 : Rule := ⟨"bd6d64d17615_38", .criminal, "构成犯罪的"⟩
theorem rule_bd6d64d17615_38 (x : Evidence) :
    review check_bd6d64d17615_38 x = .criminal ↔ supported check_bd6d64d17615_38 x :=
  supported_iff check_bd6d64d17615_38 x
example : tests check_bd6d64d17615_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05334fdfe300_50 : Rule := ⟨"05334fdfe300_50", .criminal, "构成犯罪的"⟩
theorem rule_05334fdfe300_50 (x : Evidence) :
    review check_05334fdfe300_50 x = .criminal ↔ supported check_05334fdfe300_50 x :=
  supported_iff check_05334fdfe300_50 x
example : tests check_05334fdfe300_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae4730b3c2da_58 : Rule := ⟨"ae4730b3c2da_58", .criminal, "构成犯罪的"⟩
theorem rule_ae4730b3c2da_58 (x : Evidence) :
    review check_ae4730b3c2da_58 x = .criminal ↔ supported check_ae4730b3c2da_58 x :=
  supported_iff check_ae4730b3c2da_58 x
example : tests check_ae4730b3c2da_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_bf01e52da037_2 : Rule := ⟨"bf01e52da037_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_bf01e52da037_2 (x : Evidence) :
    review check_bf01e52da037_2 x = .follow ↔ supported check_bf01e52da037_2 x :=
  supported_iff check_bf01e52da037_2 x
example : tests check_bf01e52da037_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第二十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_bf01e52da037_23 : Rule := ⟨"bf01e52da037_23", .regulations, "法律、法规另有规定的"⟩
theorem rule_bf01e52da037_23 (x : Evidence) :
    review check_bf01e52da037_23 x = .follow ↔ supported check_bf01e52da037_23 x :=
  supported_iff check_bf01e52da037_23 x
example : tests check_bf01e52da037_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e73e734fcea9_43 : Rule := ⟨"e73e734fcea9_43", .criminal, "构成犯罪的"⟩
theorem rule_e73e734fcea9_43 (x : Evidence) :
    review check_e73e734fcea9_43 x = .criminal ↔ supported check_e73e734fcea9_43 x :=
  supported_iff check_e73e734fcea9_43 x
example : tests check_e73e734fcea9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96bfb17d468d_61 : Rule := ⟨"96bfb17d468d_61", .criminal, "构成犯罪的"⟩
theorem rule_96bfb17d468d_61 (x : Evidence) :
    review check_96bfb17d468d_61 x = .criminal ↔ supported check_96bfb17d468d_61 x :=
  supported_iff check_96bfb17d468d_61 x
example : tests check_96bfb17d468d_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_139a36455d9b_51 : Rule := ⟨"139a36455d9b_51", .criminal, "构成犯罪的"⟩
theorem rule_139a36455d9b_51 (x : Evidence) :
    review check_139a36455d9b_51 x = .criminal ↔ supported check_139a36455d9b_51 x :=
  supported_iff check_139a36455d9b_51 x
example : tests check_139a36455d9b_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d783a2744d0_55 : Rule := ⟨"9d783a2744d0_55", .criminal, "构成犯罪的"⟩
theorem rule_9d783a2744d0_55 (x : Evidence) :
    review check_9d783a2744d0_55 x = .criminal ↔ supported check_9d783a2744d0_55 x :=
  supported_iff check_9d783a2744d0_55 x
example : tests check_9d783a2744d0_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d783a2744d0_59 : Rule := ⟨"9d783a2744d0_59", .criminal, "构成犯罪的"⟩
theorem rule_9d783a2744d0_59 (x : Evidence) :
    review check_9d783a2744d0_59 x = .criminal ↔ supported check_9d783a2744d0_59 x :=
  supported_iff check_9d783a2744d0_59 x
example : tests check_9d783a2744d0_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a50098e4f01b_45 : Rule := ⟨"a50098e4f01b_45", .criminal, "构成犯罪的"⟩
theorem rule_a50098e4f01b_45 (x : Evidence) :
    review check_a50098e4f01b_45 x = .criminal ↔ supported check_a50098e4f01b_45 x :=
  supported_iff check_a50098e4f01b_45 x
example : tests check_a50098e4f01b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66dcc5a3f5d9_50 : Rule := ⟨"66dcc5a3f5d9_50", .criminal, "构成犯罪的"⟩
theorem rule_66dcc5a3f5d9_50 (x : Evidence) :
    review check_66dcc5a3f5d9_50 x = .criminal ↔ supported check_66dcc5a3f5d9_50 x :=
  supported_iff check_66dcc5a3f5d9_50 x
example : tests check_66dcc5a3f5d9_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c057acaf272e_38 : Rule := ⟨"c057acaf272e_38", .criminal, "构成犯罪的"⟩
theorem rule_c057acaf272e_38 (x : Evidence) :
    review check_c057acaf272e_38 x = .criminal ↔ supported check_c057acaf272e_38 x :=
  supported_iff check_c057acaf272e_38 x
example : tests check_c057acaf272e_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9097eda5949_48 : Rule := ⟨"f9097eda5949_48", .criminal, "构成犯罪的"⟩
theorem rule_f9097eda5949_48 (x : Evidence) :
    review check_f9097eda5949_48 x = .criminal ↔ supported check_f9097eda5949_48 x :=
  supported_iff check_f9097eda5949_48 x
example : tests check_f9097eda5949_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6da637f67460_30 : Rule := ⟨"6da637f67460_30", .criminal, "构成犯罪的"⟩
theorem rule_6da637f67460_30 (x : Evidence) :
    review check_6da637f67460_30 x = .criminal ↔ supported check_6da637f67460_30 x :=
  supported_iff check_6da637f67460_30 x
example : tests check_6da637f67460_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8965c6c24b5d_22 : Rule := ⟨"8965c6c24b5d_22", .criminal, "构成犯罪的"⟩
theorem rule_8965c6c24b5d_22 (x : Evidence) :
    review check_8965c6c24b5d_22 x = .criminal ↔ supported check_8965c6c24b5d_22 x :=
  supported_iff check_8965c6c24b5d_22 x
example : tests check_8965c6c24b5d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82e2f0530a7e_27 : Rule := ⟨"82e2f0530a7e_27", .criminal, "构成犯罪的"⟩
theorem rule_82e2f0530a7e_27 (x : Evidence) :
    review check_82e2f0530a7e_27 x = .criminal ↔ supported check_82e2f0530a7e_27 x :=
  supported_iff check_82e2f0530a7e_27 x
example : tests check_82e2f0530a7e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7fd2a85a6232_87 : Rule := ⟨"7fd2a85a6232_87", .criminal, "构成犯罪的"⟩
theorem rule_7fd2a85a6232_87 (x : Evidence) :
    review check_7fd2a85a6232_87 x = .criminal ↔ supported check_7fd2a85a6232_87 x :=
  supported_iff check_7fd2a85a6232_87 x
example : tests check_7fd2a85a6232_87 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97846c2bffa8_41 : Rule := ⟨"97846c2bffa8_41", .criminal, "构成犯罪的"⟩
theorem rule_97846c2bffa8_41 (x : Evidence) :
    review check_97846c2bffa8_41 x = .criminal ↔ supported check_97846c2bffa8_41 x :=
  supported_iff check_97846c2bffa8_41 x
example : tests check_97846c2bffa8_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_892ede9c75cb_34 : Rule := ⟨"892ede9c75cb_34", .criminal, "构成犯罪的"⟩
theorem rule_892ede9c75cb_34 (x : Evidence) :
    review check_892ede9c75cb_34 x = .criminal ↔ supported check_892ede9c75cb_34 x :=
  supported_iff check_892ede9c75cb_34 x
example : tests check_892ede9c75cb_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_892ede9c75cb_35 : Rule := ⟨"892ede9c75cb_35", .criminal, "构成犯罪的"⟩
theorem rule_892ede9c75cb_35 (x : Evidence) :
    review check_892ede9c75cb_35 x = .criminal ↔ supported check_892ede9c75cb_35 x :=
  supported_iff check_892ede9c75cb_35 x
example : tests check_892ede9c75cb_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b64f3448075_23 : Rule := ⟨"0b64f3448075_23", .criminal, "构成犯罪的"⟩
theorem rule_0b64f3448075_23 (x : Evidence) :
    review check_0b64f3448075_23 x = .criminal ↔ supported check_0b64f3448075_23 x :=
  supported_iff check_0b64f3448075_23 x
example : tests check_0b64f3448075_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b64f3448075_24 : Rule := ⟨"0b64f3448075_24", .criminal, "构成犯罪的"⟩
theorem rule_0b64f3448075_24 (x : Evidence) :
    review check_0b64f3448075_24 x = .criminal ↔ supported check_0b64f3448075_24 x :=
  supported_iff check_0b64f3448075_24 x
example : tests check_0b64f3448075_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44d37c6babfb_57 : Rule := ⟨"44d37c6babfb_57", .criminal, "构成犯罪的"⟩
theorem rule_44d37c6babfb_57 (x : Evidence) :
    review check_44d37c6babfb_57 x = .criminal ↔ supported check_44d37c6babfb_57 x :=
  supported_iff check_44d37c6babfb_57 x
example : tests check_44d37c6babfb_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec3525720597_55 : Rule := ⟨"ec3525720597_55", .criminal, "构成犯罪的"⟩
theorem rule_ec3525720597_55 (x : Evidence) :
    review check_ec3525720597_55 x = .criminal ↔ supported check_ec3525720597_55 x :=
  supported_iff check_ec3525720597_55 x
example : tests check_ec3525720597_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec3525720597_58 : Rule := ⟨"ec3525720597_58", .criminal, "构成犯罪的"⟩
theorem rule_ec3525720597_58 (x : Evidence) :
    review check_ec3525720597_58 x = .criminal ↔ supported check_ec3525720597_58 x :=
  supported_iff check_ec3525720597_58 x
example : tests check_ec3525720597_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3b001ac09d2_49 : Rule := ⟨"d3b001ac09d2_49", .criminal, "构成犯罪的"⟩
theorem rule_d3b001ac09d2_49 (x : Evidence) :
    review check_d3b001ac09d2_49 x = .criminal ↔ supported check_d3b001ac09d2_49 x :=
  supported_iff check_d3b001ac09d2_49 x
example : tests check_d3b001ac09d2_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ed59a425910_40 : Rule := ⟨"6ed59a425910_40", .criminal, "构成犯罪的"⟩
theorem rule_6ed59a425910_40 (x : Evidence) :
    review check_6ed59a425910_40 x = .criminal ↔ supported check_6ed59a425910_40 x :=
  supported_iff check_6ed59a425910_40 x
example : tests check_6ed59a425910_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f869bbc21598_24 : Rule := ⟨"f869bbc21598_24", .criminal, "构成犯罪的"⟩
theorem rule_f869bbc21598_24 (x : Evidence) :
    review check_f869bbc21598_24 x = .criminal ↔ supported check_f869bbc21598_24 x :=
  supported_iff check_f869bbc21598_24 x
example : tests check_f869bbc21598_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bec106dd19b2_45 : Rule := ⟨"bec106dd19b2_45", .criminal, "构成犯罪的"⟩
theorem rule_bec106dd19b2_45 (x : Evidence) :
    review check_bec106dd19b2_45 x = .criminal ↔ supported check_bec106dd19b2_45 x :=
  supported_iff check_bec106dd19b2_45 x
example : tests check_bec106dd19b2_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fe36ad3fe2d_16 : Rule := ⟨"1fe36ad3fe2d_16", .criminal, "构成犯罪的"⟩
theorem rule_1fe36ad3fe2d_16 (x : Evidence) :
    review check_1fe36ad3fe2d_16 x = .criminal ↔ supported check_1fe36ad3fe2d_16 x :=
  supported_iff check_1fe36ad3fe2d_16 x
example : tests check_1fe36ad3fe2d_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_369481497de3_35 : Rule := ⟨"369481497de3_35", .regulations, "法律、法规另有规定的"⟩
theorem rule_369481497de3_35 (x : Evidence) :
    review check_369481497de3_35 x = .follow ↔ supported check_369481497de3_35 x :=
  supported_iff check_369481497de3_35 x
example : tests check_369481497de3_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_369481497de3_63 : Rule := ⟨"369481497de3_63", .criminal, "构成犯罪的"⟩
theorem rule_369481497de3_63 (x : Evidence) :
    review check_369481497de3_63 x = .criminal ↔ supported check_369481497de3_63 x :=
  supported_iff check_369481497de3_63 x
example : tests check_369481497de3_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d4de3aad202_8 : Rule := ⟨"4d4de3aad202_8", .criminal, "构成犯罪的"⟩
theorem rule_4d4de3aad202_8 (x : Evidence) :
    review check_4d4de3aad202_8 x = .criminal ↔ supported check_4d4de3aad202_8 x :=
  supported_iff check_4d4de3aad202_8 x
example : tests check_4d4de3aad202_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d4de3aad202_39 : Rule := ⟨"4d4de3aad202_39", .criminal, "构成犯罪的"⟩
theorem rule_4d4de3aad202_39 (x : Evidence) :
    review check_4d4de3aad202_39 x = .criminal ↔ supported check_4d4de3aad202_39 x :=
  supported_iff check_4d4de3aad202_39 x
example : tests check_4d4de3aad202_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d4de3aad202_51 : Rule := ⟨"4d4de3aad202_51", .criminal, "构成犯罪的"⟩
theorem rule_4d4de3aad202_51 (x : Evidence) :
    review check_4d4de3aad202_51 x = .criminal ↔ supported check_4d4de3aad202_51 x :=
  supported_iff check_4d4de3aad202_51 x
example : tests check_4d4de3aad202_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3eb914793bf4_31 : Rule := ⟨"3eb914793bf4_31", .criminal, "构成犯罪的"⟩
theorem rule_3eb914793bf4_31 (x : Evidence) :
    review check_3eb914793bf4_31 x = .criminal ↔ supported check_3eb914793bf4_31 x :=
  supported_iff check_3eb914793bf4_31 x
example : tests check_3eb914793bf4_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebb6bed89426_40 : Rule := ⟨"ebb6bed89426_40", .criminal, "构成犯罪的"⟩
theorem rule_ebb6bed89426_40 (x : Evidence) :
    review check_ebb6bed89426_40 x = .criminal ↔ supported check_ebb6bed89426_40 x :=
  supported_iff check_ebb6bed89426_40 x
example : tests check_ebb6bed89426_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c44b958f285e_61 : Rule := ⟨"c44b958f285e_61", .criminal, "构成犯罪的"⟩
theorem rule_c44b958f285e_61 (x : Evidence) :
    review check_c44b958f285e_61 x = .criminal ↔ supported check_c44b958f285e_61 x :=
  supported_iff check_c44b958f285e_61 x
example : tests check_c44b958f285e_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b7cfa451e48_42 : Rule := ⟨"6b7cfa451e48_42", .criminal, "构成犯罪的"⟩
theorem rule_6b7cfa451e48_42 (x : Evidence) :
    review check_6b7cfa451e48_42 x = .criminal ↔ supported check_6b7cfa451e48_42 x :=
  supported_iff check_6b7cfa451e48_42 x
example : tests check_6b7cfa451e48_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b7cfa451e48_45 : Rule := ⟨"6b7cfa451e48_45", .criminal, "构成犯罪的"⟩
theorem rule_6b7cfa451e48_45 (x : Evidence) :
    review check_6b7cfa451e48_45 x = .criminal ↔ supported check_6b7cfa451e48_45 x :=
  supported_iff check_6b7cfa451e48_45 x
example : tests check_6b7cfa451e48_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第二十八条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a5b581ffc8d_28 : Rule := ⟨"3a5b581ffc8d_28", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_3a5b581ffc8d_28 (x : Evidence) :
    review check_3a5b581ffc8d_28 x = .criminal ↔ supported check_3a5b581ffc8d_28 x :=
  supported_iff check_3a5b581ffc8d_28 x
example : tests check_3a5b581ffc8d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第九十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff3556877d73_92 : Rule := ⟨"ff3556877d73_92", .criminal, "构成犯罪的"⟩
theorem rule_ff3556877d73_92 (x : Evidence) :
    review check_ff3556877d73_92 x = .criminal ↔ supported check_ff3556877d73_92 x :=
  supported_iff check_ff3556877d73_92 x
example : tests check_ff3556877d73_92 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第九十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff3556877d73_93 : Rule := ⟨"ff3556877d73_93", .criminal, "构成犯罪的"⟩
theorem rule_ff3556877d73_93 (x : Evidence) :
    review check_ff3556877d73_93 x = .criminal ↔ supported check_ff3556877d73_93 x :=
  supported_iff check_ff3556877d73_93 x
example : tests check_ff3556877d73_93 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7daeeaac5c0a_12 : Rule := ⟨"7daeeaac5c0a_12", .criminal, "构成犯罪的"⟩
theorem rule_7daeeaac5c0a_12 (x : Evidence) :
    review check_7daeeaac5c0a_12 x = .criminal ↔ supported check_7daeeaac5c0a_12 x :=
  supported_iff check_7daeeaac5c0a_12 x
example : tests check_7daeeaac5c0a_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68e198947cb1_69 : Rule := ⟨"68e198947cb1_69", .criminal, "构成犯罪的"⟩
theorem rule_68e198947cb1_69 (x : Evidence) :
    review check_68e198947cb1_69 x = .criminal ↔ supported check_68e198947cb1_69 x :=
  supported_iff check_68e198947cb1_69 x
example : tests check_68e198947cb1_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b41dc34f9c9_19 : Rule := ⟨"3b41dc34f9c9_19", .criminal, "构成犯罪的"⟩
theorem rule_3b41dc34f9c9_19 (x : Evidence) :
    review check_3b41dc34f9c9_19 x = .criminal ↔ supported check_3b41dc34f9c9_19 x :=
  supported_iff check_3b41dc34f9c9_19 x
example : tests check_3b41dc34f9c9_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4f4e0273283_31 : Rule := ⟨"a4f4e0273283_31", .criminal, "构成犯罪的"⟩
theorem rule_a4f4e0273283_31 (x : Evidence) :
    review check_a4f4e0273283_31 x = .criminal ↔ supported check_a4f4e0273283_31 x :=
  supported_iff check_a4f4e0273283_31 x
example : tests check_a4f4e0273283_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34af9452b85c_31 : Rule := ⟨"34af9452b85c_31", .criminal, "构成犯罪的"⟩
theorem rule_34af9452b85c_31 (x : Evidence) :
    review check_34af9452b85c_31 x = .criminal ↔ supported check_34af9452b85c_31 x :=
  supported_iff check_34af9452b85c_31 x
example : tests check_34af9452b85c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34af9452b85c_32 : Rule := ⟨"34af9452b85c_32", .criminal, "构成犯罪的"⟩
theorem rule_34af9452b85c_32 (x : Evidence) :
    review check_34af9452b85c_32 x = .criminal ↔ supported check_34af9452b85c_32 x :=
  supported_iff check_34af9452b85c_32 x
example : tests check_34af9452b85c_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3476dca8e565_12 : Rule := ⟨"3476dca8e565_12", .judicial, "构成犯罪的"⟩
theorem rule_3476dca8e565_12 (x : Evidence) :
    review check_3476dca8e565_12 x = .judicial ↔ supported check_3476dca8e565_12 x :=
  supported_iff check_3476dca8e565_12 x
example : tests check_3476dca8e565_12 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3476dca8e565_16 : Rule := ⟨"3476dca8e565_16", .judicial, "构成犯罪的"⟩
theorem rule_3476dca8e565_16 (x : Evidence) :
    review check_3476dca8e565_16 x = .judicial ↔ supported check_3476dca8e565_16 x :=
  supported_iff check_3476dca8e565_16 x
example : tests check_3476dca8e565_16 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_670724c0a563_43 : Rule := ⟨"670724c0a563_43", .criminal, "构成犯罪的"⟩
theorem rule_670724c0a563_43 (x : Evidence) :
    review check_670724c0a563_43 x = .criminal ↔ supported check_670724c0a563_43 x :=
  supported_iff check_670724c0a563_43 x
example : tests check_670724c0a563_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_daa0d0b27457_30 : Rule := ⟨"daa0d0b27457_30", .criminal, "构成犯罪的"⟩
theorem rule_daa0d0b27457_30 (x : Evidence) :
    review check_daa0d0b27457_30 x = .criminal ↔ supported check_daa0d0b27457_30 x :=
  supported_iff check_daa0d0b27457_30 x
example : tests check_daa0d0b27457_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
