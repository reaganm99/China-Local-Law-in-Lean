import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53de64e33115_33 : Rule := ⟨"53de64e33115_33", .criminal, "构成犯罪的"⟩
theorem rule_53de64e33115_33 (x : Evidence) :
    review check_53de64e33115_33 x = .criminal ↔ supported check_53de64e33115_33 x :=
  supported_iff check_53de64e33115_33 x
example : tests check_53de64e33115_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2a94ee0afa3_29 : Rule := ⟨"b2a94ee0afa3_29", .criminal, "构成犯罪的"⟩
theorem rule_b2a94ee0afa3_29 (x : Evidence) :
    review check_b2a94ee0afa3_29 x = .criminal ↔ supported check_b2a94ee0afa3_29 x :=
  supported_iff check_b2a94ee0afa3_29 x
example : tests check_b2a94ee0afa3_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8097b877f607_41 : Rule := ⟨"8097b877f607_41", .criminal, "构成犯罪的"⟩
theorem rule_8097b877f607_41 (x : Evidence) :
    review check_8097b877f607_41 x = .criminal ↔ supported check_8097b877f607_41 x :=
  supported_iff check_8097b877f607_41 x
example : tests check_8097b877f607_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_599dd72c644a_40 : Rule := ⟨"599dd72c644a_40", .criminal, "构成犯罪的"⟩
theorem rule_599dd72c644a_40 (x : Evidence) :
    review check_599dd72c644a_40 x = .criminal ↔ supported check_599dd72c644a_40 x :=
  supported_iff check_599dd72c644a_40 x
example : tests check_599dd72c644a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a8b041c14cb_50 : Rule := ⟨"8a8b041c14cb_50", .criminal, "构成犯罪的"⟩
theorem rule_8a8b041c14cb_50 (x : Evidence) :
    review check_8a8b041c14cb_50 x = .criminal ↔ supported check_8a8b041c14cb_50 x :=
  supported_iff check_8a8b041c14cb_50 x
example : tests check_8a8b041c14cb_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27cc98f88101_53 : Rule := ⟨"27cc98f88101_53", .criminal, "构成犯罪的"⟩
theorem rule_27cc98f88101_53 (x : Evidence) :
    review check_27cc98f88101_53 x = .criminal ↔ supported check_27cc98f88101_53 x :=
  supported_iff check_27cc98f88101_53 x
example : tests check_27cc98f88101_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a34fb5399ec2_21 : Rule := ⟨"a34fb5399ec2_21", .criminal, "构成犯罪的"⟩
theorem rule_a34fb5399ec2_21 (x : Evidence) :
    review check_a34fb5399ec2_21 x = .criminal ↔ supported check_a34fb5399ec2_21 x :=
  supported_iff check_a34fb5399ec2_21 x
example : tests check_a34fb5399ec2_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_309a301c4f9c_29 : Rule := ⟨"309a301c4f9c_29", .criminal, "构成犯罪的"⟩
theorem rule_309a301c4f9c_29 (x : Evidence) :
    review check_309a301c4f9c_29 x = .criminal ↔ supported check_309a301c4f9c_29 x :=
  supported_iff check_309a301c4f9c_29 x
example : tests check_309a301c4f9c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0556c9396557_37 : Rule := ⟨"0556c9396557_37", .criminal, "构成犯罪的"⟩
theorem rule_0556c9396557_37 (x : Evidence) :
    review check_0556c9396557_37 x = .criminal ↔ supported check_0556c9396557_37 x :=
  supported_iff check_0556c9396557_37 x
example : tests check_0556c9396557_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2939248d8d4e_19 : Rule := ⟨"2939248d8d4e_19", .criminal, "构成犯罪的"⟩
theorem rule_2939248d8d4e_19 (x : Evidence) :
    review check_2939248d8d4e_19 x = .criminal ↔ supported check_2939248d8d4e_19 x :=
  supported_iff check_2939248d8d4e_19 x
example : tests check_2939248d8d4e_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b63ffe859fa_46 : Rule := ⟨"9b63ffe859fa_46", .criminal, "构成犯罪的"⟩
theorem rule_9b63ffe859fa_46 (x : Evidence) :
    review check_9b63ffe859fa_46 x = .criminal ↔ supported check_9b63ffe859fa_46 x :=
  supported_iff check_9b63ffe859fa_46 x
example : tests check_9b63ffe859fa_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1eda1e2d04f7_40 : Rule := ⟨"1eda1e2d04f7_40", .criminal, "构成犯罪的"⟩
theorem rule_1eda1e2d04f7_40 (x : Evidence) :
    review check_1eda1e2d04f7_40 x = .criminal ↔ supported check_1eda1e2d04f7_40 x :=
  supported_iff check_1eda1e2d04f7_40 x
example : tests check_1eda1e2d04f7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
