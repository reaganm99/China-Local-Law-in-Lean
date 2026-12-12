import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_10063d1d9c6d_35 : Rule := ⟨"10063d1d9c6d_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_10063d1d9c6d_35 (x : Evidence) :
    review check_10063d1d9c6d_35 x = .follow ↔ supported check_10063d1d9c6d_35 x :=
  supported_iff check_10063d1d9c6d_35 x
example : tests check_10063d1d9c6d_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_edf1389b5a53_44 : Rule := ⟨"edf1389b5a53_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_edf1389b5a53_44 (x : Evidence) :
    review check_edf1389b5a53_44 x = .follow ↔ supported check_edf1389b5a53_44 x :=
  supported_iff check_edf1389b5a53_44 x
example : tests check_edf1389b5a53_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8f1c9dab5d9a_12 : Rule := ⟨"8f1c9dab5d9a_12", .regulations, "法律、法规另有规定的"⟩
theorem rule_8f1c9dab5d9a_12 (x : Evidence) :
    review check_8f1c9dab5d9a_12 x = .follow ↔ supported check_8f1c9dab5d9a_12 x :=
  supported_iff check_8f1c9dab5d9a_12 x
example : tests check_8f1c9dab5d9a_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_2a9b5e9f7e0f_38 : Rule := ⟨"2a9b5e9f7e0f_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2a9b5e9f7e0f_38 (x : Evidence) :
    review check_2a9b5e9f7e0f_38 x = .follow ↔ supported check_2a9b5e9f7e0f_38 x :=
  supported_iff check_2a9b5e9f7e0f_38 x
example : tests check_2a9b5e9f7e0f_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_3ac151d1dd43_34 : Rule := ⟨"3ac151d1dd43_34", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3ac151d1dd43_34 (x : Evidence) :
    review check_3ac151d1dd43_34 x = .follow ↔ supported check_3ac151d1dd43_34 x :=
  supported_iff check_3ac151d1dd43_34 x
example : tests check_3ac151d1dd43_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_0ce9a52758d8_28 : Rule := ⟨"0ce9a52758d8_28", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_0ce9a52758d8_28 (x : Evidence) :
    review check_0ce9a52758d8_28 x = .follow ↔ supported check_0ce9a52758d8_28 x :=
  supported_iff check_0ce9a52758d8_28 x
example : tests check_0ce9a52758d8_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ccb4ed885ae_35 : Rule := ⟨"5ccb4ed885ae_35", .criminal, "构成犯罪的"⟩
theorem rule_5ccb4ed885ae_35 (x : Evidence) :
    review check_5ccb4ed885ae_35 x = .criminal ↔ supported check_5ccb4ed885ae_35 x :=
  supported_iff check_5ccb4ed885ae_35 x
example : tests check_5ccb4ed885ae_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5ccb4ed885ae_36 : Rule := ⟨"5ccb4ed885ae_36", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5ccb4ed885ae_36 (x : Evidence) :
    review check_5ccb4ed885ae_36 x = .follow ↔ supported check_5ccb4ed885ae_36 x :=
  supported_iff check_5ccb4ed885ae_36 x
example : tests check_5ccb4ed885ae_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b46706248e9c_34 : Rule := ⟨"b46706248e9c_34", .criminal, "构成犯罪的"⟩
theorem rule_b46706248e9c_34 (x : Evidence) :
    review check_b46706248e9c_34 x = .criminal ↔ supported check_b46706248e9c_34 x :=
  supported_iff check_b46706248e9c_34 x
example : tests check_b46706248e9c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d47625cdd606_41 : Rule := ⟨"d47625cdd606_41", .criminal, "构成犯罪的"⟩
theorem rule_d47625cdd606_41 (x : Evidence) :
    review check_d47625cdd606_41 x = .criminal ↔ supported check_d47625cdd606_41 x :=
  supported_iff check_d47625cdd606_41 x
example : tests check_d47625cdd606_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d47625cdd606_42 : Rule := ⟨"d47625cdd606_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d47625cdd606_42 (x : Evidence) :
    review check_d47625cdd606_42 x = .follow ↔ supported check_d47625cdd606_42 x :=
  supported_iff check_d47625cdd606_42 x
example : tests check_d47625cdd606_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_ce0cca7b8e26_17 : Rule := ⟨"ce0cca7b8e26_17", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ce0cca7b8e26_17 (x : Evidence) :
    review check_ce0cca7b8e26_17 x = .follow ↔ supported check_ce0cca7b8e26_17 x :=
  supported_iff check_ce0cca7b8e26_17 x
example : tests check_ce0cca7b8e26_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_3c05686791a6_19 : Rule := ⟨"3c05686791a6_19", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3c05686791a6_19 (x : Evidence) :
    review check_3c05686791a6_19 x = .follow ↔ supported check_3c05686791a6_19 x :=
  supported_iff check_3c05686791a6_19 x
example : tests check_3c05686791a6_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_daae9d32e122_51 : Rule := ⟨"daae9d32e122_51", .criminal, "构成犯罪的"⟩
theorem rule_daae9d32e122_51 (x : Evidence) :
    review check_daae9d32e122_51 x = .criminal ↔ supported check_daae9d32e122_51 x :=
  supported_iff check_daae9d32e122_51 x
example : tests check_daae9d32e122_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_daae9d32e122_53 : Rule := ⟨"daae9d32e122_53", .criminal, "构成犯罪的"⟩
theorem rule_daae9d32e122_53 (x : Evidence) :
    review check_daae9d32e122_53 x = .criminal ↔ supported check_daae9d32e122_53 x :=
  supported_iff check_daae9d32e122_53 x
example : tests check_daae9d32e122_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d14acd4ec34f_31 : Rule := ⟨"d14acd4ec34f_31", .criminal, "构成犯罪的"⟩
theorem rule_d14acd4ec34f_31 (x : Evidence) :
    review check_d14acd4ec34f_31 x = .criminal ↔ supported check_d14acd4ec34f_31 x :=
  supported_iff check_d14acd4ec34f_31 x
example : tests check_d14acd4ec34f_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_846c0842bf23_22 : Rule := ⟨"846c0842bf23_22", .regulations, "法律、法规另有规定的"⟩
theorem rule_846c0842bf23_22 (x : Evidence) :
    review check_846c0842bf23_22 x = .follow ↔ supported check_846c0842bf23_22 x :=
  supported_iff check_846c0842bf23_22 x
example : tests check_846c0842bf23_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_b6fb4ffae0f5_25 : Rule := ⟨"b6fb4ffae0f5_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b6fb4ffae0f5_25 (x : Evidence) :
    review check_b6fb4ffae0f5_25 x = .follow ↔ supported check_b6fb4ffae0f5_25 x :=
  supported_iff check_b6fb4ffae0f5_25 x
example : tests check_b6fb4ffae0f5_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
