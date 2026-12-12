import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_4442d830991b_37 : Rule := ⟨"4442d830991b_37", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_4442d830991b_37 (x : Evidence) :
    review check_4442d830991b_37 x = .follow ↔ supported check_4442d830991b_37 x :=
  supported_iff check_4442d830991b_37 x
example : tests check_4442d830991b_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_f4b7ae0af577_38 : Rule := ⟨"f4b7ae0af577_38", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_f4b7ae0af577_38 (x : Evidence) :
    review check_f4b7ae0af577_38 x = .follow ↔ supported check_f4b7ae0af577_38 x :=
  supported_iff check_f4b7ae0af577_38 x
example : tests check_f4b7ae0af577_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1904fff16654_27 : Rule := ⟨"1904fff16654_27", .criminal, "构成犯罪的"⟩
theorem rule_1904fff16654_27 (x : Evidence) :
    review check_1904fff16654_27 x = .criminal ↔ supported check_1904fff16654_27 x :=
  supported_iff check_1904fff16654_27 x
example : tests check_1904fff16654_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1904fff16654_28 : Rule := ⟨"1904fff16654_28", .criminal, "构成犯罪的"⟩
theorem rule_1904fff16654_28 (x : Evidence) :
    review check_1904fff16654_28 x = .criminal ↔ supported check_1904fff16654_28 x :=
  supported_iff check_1904fff16654_28 x
example : tests check_1904fff16654_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十九条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1904fff16654_29 : Rule := ⟨"1904fff16654_29", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_1904fff16654_29 (x : Evidence) :
    review check_1904fff16654_29 x = .follow ↔ supported check_1904fff16654_29 x :=
  supported_iff check_1904fff16654_29 x
example : tests check_1904fff16654_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_307eb7b3cb39_29 : Rule := ⟨"307eb7b3cb39_29", .criminal, "构成犯罪的"⟩
theorem rule_307eb7b3cb39_29 (x : Evidence) :
    review check_307eb7b3cb39_29 x = .criminal ↔ supported check_307eb7b3cb39_29 x :=
  supported_iff check_307eb7b3cb39_29 x
example : tests check_307eb7b3cb39_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_307eb7b3cb39_30 : Rule := ⟨"307eb7b3cb39_30", .criminal, "构成犯罪的"⟩
theorem rule_307eb7b3cb39_30 (x : Evidence) :
    review check_307eb7b3cb39_30 x = .criminal ↔ supported check_307eb7b3cb39_30 x :=
  supported_iff check_307eb7b3cb39_30 x
example : tests check_307eb7b3cb39_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_c2db54eb4bf2_27 : Rule := ⟨"c2db54eb4bf2_27", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_c2db54eb4bf2_27 (x : Evidence) :
    review check_c2db54eb4bf2_27 x = .follow ↔ supported check_c2db54eb4bf2_27 x :=
  supported_iff check_c2db54eb4bf2_27 x
example : tests check_c2db54eb4bf2_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_aa450d498e0e_28 : Rule := ⟨"aa450d498e0e_28", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_aa450d498e0e_28 (x : Evidence) :
    review check_aa450d498e0e_28 x = .follow ↔ supported check_aa450d498e0e_28 x :=
  supported_iff check_aa450d498e0e_28 x
example : tests check_aa450d498e0e_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20a3838f59d5_24 : Rule := ⟨"20a3838f59d5_24", .criminal, "构成犯罪的"⟩
theorem rule_20a3838f59d5_24 (x : Evidence) :
    review check_20a3838f59d5_24 x = .criminal ↔ supported check_20a3838f59d5_24 x :=
  supported_iff check_20a3838f59d5_24 x
example : tests check_20a3838f59d5_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
原文节选
第十五条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_20cef27b6b12_15 : Rule := ⟨"20cef27b6b12_15", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_20cef27b6b12_15 (x : Evidence) :
    review check_20cef27b6b12_15 x = .follow ↔ supported check_20cef27b6b12_15 x :=
  supported_iff check_20cef27b6b12_15 x
example : tests check_20cef27b6b12_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_01d12d6e9bbe_22 : Rule := ⟨"01d12d6e9bbe_22", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_01d12d6e9bbe_22 (x : Evidence) :
    review check_01d12d6e9bbe_22 x = .follow ↔ supported check_01d12d6e9bbe_22 x :=
  supported_iff check_01d12d6e9bbe_22 x
example : tests check_01d12d6e9bbe_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_ad0bf28ba75d_33 : Rule := ⟨"ad0bf28ba75d_33", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_ad0bf28ba75d_33 (x : Evidence) :
    review check_ad0bf28ba75d_33 x = .follow ↔ supported check_ad0bf28ba75d_33 x :=
  supported_iff check_ad0bf28ba75d_33 x
example : tests check_ad0bf28ba75d_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2488ea1ba969_22 : Rule := ⟨"2488ea1ba969_22", .criminal, "构成犯罪的"⟩
theorem rule_2488ea1ba969_22 (x : Evidence) :
    review check_2488ea1ba969_22 x = .criminal ↔ supported check_2488ea1ba969_22 x :=
  supported_iff check_2488ea1ba969_22 x
example : tests check_2488ea1ba969_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_6ff06faa899d_30 : Rule := ⟨"6ff06faa899d_30", .criminal, "构成犯罪的"⟩
theorem rule_6ff06faa899d_30 (x : Evidence) :
    review check_6ff06faa899d_30 x = .criminal ↔ supported check_6ff06faa899d_30 x :=
  supported_iff check_6ff06faa899d_30 x
example : tests check_6ff06faa899d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6ff06faa899d_33 : Rule := ⟨"6ff06faa899d_33", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_6ff06faa899d_33 (x : Evidence) :
    review check_6ff06faa899d_33 x = .follow ↔ supported check_6ff06faa899d_33 x :=
  supported_iff check_6ff06faa899d_33 x
example : tests check_6ff06faa899d_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c5f913967a1_36 : Rule := ⟨"6c5f913967a1_36", .criminal, "构成犯罪的"⟩
theorem rule_6c5f913967a1_36 (x : Evidence) :
    review check_6c5f913967a1_36 x = .criminal ↔ supported check_6c5f913967a1_36 x :=
  supported_iff check_6c5f913967a1_36 x
example : tests check_6c5f913967a1_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c5f913967a1_37 : Rule := ⟨"6c5f913967a1_37", .criminal, "构成犯罪的"⟩
theorem rule_6c5f913967a1_37 (x : Evidence) :
    review check_6c5f913967a1_37 x = .criminal ↔ supported check_6c5f913967a1_37 x :=
  supported_iff check_6c5f913967a1_37 x
example : tests check_6c5f913967a1_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c5f913967a1_38 : Rule := ⟨"6c5f913967a1_38", .criminal, "构成犯罪的"⟩
theorem rule_6c5f913967a1_38 (x : Evidence) :
    review check_6c5f913967a1_38 x = .criminal ↔ supported check_6c5f913967a1_38 x :=
  supported_iff check_6c5f913967a1_38 x
example : tests check_6c5f913967a1_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
