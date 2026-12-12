import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_057c25c95265_42 : Rule := ⟨"057c25c95265_42", .criminal, "构成犯罪的"⟩
theorem rule_057c25c95265_42 (x : Evidence) :
    review check_057c25c95265_42 x = .criminal ↔ supported check_057c25c95265_42 x :=
  supported_iff check_057c25c95265_42 x
example : tests check_057c25c95265_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_982e49a788dd_26 : Rule := ⟨"982e49a788dd_26", .criminal, "构成犯罪的"⟩
theorem rule_982e49a788dd_26 (x : Evidence) :
    review check_982e49a788dd_26 x = .criminal ↔ supported check_982e49a788dd_26 x :=
  supported_iff check_982e49a788dd_26 x
example : tests check_982e49a788dd_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b3f4aedbbce_40 : Rule := ⟨"6b3f4aedbbce_40", .criminal, "构成犯罪的"⟩
theorem rule_6b3f4aedbbce_40 (x : Evidence) :
    review check_6b3f4aedbbce_40 x = .criminal ↔ supported check_6b3f4aedbbce_40 x :=
  supported_iff check_6b3f4aedbbce_40 x
example : tests check_6b3f4aedbbce_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf8fad24ff9a_35 : Rule := ⟨"cf8fad24ff9a_35", .criminal, "构成犯罪的"⟩
theorem rule_cf8fad24ff9a_35 (x : Evidence) :
    review check_cf8fad24ff9a_35 x = .criminal ↔ supported check_cf8fad24ff9a_35 x :=
  supported_iff check_cf8fad24ff9a_35 x
example : tests check_cf8fad24ff9a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_794d13e6434f_32 : Rule := ⟨"794d13e6434f_32", .criminal, "构成犯罪的"⟩
theorem rule_794d13e6434f_32 (x : Evidence) :
    review check_794d13e6434f_32 x = .criminal ↔ supported check_794d13e6434f_32 x :=
  supported_iff check_794d13e6434f_32 x
example : tests check_794d13e6434f_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5fe796f193c5_20 : Rule := ⟨"5fe796f193c5_20", .criminal, "构成犯罪的"⟩
theorem rule_5fe796f193c5_20 (x : Evidence) :
    review check_5fe796f193c5_20 x = .criminal ↔ supported check_5fe796f193c5_20 x :=
  supported_iff check_5fe796f193c5_20 x
example : tests check_5fe796f193c5_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dfdd79723ff_27 : Rule := ⟨"6dfdd79723ff_27", .criminal, "构成犯罪的"⟩
theorem rule_6dfdd79723ff_27 (x : Evidence) :
    review check_6dfdd79723ff_27 x = .criminal ↔ supported check_6dfdd79723ff_27 x :=
  supported_iff check_6dfdd79723ff_27 x
example : tests check_6dfdd79723ff_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0f68332bc60_31 : Rule := ⟨"b0f68332bc60_31", .criminal, "构成犯罪的"⟩
theorem rule_b0f68332bc60_31 (x : Evidence) :
    review check_b0f68332bc60_31 x = .criminal ↔ supported check_b0f68332bc60_31 x :=
  supported_iff check_b0f68332bc60_31 x
example : tests check_b0f68332bc60_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_593cb5228a2f_21 : Rule := ⟨"593cb5228a2f_21", .criminal, "构成犯罪的"⟩
theorem rule_593cb5228a2f_21 (x : Evidence) :
    review check_593cb5228a2f_21 x = .criminal ↔ supported check_593cb5228a2f_21 x :=
  supported_iff check_593cb5228a2f_21 x
example : tests check_593cb5228a2f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
