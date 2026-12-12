import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_113d7b3ae463_2 : Rule := ⟨"113d7b3ae463_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_113d7b3ae463_2 (x : Evidence) :
    review check_113d7b3ae463_2 x = .follow ↔ supported check_113d7b3ae463_2 x :=
  supported_iff check_113d7b3ae463_2 x
example : tests check_113d7b3ae463_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第四十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c8471662bcb3_40 : Rule := ⟨"c8471662bcb3_40", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_c8471662bcb3_40 (x : Evidence) :
    review check_c8471662bcb3_40 x = .follow ↔ supported check_c8471662bcb3_40 x :=
  supported_iff check_c8471662bcb3_40 x
example : tests check_c8471662bcb3_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第六十条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_7e6495edd671_60 : Rule := ⟨"7e6495edd671_60", .statutes, "法律另有规定的"⟩
theorem rule_7e6495edd671_60 (x : Evidence) :
    review check_7e6495edd671_60 x = .follow ↔ supported check_7e6495edd671_60 x :=
  supported_iff check_7e6495edd671_60 x
example : tests check_7e6495edd671_60 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2ed5c52b1e0_81 : Rule := ⟨"e2ed5c52b1e0_81", .criminal, "构成犯罪的"⟩
theorem rule_e2ed5c52b1e0_81 (x : Evidence) :
    review check_e2ed5c52b1e0_81 x = .criminal ↔ supported check_e2ed5c52b1e0_81 x :=
  supported_iff check_e2ed5c52b1e0_81 x
example : tests check_e2ed5c52b1e0_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2406d99cb28_48 : Rule := ⟨"e2406d99cb28_48", .criminal, "构成犯罪的"⟩
theorem rule_e2406d99cb28_48 (x : Evidence) :
    review check_e2406d99cb28_48 x = .criminal ↔ supported check_e2406d99cb28_48 x :=
  supported_iff check_e2406d99cb28_48 x
example : tests check_e2406d99cb28_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_864f6caba34a_45 : Rule := ⟨"864f6caba34a_45", .criminal, "构成犯罪的"⟩
theorem rule_864f6caba34a_45 (x : Evidence) :
    review check_864f6caba34a_45 x = .criminal ↔ supported check_864f6caba34a_45 x :=
  supported_iff check_864f6caba34a_45 x
example : tests check_864f6caba34a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_864f6caba34a_46 : Rule := ⟨"864f6caba34a_46", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_864f6caba34a_46 (x : Evidence) :
    review check_864f6caba34a_46 x = .follow ↔ supported check_864f6caba34a_46 x :=
  supported_iff check_864f6caba34a_46 x
example : tests check_864f6caba34a_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第三十二条（节选）　法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_4291c2ce2b84_32 : Rule := ⟨"4291c2ce2b84_32", .administrative, "法律、行政法规有处罚规定的"⟩
theorem rule_4291c2ce2b84_32 (x : Evidence) :
    review check_4291c2ce2b84_32 x = .follow ↔ supported check_4291c2ce2b84_32 x :=
  supported_iff check_4291c2ce2b84_32 x
example : tests check_4291c2ce2b84_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第四十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_847340ced319_41 : Rule := ⟨"847340ced319_41", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_847340ced319_41 (x : Evidence) :
    review check_847340ced319_41 x = .follow ↔ supported check_847340ced319_41 x :=
  supported_iff check_847340ced319_41 x
example : tests check_847340ced319_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_9f51e910a6a9_41 : Rule := ⟨"9f51e910a6a9_41", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_9f51e910a6a9_41 (x : Evidence) :
    review check_9f51e910a6a9_41 x = .follow ↔ supported check_9f51e910a6a9_41 x :=
  supported_iff check_9f51e910a6a9_41 x
example : tests check_9f51e910a6a9_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbffbd5cd8bd_39 : Rule := ⟨"fbffbd5cd8bd_39", .criminal, "构成犯罪的"⟩
theorem rule_fbffbd5cd8bd_39 (x : Evidence) :
    review check_fbffbd5cd8bd_39 x = .criminal ↔ supported check_fbffbd5cd8bd_39 x :=
  supported_iff check_fbffbd5cd8bd_39 x
example : tests check_fbffbd5cd8bd_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_dfdb2f762c2a_46 : Rule := ⟨"dfdb2f762c2a_46", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_dfdb2f762c2a_46 (x : Evidence) :
    review check_dfdb2f762c2a_46 x = .follow ↔ supported check_dfdb2f762c2a_46 x :=
  supported_iff check_dfdb2f762c2a_46 x
example : tests check_dfdb2f762c2a_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_6d6745983cbc_27 : Rule := ⟨"6d6745983cbc_27", .criminal, "构成犯罪的"⟩
theorem rule_6d6745983cbc_27 (x : Evidence) :
    review check_6d6745983cbc_27 x = .criminal ↔ supported check_6d6745983cbc_27 x :=
  supported_iff check_6d6745983cbc_27 x
example : tests check_6d6745983cbc_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第四十四条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_342de8a767b8_44 : Rule := ⟨"342de8a767b8_44", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_342de8a767b8_44 (x : Evidence) :
    review check_342de8a767b8_44 x = .follow ↔ supported check_342de8a767b8_44 x :=
  supported_iff check_342de8a767b8_44 x
example : tests check_342de8a767b8_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第五十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_87247e0a3ac6_51 : Rule := ⟨"87247e0a3ac6_51", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_87247e0a3ac6_51 (x : Evidence) :
    review check_87247e0a3ac6_51 x = .follow ↔ supported check_87247e0a3ac6_51 x :=
  supported_iff check_87247e0a3ac6_51 x
example : tests check_87247e0a3ac6_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84da2867285b_39 : Rule := ⟨"84da2867285b_39", .criminal, "构成犯罪的"⟩
theorem rule_84da2867285b_39 (x : Evidence) :
    review check_84da2867285b_39 x = .criminal ↔ supported check_84da2867285b_39 x :=
  supported_iff check_84da2867285b_39 x
example : tests check_84da2867285b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第四十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_84da2867285b_41 : Rule := ⟨"84da2867285b_41", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_84da2867285b_41 (x : Evidence) :
    review check_84da2867285b_41 x = .follow ↔ supported check_84da2867285b_41 x :=
  supported_iff check_84da2867285b_41 x
example : tests check_84da2867285b_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a7768162515_36 : Rule := ⟨"6a7768162515_36", .criminal, "构成犯罪的"⟩
theorem rule_6a7768162515_36 (x : Evidence) :
    review check_6a7768162515_36 x = .criminal ↔ supported check_6a7768162515_36 x :=
  supported_iff check_6a7768162515_36 x
example : tests check_6a7768162515_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第四十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_edfff2d48ad5_41 : Rule := ⟨"edfff2d48ad5_41", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_edfff2d48ad5_41 (x : Evidence) :
    review check_edfff2d48ad5_41 x = .follow ↔ supported check_edfff2d48ad5_41 x :=
  supported_iff check_edfff2d48ad5_41 x
example : tests check_edfff2d48ad5_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1f945b5241f_38 : Rule := ⟨"b1f945b5241f_38", .criminal, "构成犯罪的"⟩
theorem rule_b1f945b5241f_38 (x : Evidence) :
    review check_b1f945b5241f_38 x = .criminal ↔ supported check_b1f945b5241f_38 x :=
  supported_iff check_b1f945b5241f_38 x
example : tests check_b1f945b5241f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1f945b5241f_40 : Rule := ⟨"b1f945b5241f_40", .criminal, "构成犯罪的"⟩
theorem rule_b1f945b5241f_40 (x : Evidence) :
    review check_b1f945b5241f_40 x = .criminal ↔ supported check_b1f945b5241f_40 x :=
  supported_iff check_b1f945b5241f_40 x
example : tests check_b1f945b5241f_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be3312706a53_32 : Rule := ⟨"be3312706a53_32", .criminal, "构成犯罪的"⟩
theorem rule_be3312706a53_32 (x : Evidence) :
    review check_be3312706a53_32 x = .criminal ↔ supported check_be3312706a53_32 x :=
  supported_iff check_be3312706a53_32 x
example : tests check_be3312706a53_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第三十三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_be3312706a53_33 : Rule := ⟨"be3312706a53_33", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_be3312706a53_33 (x : Evidence) :
    review check_be3312706a53_33 x = .follow ↔ supported check_be3312706a53_33 x :=
  supported_iff check_be3312706a53_33 x
example : tests check_be3312706a53_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c35184502caf_55 : Rule := ⟨"c35184502caf_55", .criminal, "构成犯罪的"⟩
theorem rule_c35184502caf_55 (x : Evidence) :
    review check_c35184502caf_55 x = .criminal ↔ supported check_c35184502caf_55 x :=
  supported_iff check_c35184502caf_55 x
example : tests check_c35184502caf_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第四十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_0de4efdd2590_45 : Rule := ⟨"0de4efdd2590_45", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_0de4efdd2590_45 (x : Evidence) :
    review check_0de4efdd2590_45 x = .follow ↔ supported check_0de4efdd2590_45 x :=
  supported_iff check_0de4efdd2590_45 x
example : tests check_0de4efdd2590_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第三十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_cd1a5c8936f2_31 : Rule := ⟨"cd1a5c8936f2_31", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_cd1a5c8936f2_31 (x : Evidence) :
    review check_cd1a5c8936f2_31 x = .follow ↔ supported check_cd1a5c8936f2_31 x :=
  supported_iff check_cd1a5c8936f2_31 x
example : tests check_cd1a5c8936f2_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_38e54e2cbd06_43 : Rule := ⟨"38e54e2cbd06_43", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_38e54e2cbd06_43 (x : Evidence) :
    review check_38e54e2cbd06_43 x = .follow ↔ supported check_38e54e2cbd06_43 x :=
  supported_iff check_38e54e2cbd06_43 x
example : tests check_38e54e2cbd06_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第三十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_7e0b5c96dda3_31 : Rule := ⟨"7e0b5c96dda3_31", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_7e0b5c96dda3_31 (x : Evidence) :
    review check_7e0b5c96dda3_31 x = .follow ↔ supported check_7e0b5c96dda3_31 x :=
  supported_iff check_7e0b5c96dda3_31 x
example : tests check_7e0b5c96dda3_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第四十九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_abb45b412ec9_49 : Rule := ⟨"abb45b412ec9_49", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_abb45b412ec9_49 (x : Evidence) :
    review check_abb45b412ec9_49 x = .follow ↔ supported check_abb45b412ec9_49 x :=
  supported_iff check_abb45b412ec9_49 x
example : tests check_abb45b412ec9_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第四十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_d2e42380659c_46 : Rule := ⟨"d2e42380659c_46", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_d2e42380659c_46 (x : Evidence) :
    review check_d2e42380659c_46 x = .follow ↔ supported check_d2e42380659c_46 x :=
  supported_iff check_d2e42380659c_46 x
example : tests check_d2e42380659c_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_fce799a30c2e_2 : Rule := ⟨"fce799a30c2e_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_fce799a30c2e_2 (x : Evidence) :
    review check_fce799a30c2e_2 x = .follow ↔ supported check_fce799a30c2e_2 x :=
  supported_iff check_fce799a30c2e_2 x
example : tests check_fce799a30c2e_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d15cef4cd80c_37 : Rule := ⟨"d15cef4cd80c_37", .criminal, "构成犯罪的"⟩
theorem rule_d15cef4cd80c_37 (x : Evidence) :
    review check_d15cef4cd80c_37 x = .criminal ↔ supported check_d15cef4cd80c_37 x :=
  supported_iff check_d15cef4cd80c_37 x
example : tests check_d15cef4cd80c_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第四十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c2c080fa5a85_40 : Rule := ⟨"c2c080fa5a85_40", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_c2c080fa5a85_40 (x : Evidence) :
    review check_c2c080fa5a85_40 x = .follow ↔ supported check_c2c080fa5a85_40 x :=
  supported_iff check_c2c080fa5a85_40 x
example : tests check_c2c080fa5a85_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e306630cda0_54 : Rule := ⟨"8e306630cda0_54", .criminal, "构成犯罪的"⟩
theorem rule_8e306630cda0_54 (x : Evidence) :
    review check_8e306630cda0_54 x = .criminal ↔ supported check_8e306630cda0_54 x :=
  supported_iff check_8e306630cda0_54 x
example : tests check_8e306630cda0_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e306630cda0_58 : Rule := ⟨"8e306630cda0_58", .criminal, "构成犯罪的"⟩
theorem rule_8e306630cda0_58 (x : Evidence) :
    review check_8e306630cda0_58 x = .criminal ↔ supported check_8e306630cda0_58 x :=
  supported_iff check_8e306630cda0_58 x
example : tests check_8e306630cda0_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e306630cda0_67 : Rule := ⟨"8e306630cda0_67", .criminal, "构成犯罪的"⟩
theorem rule_8e306630cda0_67 (x : Evidence) :
    review check_8e306630cda0_67 x = .criminal ↔ supported check_8e306630cda0_67 x :=
  supported_iff check_8e306630cda0_67 x
example : tests check_8e306630cda0_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_ca5fde6b4452_46 : Rule := ⟨"ca5fde6b4452_46", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_ca5fde6b4452_46 (x : Evidence) :
    review check_ca5fde6b4452_46 x = .follow ↔ supported check_ca5fde6b4452_46 x :=
  supported_iff check_ca5fde6b4452_46 x
example : tests check_ca5fde6b4452_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十七条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_2faecfb8e650_57 : Rule := ⟨"2faecfb8e650_57", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_2faecfb8e650_57 (x : Evidence) :
    review check_2faecfb8e650_57 x = .follow ↔ supported check_2faecfb8e650_57 x :=
  supported_iff check_2faecfb8e650_57 x
example : tests check_2faecfb8e650_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第五十七条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_22f965fc617c_57 : Rule := ⟨"22f965fc617c_57", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_22f965fc617c_57 (x : Evidence) :
    review check_22f965fc617c_57 x = .follow ↔ supported check_22f965fc617c_57 x :=
  supported_iff check_22f965fc617c_57 x
example : tests check_22f965fc617c_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三十四条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_4d08e0b01843_34 : Rule := ⟨"4d08e0b01843_34", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_4d08e0b01843_34 (x : Evidence) :
    review check_4d08e0b01843_34 x = .follow ↔ supported check_4d08e0b01843_34 x :=
  supported_iff check_4d08e0b01843_34 x
example : tests check_4d08e0b01843_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8db6c6f9919e_36 : Rule := ⟨"8db6c6f9919e_36", .judicial, "构成犯罪的"⟩
theorem rule_8db6c6f9919e_36 (x : Evidence) :
    review check_8db6c6f9919e_36 x = .judicial ↔ supported check_8db6c6f9919e_36 x :=
  supported_iff check_8db6c6f9919e_36 x
example : tests check_8db6c6f9919e_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8db6c6f9919e_37 : Rule := ⟨"8db6c6f9919e_37", .judicial, "构成犯罪的"⟩
theorem rule_8db6c6f9919e_37 (x : Evidence) :
    review check_8db6c6f9919e_37 x = .judicial ↔ supported check_8db6c6f9919e_37 x :=
  supported_iff check_8db6c6f9919e_37 x
example : tests check_8db6c6f9919e_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08b29f66ad82_14 : Rule := ⟨"08b29f66ad82_14", .criminal, "构成犯罪的"⟩
theorem rule_08b29f66ad82_14 (x : Evidence) :
    review check_08b29f66ad82_14 x = .criminal ↔ supported check_08b29f66ad82_14 x :=
  supported_iff check_08b29f66ad82_14 x
example : tests check_08b29f66ad82_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_08b29f66ad82_16 : Rule := ⟨"08b29f66ad82_16", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_08b29f66ad82_16 (x : Evidence) :
    review check_08b29f66ad82_16 x = .follow ↔ supported check_08b29f66ad82_16 x :=
  supported_iff check_08b29f66ad82_16 x
example : tests check_08b29f66ad82_16 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三十四条（节选）　违反本条例规定，构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_7ef417de5629_34 : Rule := ⟨"7ef417de5629_34", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_7ef417de5629_34 (x : Evidence) :
    review check_7ef417de5629_34 x = .criminal ↔ supported check_7ef417de5629_34 x :=
  supported_iff check_7ef417de5629_34 x
example : tests check_7ef417de5629_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第五十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_3ad135230c5a_50 : Rule := ⟨"3ad135230c5a_50", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_3ad135230c5a_50 (x : Evidence) :
    review check_3ad135230c5a_50 x = .follow ↔ supported check_3ad135230c5a_50 x :=
  supported_iff check_3ad135230c5a_50 x
example : tests check_3ad135230c5a_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7035628d2f11_49 : Rule := ⟨"7035628d2f11_49", .criminal, "构成犯罪的"⟩
theorem rule_7035628d2f11_49 (x : Evidence) :
    review check_7035628d2f11_49 x = .criminal ↔ supported check_7035628d2f11_49 x :=
  supported_iff check_7035628d2f11_49 x
example : tests check_7035628d2f11_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第四十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_e1b3c5ba3ab0_46 : Rule := ⟨"e1b3c5ba3ab0_46", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_e1b3c5ba3ab0_46 (x : Evidence) :
    review check_e1b3c5ba3ab0_46 x = .follow ↔ supported check_e1b3c5ba3ab0_46 x :=
  supported_iff check_e1b3c5ba3ab0_46 x
example : tests check_e1b3c5ba3ab0_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第六十四条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_0ec45ceee83f_64 : Rule := ⟨"0ec45ceee83f_64", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_0ec45ceee83f_64 (x : Evidence) :
    review check_0ec45ceee83f_64 x = .follow ↔ supported check_0ec45ceee83f_64 x :=
  supported_iff check_0ec45ceee83f_64 x
example : tests check_0ec45ceee83f_64 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5fb3084b58f7_47 : Rule := ⟨"5fb3084b58f7_47", .criminal, "构成犯罪的"⟩
theorem rule_5fb3084b58f7_47 (x : Evidence) :
    review check_5fb3084b58f7_47 x = .criminal ↔ supported check_5fb3084b58f7_47 x :=
  supported_iff check_5fb3084b58f7_47 x
example : tests check_5fb3084b58f7_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5fb3084b58f7_48 : Rule := ⟨"5fb3084b58f7_48", .criminal, "构成犯罪的"⟩
theorem rule_5fb3084b58f7_48 (x : Evidence) :
    review check_5fb3084b58f7_48 x = .criminal ↔ supported check_5fb3084b58f7_48 x :=
  supported_iff check_5fb3084b58f7_48 x
example : tests check_5fb3084b58f7_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5fb3084b58f7_50 : Rule := ⟨"5fb3084b58f7_50", .criminal, "构成犯罪的"⟩
theorem rule_5fb3084b58f7_50 (x : Evidence) :
    review check_5fb3084b58f7_50 x = .criminal ↔ supported check_5fb3084b58f7_50 x :=
  supported_iff check_5fb3084b58f7_50 x
example : tests check_5fb3084b58f7_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_b37d833d52df_45 : Rule := ⟨"b37d833d52df_45", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_b37d833d52df_45 (x : Evidence) :
    review check_b37d833d52df_45 x = .follow ↔ supported check_b37d833d52df_45 x :=
  supported_iff check_b37d833d52df_45 x
example : tests check_b37d833d52df_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_05babb19b552_29 : Rule := ⟨"05babb19b552_29", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_05babb19b552_29 (x : Evidence) :
    review check_05babb19b552_29 x = .follow ↔ supported check_05babb19b552_29 x :=
  supported_iff check_05babb19b552_29 x
example : tests check_05babb19b552_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第七十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_bfb2189f743e_71 : Rule := ⟨"bfb2189f743e_71", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_bfb2189f743e_71 (x : Evidence) :
    review check_bfb2189f743e_71 x = .follow ↔ supported check_bfb2189f743e_71 x :=
  supported_iff check_bfb2189f743e_71 x
example : tests check_bfb2189f743e_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c0b07f7e66c_68 : Rule := ⟨"5c0b07f7e66c_68", .criminal, "构成犯罪的"⟩
theorem rule_5c0b07f7e66c_68 (x : Evidence) :
    review check_5c0b07f7e66c_68 x = .criminal ↔ supported check_5c0b07f7e66c_68 x :=
  supported_iff check_5c0b07f7e66c_68 x
example : tests check_5c0b07f7e66c_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第四十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_745591c921d2_43 : Rule := ⟨"745591c921d2_43", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_745591c921d2_43 (x : Evidence) :
    review check_745591c921d2_43 x = .criminal ↔ supported check_745591c921d2_43 x :=
  supported_iff check_745591c921d2_43 x
example : tests check_745591c921d2_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第八十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_12453068b92d_85 : Rule := ⟨"12453068b92d_85", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_12453068b92d_85 (x : Evidence) :
    review check_12453068b92d_85 x = .follow ↔ supported check_12453068b92d_85 x :=
  supported_iff check_12453068b92d_85 x
example : tests check_12453068b92d_85 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第五十三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_1189bf0ba1b8_53 : Rule := ⟨"1189bf0ba1b8_53", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_1189bf0ba1b8_53 (x : Evidence) :
    review check_1189bf0ba1b8_53 x = .follow ↔ supported check_1189bf0ba1b8_53 x :=
  supported_iff check_1189bf0ba1b8_53 x
example : tests check_1189bf0ba1b8_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_37a3203e9b91_33 : Rule := ⟨"37a3203e9b91_33", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_37a3203e9b91_33 (x : Evidence) :
    review check_37a3203e9b91_33 x = .follow ↔ supported check_37a3203e9b91_33 x :=
  supported_iff check_37a3203e9b91_33 x
example : tests check_37a3203e9b91_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cc466d56f62_52 : Rule := ⟨"8cc466d56f62_52", .criminal, "构成犯罪的"⟩
theorem rule_8cc466d56f62_52 (x : Evidence) :
    review check_8cc466d56f62_52 x = .criminal ↔ supported check_8cc466d56f62_52 x :=
  supported_iff check_8cc466d56f62_52 x
example : tests check_8cc466d56f62_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第四十三条（节选）　法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_41a05fc83c29_43 : Rule := ⟨"41a05fc83c29_43", .regulations, "法律、法规有处罚规定的"⟩
theorem rule_41a05fc83c29_43 (x : Evidence) :
    review check_41a05fc83c29_43 x = .follow ↔ supported check_41a05fc83c29_43 x :=
  supported_iff check_41a05fc83c29_43 x
example : tests check_41a05fc83c29_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
