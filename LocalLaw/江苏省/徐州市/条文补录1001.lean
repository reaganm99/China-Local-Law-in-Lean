import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afc6089e8fc8_39 : Rule := ⟨"afc6089e8fc8_39", .criminal, "构成犯罪的"⟩
theorem rule_afc6089e8fc8_39 (x : Evidence) :
    review check_afc6089e8fc8_39 x = .criminal ↔ supported check_afc6089e8fc8_39 x :=
  supported_iff check_afc6089e8fc8_39 x
example : tests check_afc6089e8fc8_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92fbde378dae_21 : Rule := ⟨"92fbde378dae_21", .criminal, "构成犯罪的"⟩
theorem rule_92fbde378dae_21 (x : Evidence) :
    review check_92fbde378dae_21 x = .criminal ↔ supported check_92fbde378dae_21 x :=
  supported_iff check_92fbde378dae_21 x
example : tests check_92fbde378dae_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92fbde378dae_22 : Rule := ⟨"92fbde378dae_22", .criminal, "构成犯罪的"⟩
theorem rule_92fbde378dae_22 (x : Evidence) :
    review check_92fbde378dae_22 x = .criminal ↔ supported check_92fbde378dae_22 x :=
  supported_iff check_92fbde378dae_22 x
example : tests check_92fbde378dae_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第三十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_eec5fca10179_38 : Rule := ⟨"eec5fca10179_38", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_eec5fca10179_38 (x : Evidence) :
    review check_eec5fca10179_38 x = .follow ↔ supported check_eec5fca10179_38 x :=
  supported_iff check_eec5fca10179_38 x
example : tests check_eec5fca10179_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第二十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_80198ae73d36_27 : Rule := ⟨"80198ae73d36_27", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_80198ae73d36_27 (x : Evidence) :
    review check_80198ae73d36_27 x = .follow ↔ supported check_80198ae73d36_27 x :=
  supported_iff check_80198ae73d36_27 x
example : tests check_80198ae73d36_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第五十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c6581baf50d3_50 : Rule := ⟨"c6581baf50d3_50", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c6581baf50d3_50 (x : Evidence) :
    review check_c6581baf50d3_50 x = .follow ↔ supported check_c6581baf50d3_50 x :=
  supported_iff check_c6581baf50d3_50 x
example : tests check_c6581baf50d3_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c6581baf50d3_57 : Rule := ⟨"c6581baf50d3_57", .criminal, "构成犯罪的"⟩
theorem rule_c6581baf50d3_57 (x : Evidence) :
    review check_c6581baf50d3_57 x = .criminal ↔ supported check_c6581baf50d3_57 x :=
  supported_iff check_c6581baf50d3_57 x
example : tests check_c6581baf50d3_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第九条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_c2deb917b3d7_9 : Rule := ⟨"c2deb917b3d7_9", .statutes, "法律另有规定的"⟩
theorem rule_c2deb917b3d7_9 (x : Evidence) :
    review check_c2deb917b3d7_9 x = .follow ↔ supported check_c2deb917b3d7_9 x :=
  supported_iff check_c2deb917b3d7_9 x
example : tests check_c2deb917b3d7_9 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第五十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ce53811ab09c_57 : Rule := ⟨"ce53811ab09c_57", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ce53811ab09c_57 (x : Evidence) :
    review check_ce53811ab09c_57 x = .follow ↔ supported check_ce53811ab09c_57 x :=
  supported_iff check_ce53811ab09c_57 x
example : tests check_ce53811ab09c_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce53811ab09c_61 : Rule := ⟨"ce53811ab09c_61", .criminal, "构成犯罪的"⟩
theorem rule_ce53811ab09c_61 (x : Evidence) :
    review check_ce53811ab09c_61 x = .criminal ↔ supported check_ce53811ab09c_61 x :=
  supported_iff check_ce53811ab09c_61 x
example : tests check_ce53811ab09c_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
原文节选
第二十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_72edbd6f5322_20 : Rule := ⟨"72edbd6f5322_20", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_72edbd6f5322_20 (x : Evidence) :
    review check_72edbd6f5322_20 x = .follow ↔ supported check_72edbd6f5322_20 x :=
  supported_iff check_72edbd6f5322_20 x
example : tests check_72edbd6f5322_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9d4a8e95732d_26 : Rule := ⟨"9d4a8e95732d_26", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9d4a8e95732d_26 (x : Evidence) :
    review check_9d4a8e95732d_26 x = .follow ↔ supported check_9d4a8e95732d_26 x :=
  supported_iff check_9d4a8e95732d_26 x
example : tests check_9d4a8e95732d_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d4a8e95732d_30 : Rule := ⟨"9d4a8e95732d_30", .criminal, "构成犯罪的"⟩
theorem rule_9d4a8e95732d_30 (x : Evidence) :
    review check_9d4a8e95732d_30 x = .criminal ↔ supported check_9d4a8e95732d_30 x :=
  supported_iff check_9d4a8e95732d_30 x
example : tests check_9d4a8e95732d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_150bbff7aa16_53 : Rule := ⟨"150bbff7aa16_53", .criminal, "构成犯罪的"⟩
theorem rule_150bbff7aa16_53 (x : Evidence) :
    review check_150bbff7aa16_53 x = .criminal ↔ supported check_150bbff7aa16_53 x :=
  supported_iff check_150bbff7aa16_53 x
example : tests check_150bbff7aa16_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82a0736ffbda_29 : Rule := ⟨"82a0736ffbda_29", .criminal, "构成犯罪的"⟩
theorem rule_82a0736ffbda_29 (x : Evidence) :
    review check_82a0736ffbda_29 x = .criminal ↔ supported check_82a0736ffbda_29 x :=
  supported_iff check_82a0736ffbda_29 x
example : tests check_82a0736ffbda_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_82a0736ffbda_30 : Rule := ⟨"82a0736ffbda_30", .criminal, "构成犯罪的"⟩
theorem rule_82a0736ffbda_30 (x : Evidence) :
    review check_82a0736ffbda_30 x = .criminal ↔ supported check_82a0736ffbda_30 x :=
  supported_iff check_82a0736ffbda_30 x
example : tests check_82a0736ffbda_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_54790fd5b64a_20 : Rule := ⟨"54790fd5b64a_20", .regulations, "法律、法规另有规定的"⟩
theorem rule_54790fd5b64a_20 (x : Evidence) :
    review check_54790fd5b64a_20 x = .follow ↔ supported check_54790fd5b64a_20 x :=
  supported_iff check_54790fd5b64a_20 x
example : tests check_54790fd5b64a_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_54790fd5b64a_48 : Rule := ⟨"54790fd5b64a_48", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_54790fd5b64a_48 (x : Evidence) :
    review check_54790fd5b64a_48 x = .follow ↔ supported check_54790fd5b64a_48 x :=
  supported_iff check_54790fd5b64a_48 x
example : tests check_54790fd5b64a_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_54790fd5b64a_51 : Rule := ⟨"54790fd5b64a_51", .criminal, "构成犯罪的"⟩
theorem rule_54790fd5b64a_51 (x : Evidence) :
    review check_54790fd5b64a_51 x = .criminal ↔ supported check_54790fd5b64a_51 x :=
  supported_iff check_54790fd5b64a_51 x
example : tests check_54790fd5b64a_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第四十条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_17f102269b67_40 : Rule := ⟨"17f102269b67_40", .criminal, "构成犯罪的"⟩
theorem rule_17f102269b67_40 (x : Evidence) :
    review check_17f102269b67_40 x = .criminal ↔ supported check_17f102269b67_40 x :=
  supported_iff check_17f102269b67_40 x
example : tests check_17f102269b67_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第四十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_17f102269b67_42 : Rule := ⟨"17f102269b67_42", .criminal, "构成犯罪的"⟩
theorem rule_17f102269b67_42 (x : Evidence) :
    review check_17f102269b67_42 x = .criminal ↔ supported check_17f102269b67_42 x :=
  supported_iff check_17f102269b67_42 x
example : tests check_17f102269b67_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十三条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_8d4a2f4ec2d1_43 : Rule := ⟨"8d4a2f4ec2d1_43", .criminal, "构成犯罪的"⟩
theorem rule_8d4a2f4ec2d1_43 (x : Evidence) :
    review check_8d4a2f4ec2d1_43 x = .criminal ↔ supported check_8d4a2f4ec2d1_43 x :=
  supported_iff check_8d4a2f4ec2d1_43 x
example : tests check_8d4a2f4ec2d1_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8d4a2f4ec2d1_44 : Rule := ⟨"8d4a2f4ec2d1_44", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8d4a2f4ec2d1_44 (x : Evidence) :
    review check_8d4a2f4ec2d1_44 x = .follow ↔ supported check_8d4a2f4ec2d1_44 x :=
  supported_iff check_8d4a2f4ec2d1_44 x
example : tests check_8d4a2f4ec2d1_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_84b1cc281337_17 : Rule := ⟨"84b1cc281337_17", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_84b1cc281337_17 (x : Evidence) :
    review check_84b1cc281337_17 x = .follow ↔ supported check_84b1cc281337_17 x :=
  supported_iff check_84b1cc281337_17 x
example : tests check_84b1cc281337_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84b1cc281337_20 : Rule := ⟨"84b1cc281337_20", .criminal, "构成犯罪的"⟩
theorem rule_84b1cc281337_20 (x : Evidence) :
    review check_84b1cc281337_20 x = .criminal ↔ supported check_84b1cc281337_20 x :=
  supported_iff check_84b1cc281337_20 x
example : tests check_84b1cc281337_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84b1cc281337_21 : Rule := ⟨"84b1cc281337_21", .criminal, "构成犯罪的"⟩
theorem rule_84b1cc281337_21 (x : Evidence) :
    review check_84b1cc281337_21 x = .criminal ↔ supported check_84b1cc281337_21 x :=
  supported_iff check_84b1cc281337_21 x
example : tests check_84b1cc281337_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5de143724a26_48 : Rule := ⟨"5de143724a26_48", .criminal, "构成犯罪的"⟩
theorem rule_5de143724a26_48 (x : Evidence) :
    review check_5de143724a26_48 x = .criminal ↔ supported check_5de143724a26_48 x :=
  supported_iff check_5de143724a26_48 x
example : tests check_5de143724a26_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_43566d1db24d_27 : Rule := ⟨"43566d1db24d_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_43566d1db24d_27 (x : Evidence) :
    review check_43566d1db24d_27 x = .follow ↔ supported check_43566d1db24d_27 x :=
  supported_iff check_43566d1db24d_27 x
example : tests check_43566d1db24d_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_8f2932b79cb1_50 : Rule := ⟨"8f2932b79cb1_50", .criminal, "构成犯罪的"⟩
theorem rule_8f2932b79cb1_50 (x : Evidence) :
    review check_8f2932b79cb1_50 x = .criminal ↔ supported check_8f2932b79cb1_50 x :=
  supported_iff check_8f2932b79cb1_50 x
example : tests check_8f2932b79cb1_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8f2932b79cb1_51 : Rule := ⟨"8f2932b79cb1_51", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8f2932b79cb1_51 (x : Evidence) :
    review check_8f2932b79cb1_51 x = .follow ↔ supported check_8f2932b79cb1_51 x :=
  supported_iff check_8f2932b79cb1_51 x
example : tests check_8f2932b79cb1_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9489090903e0_26 : Rule := ⟨"9489090903e0_26", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9489090903e0_26 (x : Evidence) :
    review check_9489090903e0_26 x = .follow ↔ supported check_9489090903e0_26 x :=
  supported_iff check_9489090903e0_26 x
example : tests check_9489090903e0_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b363c780c26b_34 : Rule := ⟨"b363c780c26b_34", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b363c780c26b_34 (x : Evidence) :
    review check_b363c780c26b_34 x = .follow ↔ supported check_b363c780c26b_34 x :=
  supported_iff check_b363c780c26b_34 x
example : tests check_b363c780c26b_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第四十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6d93102ff9e3_47 : Rule := ⟨"6d93102ff9e3_47", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6d93102ff9e3_47 (x : Evidence) :
    review check_6d93102ff9e3_47 x = .follow ↔ supported check_6d93102ff9e3_47 x :=
  supported_iff check_6d93102ff9e3_47 x
example : tests check_6d93102ff9e3_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d93102ff9e3_50 : Rule := ⟨"6d93102ff9e3_50", .criminal, "构成犯罪的"⟩
theorem rule_6d93102ff9e3_50 (x : Evidence) :
    review check_6d93102ff9e3_50 x = .criminal ↔ supported check_6d93102ff9e3_50 x :=
  supported_iff check_6d93102ff9e3_50 x
example : tests check_6d93102ff9e3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_daf7360b461e_41 : Rule := ⟨"daf7360b461e_41", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_daf7360b461e_41 (x : Evidence) :
    review check_daf7360b461e_41 x = .follow ↔ supported check_daf7360b461e_41 x :=
  supported_iff check_daf7360b461e_41 x
example : tests check_daf7360b461e_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5a38bfea25f_42 : Rule := ⟨"a5a38bfea25f_42", .criminal, "构成犯罪的"⟩
theorem rule_a5a38bfea25f_42 (x : Evidence) :
    review check_a5a38bfea25f_42 x = .criminal ↔ supported check_a5a38bfea25f_42 x :=
  supported_iff check_a5a38bfea25f_42 x
example : tests check_a5a38bfea25f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a5a38bfea25f_43 : Rule := ⟨"a5a38bfea25f_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a5a38bfea25f_43 (x : Evidence) :
    review check_a5a38bfea25f_43 x = .follow ↔ supported check_a5a38bfea25f_43 x :=
  supported_iff check_a5a38bfea25f_43 x
example : tests check_a5a38bfea25f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbd1aecc70a7_50 : Rule := ⟨"bbd1aecc70a7_50", .criminal, "构成犯罪的"⟩
theorem rule_bbd1aecc70a7_50 (x : Evidence) :
    review check_bbd1aecc70a7_50 x = .criminal ↔ supported check_bbd1aecc70a7_50 x :=
  supported_iff check_bbd1aecc70a7_50 x
example : tests check_bbd1aecc70a7_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bbd1aecc70a7_51 : Rule := ⟨"bbd1aecc70a7_51", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_bbd1aecc70a7_51 (x : Evidence) :
    review check_bbd1aecc70a7_51 x = .follow ↔ supported check_bbd1aecc70a7_51 x :=
  supported_iff check_bbd1aecc70a7_51 x
example : tests check_bbd1aecc70a7_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ff3fe3fcde9a_40 : Rule := ⟨"ff3fe3fcde9a_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ff3fe3fcde9a_40 (x : Evidence) :
    review check_ff3fe3fcde9a_40 x = .follow ↔ supported check_ff3fe3fcde9a_40 x :=
  supported_iff check_ff3fe3fcde9a_40 x
example : tests check_ff3fe3fcde9a_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff3fe3fcde9a_41 : Rule := ⟨"ff3fe3fcde9a_41", .criminal, "构成犯罪的"⟩
theorem rule_ff3fe3fcde9a_41 (x : Evidence) :
    review check_ff3fe3fcde9a_41 x = .criminal ↔ supported check_ff3fe3fcde9a_41 x :=
  supported_iff check_ff3fe3fcde9a_41 x
example : tests check_ff3fe3fcde9a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff3fe3fcde9a_42 : Rule := ⟨"ff3fe3fcde9a_42", .criminal, "构成犯罪的"⟩
theorem rule_ff3fe3fcde9a_42 (x : Evidence) :
    review check_ff3fe3fcde9a_42 x = .criminal ↔ supported check_ff3fe3fcde9a_42 x :=
  supported_iff check_ff3fe3fcde9a_42 x
example : tests check_ff3fe3fcde9a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第二十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e55ba3290d47_20 : Rule := ⟨"e55ba3290d47_20", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e55ba3290d47_20 (x : Evidence) :
    review check_e55ba3290d47_20 x = .follow ↔ supported check_e55ba3290d47_20 x :=
  supported_iff check_e55ba3290d47_20 x
example : tests check_e55ba3290d47_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce61188afabf_53 : Rule := ⟨"ce61188afabf_53", .criminal, "构成犯罪的"⟩
theorem rule_ce61188afabf_53 (x : Evidence) :
    review check_ce61188afabf_53 x = .criminal ↔ supported check_ce61188afabf_53 x :=
  supported_iff check_ce61188afabf_53 x
example : tests check_ce61188afabf_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第五十四条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ce61188afabf_54 : Rule := ⟨"ce61188afabf_54", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_ce61188afabf_54 (x : Evidence) :
    review check_ce61188afabf_54 x = .follow ↔ supported check_ce61188afabf_54 x :=
  supported_iff check_ce61188afabf_54 x
example : tests check_ce61188afabf_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1e49854159e3_48 : Rule := ⟨"1e49854159e3_48", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1e49854159e3_48 (x : Evidence) :
    review check_1e49854159e3_48 x = .follow ↔ supported check_1e49854159e3_48 x :=
  supported_iff check_1e49854159e3_48 x
example : tests check_1e49854159e3_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_0080b88d8c11_22 : Rule := ⟨"0080b88d8c11_22", .judicial, "构成犯罪的"⟩
theorem rule_0080b88d8c11_22 (x : Evidence) :
    review check_0080b88d8c11_22 x = .judicial ↔ supported check_0080b88d8c11_22 x :=
  supported_iff check_0080b88d8c11_22 x
example : tests check_0080b88d8c11_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_352ab8a51149_35 : Rule := ⟨"352ab8a51149_35", .criminal, "构成犯罪的"⟩
theorem rule_352ab8a51149_35 (x : Evidence) :
    review check_352ab8a51149_35 x = .criminal ↔ supported check_352ab8a51149_35 x :=
  supported_iff check_352ab8a51149_35 x
example : tests check_352ab8a51149_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_735915ceab09_54 : Rule := ⟨"735915ceab09_54", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_735915ceab09_54 (x : Evidence) :
    review check_735915ceab09_54 x = .follow ↔ supported check_735915ceab09_54 x :=
  supported_iff check_735915ceab09_54 x
example : tests check_735915ceab09_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_735915ceab09_55 : Rule := ⟨"735915ceab09_55", .criminal, "构成犯罪的"⟩
theorem rule_735915ceab09_55 (x : Evidence) :
    review check_735915ceab09_55 x = .criminal ↔ supported check_735915ceab09_55 x :=
  supported_iff check_735915ceab09_55 x
example : tests check_735915ceab09_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_735915ceab09_56 : Rule := ⟨"735915ceab09_56", .criminal, "构成犯罪的"⟩
theorem rule_735915ceab09_56 (x : Evidence) :
    review check_735915ceab09_56 x = .criminal ↔ supported check_735915ceab09_56 x :=
  supported_iff check_735915ceab09_56 x
example : tests check_735915ceab09_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e049e6c4dd10_33 : Rule := ⟨"e049e6c4dd10_33", .judicial, "构成犯罪的"⟩
theorem rule_e049e6c4dd10_33 (x : Evidence) :
    review check_e049e6c4dd10_33 x = .judicial ↔ supported check_e049e6c4dd10_33 x :=
  supported_iff check_e049e6c4dd10_33 x
example : tests check_e049e6c4dd10_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ccf36245318f_45 : Rule := ⟨"ccf36245318f_45", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ccf36245318f_45 (x : Evidence) :
    review check_ccf36245318f_45 x = .follow ↔ supported check_ccf36245318f_45 x :=
  supported_iff check_ccf36245318f_45 x
example : tests check_ccf36245318f_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccf36245318f_49 : Rule := ⟨"ccf36245318f_49", .criminal, "构成犯罪的"⟩
theorem rule_ccf36245318f_49 (x : Evidence) :
    review check_ccf36245318f_49 x = .criminal ↔ supported check_ccf36245318f_49 x :=
  supported_iff check_ccf36245318f_49 x
example : tests check_ccf36245318f_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5df0436db855_52 : Rule := ⟨"5df0436db855_52", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5df0436db855_52 (x : Evidence) :
    review check_5df0436db855_52 x = .follow ↔ supported check_5df0436db855_52 x :=
  supported_iff check_5df0436db855_52 x
example : tests check_5df0436db855_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第四十四条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0ff0dd7d5023_44 : Rule := ⟨"0ff0dd7d5023_44", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_0ff0dd7d5023_44 (x : Evidence) :
    review check_0ff0dd7d5023_44 x = .follow ↔ supported check_0ff0dd7d5023_44 x :=
  supported_iff check_0ff0dd7d5023_44 x
example : tests check_0ff0dd7d5023_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9394495c249c_55 : Rule := ⟨"9394495c249c_55", .criminal, "构成犯罪的"⟩
theorem rule_9394495c249c_55 (x : Evidence) :
    review check_9394495c249c_55 x = .criminal ↔ supported check_9394495c249c_55 x :=
  supported_iff check_9394495c249c_55 x
example : tests check_9394495c249c_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9394495c249c_56 : Rule := ⟨"9394495c249c_56", .criminal, "构成犯罪的"⟩
theorem rule_9394495c249c_56 (x : Evidence) :
    review check_9394495c249c_56 x = .criminal ↔ supported check_9394495c249c_56 x :=
  supported_iff check_9394495c249c_56 x
example : tests check_9394495c249c_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1933e621584d_38 : Rule := ⟨"1933e621584d_38", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1933e621584d_38 (x : Evidence) :
    review check_1933e621584d_38 x = .follow ↔ supported check_1933e621584d_38 x :=
  supported_iff check_1933e621584d_38 x
example : tests check_1933e621584d_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1933e621584d_43 : Rule := ⟨"1933e621584d_43", .criminal, "构成犯罪的"⟩
theorem rule_1933e621584d_43 (x : Evidence) :
    review check_1933e621584d_43 x = .criminal ↔ supported check_1933e621584d_43 x :=
  supported_iff check_1933e621584d_43 x
example : tests check_1933e621584d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d45c635e10f_19 : Rule := ⟨"7d45c635e10f_19", .criminal, "构成犯罪的"⟩
theorem rule_7d45c635e10f_19 (x : Evidence) :
    review check_7d45c635e10f_19 x = .criminal ↔ supported check_7d45c635e10f_19 x :=
  supported_iff check_7d45c635e10f_19 x
example : tests check_7d45c635e10f_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
