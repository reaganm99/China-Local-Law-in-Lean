import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7972b8d2b3c5_18 : Rule := ⟨"7972b8d2b3c5_18", .criminal, "构成犯罪的"⟩
theorem rule_7972b8d2b3c5_18 (x : Evidence) :
    review check_7972b8d2b3c5_18 x = .criminal ↔ supported check_7972b8d2b3c5_18 x :=
  supported_iff check_7972b8d2b3c5_18 x
example : tests check_7972b8d2b3c5_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第四十条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_6fdaed2cfb66_40 : Rule := ⟨"6fdaed2cfb66_40", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_6fdaed2cfb66_40 (x : Evidence) :
    review check_6fdaed2cfb66_40 x = .follow ↔ supported check_6fdaed2cfb66_40 x :=
  supported_iff check_6fdaed2cfb66_40 x
example : tests check_6fdaed2cfb66_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fdaed2cfb66_42 : Rule := ⟨"6fdaed2cfb66_42", .criminal, "构成犯罪的"⟩
theorem rule_6fdaed2cfb66_42 (x : Evidence) :
    review check_6fdaed2cfb66_42 x = .criminal ↔ supported check_6fdaed2cfb66_42 x :=
  supported_iff check_6fdaed2cfb66_42 x
example : tests check_6fdaed2cfb66_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0a44e93ee50_20 : Rule := ⟨"b0a44e93ee50_20", .criminal, "构成犯罪的"⟩
theorem rule_b0a44e93ee50_20 (x : Evidence) :
    review check_b0a44e93ee50_20 x = .criminal ↔ supported check_b0a44e93ee50_20 x :=
  supported_iff check_b0a44e93ee50_20 x
example : tests check_b0a44e93ee50_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31de57e66cc9_28 : Rule := ⟨"31de57e66cc9_28", .criminal, "构成犯罪的"⟩
theorem rule_31de57e66cc9_28 (x : Evidence) :
    review check_31de57e66cc9_28 x = .criminal ↔ supported check_31de57e66cc9_28 x :=
  supported_iff check_31de57e66cc9_28 x
example : tests check_31de57e66cc9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第四十二条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_ac409b269bea_42 : Rule := ⟨"ac409b269bea_42", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_ac409b269bea_42 (x : Evidence) :
    review check_ac409b269bea_42 x = .follow ↔ supported check_ac409b269bea_42 x :=
  supported_iff check_ac409b269bea_42 x
example : tests check_ac409b269bea_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac409b269bea_48 : Rule := ⟨"ac409b269bea_48", .criminal, "构成犯罪的"⟩
theorem rule_ac409b269bea_48 (x : Evidence) :
    review check_ac409b269bea_48 x = .criminal ↔ supported check_ac409b269bea_48 x :=
  supported_iff check_ac409b269bea_48 x
example : tests check_ac409b269bea_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第四十九条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_5322ac292f95_49 : Rule := ⟨"5322ac292f95_49", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_5322ac292f95_49 (x : Evidence) :
    review check_5322ac292f95_49 x = .follow ↔ supported check_5322ac292f95_49 x :=
  supported_iff check_5322ac292f95_49 x
example : tests check_5322ac292f95_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5322ac292f95_53 : Rule := ⟨"5322ac292f95_53", .criminal, "构成犯罪的"⟩
theorem rule_5322ac292f95_53 (x : Evidence) :
    review check_5322ac292f95_53 x = .criminal ↔ supported check_5322ac292f95_53 x :=
  supported_iff check_5322ac292f95_53 x
example : tests check_5322ac292f95_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c53010df2f2_34 : Rule := ⟨"1c53010df2f2_34", .criminal, "构成犯罪的"⟩
theorem rule_1c53010df2f2_34 (x : Evidence) :
    review check_1c53010df2f2_34 x = .criminal ↔ supported check_1c53010df2f2_34 x :=
  supported_iff check_1c53010df2f2_34 x
example : tests check_1c53010df2f2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66c0ca4d7260_26 : Rule := ⟨"66c0ca4d7260_26", .criminal, "构成犯罪的"⟩
theorem rule_66c0ca4d7260_26 (x : Evidence) :
    review check_66c0ca4d7260_26 x = .criminal ↔ supported check_66c0ca4d7260_26 x :=
  supported_iff check_66c0ca4d7260_26 x
example : tests check_66c0ca4d7260_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97c124674c42_40 : Rule := ⟨"97c124674c42_40", .criminal, "构成犯罪的"⟩
theorem rule_97c124674c42_40 (x : Evidence) :
    review check_97c124674c42_40 x = .criminal ↔ supported check_97c124674c42_40 x :=
  supported_iff check_97c124674c42_40 x
example : tests check_97c124674c42_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
