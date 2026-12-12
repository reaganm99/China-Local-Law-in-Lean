import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28d1f0f418bf_41 : Rule := ⟨"28d1f0f418bf_41", .criminal, "构成犯罪的"⟩
theorem rule_28d1f0f418bf_41 (x : Evidence) :
    review check_28d1f0f418bf_41 x = .criminal ↔ supported check_28d1f0f418bf_41 x :=
  supported_iff check_28d1f0f418bf_41 x
example : tests check_28d1f0f418bf_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28d1f0f418bf_42 : Rule := ⟨"28d1f0f418bf_42", .criminal, "构成犯罪的"⟩
theorem rule_28d1f0f418bf_42 (x : Evidence) :
    review check_28d1f0f418bf_42 x = .criminal ↔ supported check_28d1f0f418bf_42 x :=
  supported_iff check_28d1f0f418bf_42 x
example : tests check_28d1f0f418bf_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f00cbfab531b_42 : Rule := ⟨"f00cbfab531b_42", .criminal, "构成犯罪的"⟩
theorem rule_f00cbfab531b_42 (x : Evidence) :
    review check_f00cbfab531b_42 x = .criminal ↔ supported check_f00cbfab531b_42 x :=
  supported_iff check_f00cbfab531b_42 x
example : tests check_f00cbfab531b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b9dbf899700_49 : Rule := ⟨"6b9dbf899700_49", .criminal, "构成犯罪的"⟩
theorem rule_6b9dbf899700_49 (x : Evidence) :
    review check_6b9dbf899700_49 x = .criminal ↔ supported check_6b9dbf899700_49 x :=
  supported_iff check_6b9dbf899700_49 x
example : tests check_6b9dbf899700_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b9dbf899700_50 : Rule := ⟨"6b9dbf899700_50", .criminal, "构成犯罪的"⟩
theorem rule_6b9dbf899700_50 (x : Evidence) :
    review check_6b9dbf899700_50 x = .criminal ↔ supported check_6b9dbf899700_50 x :=
  supported_iff check_6b9dbf899700_50 x
example : tests check_6b9dbf899700_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae9c86965c4f_23 : Rule := ⟨"ae9c86965c4f_23", .criminal, "构成犯罪的"⟩
theorem rule_ae9c86965c4f_23 (x : Evidence) :
    review check_ae9c86965c4f_23 x = .criminal ↔ supported check_ae9c86965c4f_23 x :=
  supported_iff check_ae9c86965c4f_23 x
example : tests check_ae9c86965c4f_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a9ba984cbda_37 : Rule := ⟨"4a9ba984cbda_37", .criminal, "构成犯罪的"⟩
theorem rule_4a9ba984cbda_37 (x : Evidence) :
    review check_4a9ba984cbda_37 x = .criminal ↔ supported check_4a9ba984cbda_37 x :=
  supported_iff check_4a9ba984cbda_37 x
example : tests check_4a9ba984cbda_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_682d85304e29_34 : Rule := ⟨"682d85304e29_34", .criminal, "构成犯罪的"⟩
theorem rule_682d85304e29_34 (x : Evidence) :
    review check_682d85304e29_34 x = .criminal ↔ supported check_682d85304e29_34 x :=
  supported_iff check_682d85304e29_34 x
example : tests check_682d85304e29_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_206f65518703_26 : Rule := ⟨"206f65518703_26", .criminal, "构成犯罪的"⟩
theorem rule_206f65518703_26 (x : Evidence) :
    review check_206f65518703_26 x = .criminal ↔ supported check_206f65518703_26 x :=
  supported_iff check_206f65518703_26 x
example : tests check_206f65518703_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第三十一条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3ae52e018cc5_31 : Rule := ⟨"3ae52e018cc5_31", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_3ae52e018cc5_31 (x : Evidence) :
    review check_3ae52e018cc5_31 x = .follow ↔ supported check_3ae52e018cc5_31 x :=
  supported_iff check_3ae52e018cc5_31 x
example : tests check_3ae52e018cc5_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_464a96bedbd1_57 : Rule := ⟨"464a96bedbd1_57", .criminal, "构成犯罪的"⟩
theorem rule_464a96bedbd1_57 (x : Evidence) :
    review check_464a96bedbd1_57 x = .criminal ↔ supported check_464a96bedbd1_57 x :=
  supported_iff check_464a96bedbd1_57 x
example : tests check_464a96bedbd1_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d4f4192b9b5_46 : Rule := ⟨"6d4f4192b9b5_46", .criminal, "构成犯罪的"⟩
theorem rule_6d4f4192b9b5_46 (x : Evidence) :
    review check_6d4f4192b9b5_46 x = .criminal ↔ supported check_6d4f4192b9b5_46 x :=
  supported_iff check_6d4f4192b9b5_46 x
example : tests check_6d4f4192b9b5_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b0652b90ba5_27 : Rule := ⟨"5b0652b90ba5_27", .criminal, "构成犯罪的"⟩
theorem rule_5b0652b90ba5_27 (x : Evidence) :
    review check_5b0652b90ba5_27 x = .criminal ↔ supported check_5b0652b90ba5_27 x :=
  supported_iff check_5b0652b90ba5_27 x
example : tests check_5b0652b90ba5_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c71f2b232db9_29 : Rule := ⟨"c71f2b232db9_29", .criminal, "构成犯罪的"⟩
theorem rule_c71f2b232db9_29 (x : Evidence) :
    review check_c71f2b232db9_29 x = .criminal ↔ supported check_c71f2b232db9_29 x :=
  supported_iff check_c71f2b232db9_29 x
example : tests check_c71f2b232db9_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c71f2b232db9_30 : Rule := ⟨"c71f2b232db9_30", .criminal, "构成犯罪的"⟩
theorem rule_c71f2b232db9_30 (x : Evidence) :
    review check_c71f2b232db9_30 x = .criminal ↔ supported check_c71f2b232db9_30 x :=
  supported_iff check_c71f2b232db9_30 x
example : tests check_c71f2b232db9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f817f495db3f_18 : Rule := ⟨"f817f495db3f_18", .criminal, "构成犯罪的"⟩
theorem rule_f817f495db3f_18 (x : Evidence) :
    review check_f817f495db3f_18 x = .criminal ↔ supported check_f817f495db3f_18 x :=
  supported_iff check_f817f495db3f_18 x
example : tests check_f817f495db3f_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ee0c16b754a_19 : Rule := ⟨"1ee0c16b754a_19", .criminal, "构成犯罪的"⟩
theorem rule_1ee0c16b754a_19 (x : Evidence) :
    review check_1ee0c16b754a_19 x = .criminal ↔ supported check_1ee0c16b754a_19 x :=
  supported_iff check_1ee0c16b754a_19 x
example : tests check_1ee0c16b754a_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
