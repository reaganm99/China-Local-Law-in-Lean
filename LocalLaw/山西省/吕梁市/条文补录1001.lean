import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9fe9c63433b4_22 : Rule := ⟨"9fe9c63433b4_22", .criminal, "构成犯罪的"⟩
theorem rule_9fe9c63433b4_22 (x : Evidence) :
    review check_9fe9c63433b4_22 x = .criminal ↔ supported check_9fe9c63433b4_22 x :=
  supported_iff check_9fe9c63433b4_22 x
example : tests check_9fe9c63433b4_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_704841aea4cf_58 : Rule := ⟨"704841aea4cf_58", .criminal, "构成犯罪的"⟩
theorem rule_704841aea4cf_58 (x : Evidence) :
    review check_704841aea4cf_58 x = .criminal ↔ supported check_704841aea4cf_58 x :=
  supported_iff check_704841aea4cf_58 x
example : tests check_704841aea4cf_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0ab153d938a_41 : Rule := ⟨"c0ab153d938a_41", .criminal, "构成犯罪的"⟩
theorem rule_c0ab153d938a_41 (x : Evidence) :
    review check_c0ab153d938a_41 x = .criminal ↔ supported check_c0ab153d938a_41 x :=
  supported_iff check_c0ab153d938a_41 x
example : tests check_c0ab153d938a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1187f136563_37 : Rule := ⟨"b1187f136563_37", .criminal, "构成犯罪的"⟩
theorem rule_b1187f136563_37 (x : Evidence) :
    review check_b1187f136563_37 x = .criminal ↔ supported check_b1187f136563_37 x :=
  supported_iff check_b1187f136563_37 x
example : tests check_b1187f136563_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1187f136563_38 : Rule := ⟨"b1187f136563_38", .criminal, "构成犯罪的"⟩
theorem rule_b1187f136563_38 (x : Evidence) :
    review check_b1187f136563_38 x = .criminal ↔ supported check_b1187f136563_38 x :=
  supported_iff check_b1187f136563_38 x
example : tests check_b1187f136563_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05e8330a2d58_18 : Rule := ⟨"05e8330a2d58_18", .criminal, "构成犯罪的"⟩
theorem rule_05e8330a2d58_18 (x : Evidence) :
    review check_05e8330a2d58_18 x = .criminal ↔ supported check_05e8330a2d58_18 x :=
  supported_iff check_05e8330a2d58_18 x
example : tests check_05e8330a2d58_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0b99f4349c8_25 : Rule := ⟨"b0b99f4349c8_25", .criminal, "构成犯罪的"⟩
theorem rule_b0b99f4349c8_25 (x : Evidence) :
    review check_b0b99f4349c8_25 x = .criminal ↔ supported check_b0b99f4349c8_25 x :=
  supported_iff check_b0b99f4349c8_25 x
example : tests check_b0b99f4349c8_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4bb120028fc_22 : Rule := ⟨"f4bb120028fc_22", .criminal, "构成犯罪的"⟩
theorem rule_f4bb120028fc_22 (x : Evidence) :
    review check_f4bb120028fc_22 x = .criminal ↔ supported check_f4bb120028fc_22 x :=
  supported_iff check_f4bb120028fc_22 x
example : tests check_f4bb120028fc_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_100b8614b602_29 : Rule := ⟨"100b8614b602_29", .criminal, "构成犯罪的"⟩
theorem rule_100b8614b602_29 (x : Evidence) :
    review check_100b8614b602_29 x = .criminal ↔ supported check_100b8614b602_29 x :=
  supported_iff check_100b8614b602_29 x
example : tests check_100b8614b602_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc072e6bf9dd_51 : Rule := ⟨"bc072e6bf9dd_51", .criminal, "构成犯罪的"⟩
theorem rule_bc072e6bf9dd_51 (x : Evidence) :
    review check_bc072e6bf9dd_51 x = .criminal ↔ supported check_bc072e6bf9dd_51 x :=
  supported_iff check_bc072e6bf9dd_51 x
example : tests check_bc072e6bf9dd_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc072e6bf9dd_53 : Rule := ⟨"bc072e6bf9dd_53", .criminal, "构成犯罪的"⟩
theorem rule_bc072e6bf9dd_53 (x : Evidence) :
    review check_bc072e6bf9dd_53 x = .criminal ↔ supported check_bc072e6bf9dd_53 x :=
  supported_iff check_bc072e6bf9dd_53 x
example : tests check_bc072e6bf9dd_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b4100ec8d2b_31 : Rule := ⟨"5b4100ec8d2b_31", .criminal, "构成犯罪的"⟩
theorem rule_5b4100ec8d2b_31 (x : Evidence) :
    review check_5b4100ec8d2b_31 x = .criminal ↔ supported check_5b4100ec8d2b_31 x :=
  supported_iff check_5b4100ec8d2b_31 x
example : tests check_5b4100ec8d2b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5dbc1ac5490f_17 : Rule := ⟨"5dbc1ac5490f_17", .criminal, "构成犯罪的"⟩
theorem rule_5dbc1ac5490f_17 (x : Evidence) :
    review check_5dbc1ac5490f_17 x = .criminal ↔ supported check_5dbc1ac5490f_17 x :=
  supported_iff check_5dbc1ac5490f_17 x
example : tests check_5dbc1ac5490f_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df5ebb7a5476_34 : Rule := ⟨"df5ebb7a5476_34", .criminal, "构成犯罪的"⟩
theorem rule_df5ebb7a5476_34 (x : Evidence) :
    review check_df5ebb7a5476_34 x = .criminal ↔ supported check_df5ebb7a5476_34 x :=
  supported_iff check_df5ebb7a5476_34 x
example : tests check_df5ebb7a5476_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1f860fe7ac5_31 : Rule := ⟨"d1f860fe7ac5_31", .criminal, "构成犯罪的"⟩
theorem rule_d1f860fe7ac5_31 (x : Evidence) :
    review check_d1f860fe7ac5_31 x = .criminal ↔ supported check_d1f860fe7ac5_31 x :=
  supported_iff check_d1f860fe7ac5_31 x
example : tests check_d1f860fe7ac5_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c433522ff25f_42 : Rule := ⟨"c433522ff25f_42", .criminal, "构成犯罪的"⟩
theorem rule_c433522ff25f_42 (x : Evidence) :
    review check_c433522ff25f_42 x = .criminal ↔ supported check_c433522ff25f_42 x :=
  supported_iff check_c433522ff25f_42 x
example : tests check_c433522ff25f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18b4a453138b_39 : Rule := ⟨"18b4a453138b_39", .criminal, "构成犯罪的"⟩
theorem rule_18b4a453138b_39 (x : Evidence) :
    review check_18b4a453138b_39 x = .criminal ↔ supported check_18b4a453138b_39 x :=
  supported_iff check_18b4a453138b_39 x
example : tests check_18b4a453138b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b33ce7ed29b7_25 : Rule := ⟨"b33ce7ed29b7_25", .criminal, "构成犯罪的"⟩
theorem rule_b33ce7ed29b7_25 (x : Evidence) :
    review check_b33ce7ed29b7_25 x = .criminal ↔ supported check_b33ce7ed29b7_25 x :=
  supported_iff check_b33ce7ed29b7_25 x
example : tests check_b33ce7ed29b7_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d38ffc76a67_21 : Rule := ⟨"8d38ffc76a67_21", .criminal, "构成犯罪的"⟩
theorem rule_8d38ffc76a67_21 (x : Evidence) :
    review check_8d38ffc76a67_21 x = .criminal ↔ supported check_8d38ffc76a67_21 x :=
  supported_iff check_8d38ffc76a67_21 x
example : tests check_8d38ffc76a67_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d38ffc76a67_22 : Rule := ⟨"8d38ffc76a67_22", .criminal, "构成犯罪的"⟩
theorem rule_8d38ffc76a67_22 (x : Evidence) :
    review check_8d38ffc76a67_22 x = .criminal ↔ supported check_8d38ffc76a67_22 x :=
  supported_iff check_8d38ffc76a67_22 x
example : tests check_8d38ffc76a67_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3c4bd92e616_55 : Rule := ⟨"a3c4bd92e616_55", .criminal, "构成犯罪的"⟩
theorem rule_a3c4bd92e616_55 (x : Evidence) :
    review check_a3c4bd92e616_55 x = .criminal ↔ supported check_a3c4bd92e616_55 x :=
  supported_iff check_a3c4bd92e616_55 x
example : tests check_a3c4bd92e616_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
