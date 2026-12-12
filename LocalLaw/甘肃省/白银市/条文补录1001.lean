import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c6cc90aee13c_45 : Rule := ⟨"c6cc90aee13c_45", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c6cc90aee13c_45 (x : Evidence) :
    review check_c6cc90aee13c_45 x = .follow ↔ supported check_c6cc90aee13c_45 x :=
  supported_iff check_c6cc90aee13c_45 x
example : tests check_c6cc90aee13c_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16ae6e7e3757_22 : Rule := ⟨"16ae6e7e3757_22", .criminal, "构成犯罪的"⟩
theorem rule_16ae6e7e3757_22 (x : Evidence) :
    review check_16ae6e7e3757_22 x = .criminal ↔ supported check_16ae6e7e3757_22 x :=
  supported_iff check_16ae6e7e3757_22 x
example : tests check_16ae6e7e3757_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8915c30b0427_41 : Rule := ⟨"8915c30b0427_41", .criminal, "构成犯罪的"⟩
theorem rule_8915c30b0427_41 (x : Evidence) :
    review check_8915c30b0427_41 x = .criminal ↔ supported check_8915c30b0427_41 x :=
  supported_iff check_8915c30b0427_41 x
example : tests check_8915c30b0427_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_096385870b5a_14 : Rule := ⟨"096385870b5a_14", .regulations, "法律、法规另有规定的"⟩
theorem rule_096385870b5a_14 (x : Evidence) :
    review check_096385870b5a_14 x = .follow ↔ supported check_096385870b5a_14 x :=
  supported_iff check_096385870b5a_14 x
example : tests check_096385870b5a_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第二十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_096385870b5a_21 : Rule := ⟨"096385870b5a_21", .regulations, "法律、法规另有规定的"⟩
theorem rule_096385870b5a_21 (x : Evidence) :
    review check_096385870b5a_21 x = .follow ↔ supported check_096385870b5a_21 x :=
  supported_iff check_096385870b5a_21 x
example : tests check_096385870b5a_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_096385870b5a_32 : Rule := ⟨"096385870b5a_32", .criminal, "构成犯罪的"⟩
theorem rule_096385870b5a_32 (x : Evidence) :
    review check_096385870b5a_32 x = .criminal ↔ supported check_096385870b5a_32 x :=
  supported_iff check_096385870b5a_32 x
example : tests check_096385870b5a_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_096385870b5a_33 : Rule := ⟨"096385870b5a_33", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_096385870b5a_33 (x : Evidence) :
    review check_096385870b5a_33 x = .follow ↔ supported check_096385870b5a_33 x :=
  supported_iff check_096385870b5a_33 x
example : tests check_096385870b5a_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb37517ae2c8_32 : Rule := ⟨"fb37517ae2c8_32", .criminal, "构成犯罪的"⟩
theorem rule_fb37517ae2c8_32 (x : Evidence) :
    review check_fb37517ae2c8_32 x = .criminal ↔ supported check_fb37517ae2c8_32 x :=
  supported_iff check_fb37517ae2c8_32 x
example : tests check_fb37517ae2c8_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb37517ae2c8_33 : Rule := ⟨"fb37517ae2c8_33", .criminal, "构成犯罪的"⟩
theorem rule_fb37517ae2c8_33 (x : Evidence) :
    review check_fb37517ae2c8_33 x = .criminal ↔ supported check_fb37517ae2c8_33 x :=
  supported_iff check_fb37517ae2c8_33 x
example : tests check_fb37517ae2c8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb37517ae2c8_34 : Rule := ⟨"fb37517ae2c8_34", .criminal, "构成犯罪的"⟩
theorem rule_fb37517ae2c8_34 (x : Evidence) :
    review check_fb37517ae2c8_34 x = .criminal ↔ supported check_fb37517ae2c8_34 x :=
  supported_iff check_fb37517ae2c8_34 x
example : tests check_fb37517ae2c8_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fb37517ae2c8_35 : Rule := ⟨"fb37517ae2c8_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fb37517ae2c8_35 (x : Evidence) :
    review check_fb37517ae2c8_35 x = .follow ↔ supported check_fb37517ae2c8_35 x :=
  supported_iff check_fb37517ae2c8_35 x
example : tests check_fb37517ae2c8_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a8630801f77_30 : Rule := ⟨"6a8630801f77_30", .criminal, "构成犯罪的"⟩
theorem rule_6a8630801f77_30 (x : Evidence) :
    review check_6a8630801f77_30 x = .criminal ↔ supported check_6a8630801f77_30 x :=
  supported_iff check_6a8630801f77_30 x
example : tests check_6a8630801f77_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a8630801f77_31 : Rule := ⟨"6a8630801f77_31", .criminal, "构成犯罪的"⟩
theorem rule_6a8630801f77_31 (x : Evidence) :
    review check_6a8630801f77_31 x = .criminal ↔ supported check_6a8630801f77_31 x :=
  supported_iff check_6a8630801f77_31 x
example : tests check_6a8630801f77_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6a8630801f77_32 : Rule := ⟨"6a8630801f77_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6a8630801f77_32 (x : Evidence) :
    review check_6a8630801f77_32 x = .follow ↔ supported check_6a8630801f77_32 x :=
  supported_iff check_6a8630801f77_32 x
example : tests check_6a8630801f77_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_375f46d7720c_33 : Rule := ⟨"375f46d7720c_33", .criminal, "构成犯罪的"⟩
theorem rule_375f46d7720c_33 (x : Evidence) :
    review check_375f46d7720c_33 x = .criminal ↔ supported check_375f46d7720c_33 x :=
  supported_iff check_375f46d7720c_33 x
example : tests check_375f46d7720c_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e01d2490cd33_28 : Rule := ⟨"e01d2490cd33_28", .criminal, "构成犯罪的"⟩
theorem rule_e01d2490cd33_28 (x : Evidence) :
    review check_e01d2490cd33_28 x = .criminal ↔ supported check_e01d2490cd33_28 x :=
  supported_iff check_e01d2490cd33_28 x
example : tests check_e01d2490cd33_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0dfddc58cb18_40 : Rule := ⟨"0dfddc58cb18_40", .criminal, "构成犯罪的"⟩
theorem rule_0dfddc58cb18_40 (x : Evidence) :
    review check_0dfddc58cb18_40 x = .criminal ↔ supported check_0dfddc58cb18_40 x :=
  supported_iff check_0dfddc58cb18_40 x
example : tests check_0dfddc58cb18_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0dfddc58cb18_41 : Rule := ⟨"0dfddc58cb18_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0dfddc58cb18_41 (x : Evidence) :
    review check_0dfddc58cb18_41 x = .follow ↔ supported check_0dfddc58cb18_41 x :=
  supported_iff check_0dfddc58cb18_41 x
example : tests check_0dfddc58cb18_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f6fbe856662_55 : Rule := ⟨"4f6fbe856662_55", .criminal, "构成犯罪的"⟩
theorem rule_4f6fbe856662_55 (x : Evidence) :
    review check_4f6fbe856662_55 x = .criminal ↔ supported check_4f6fbe856662_55 x :=
  supported_iff check_4f6fbe856662_55 x
example : tests check_4f6fbe856662_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
