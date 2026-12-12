import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_63da0db82e1a_34 : Rule := ⟨"63da0db82e1a_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_63da0db82e1a_34 (x : Evidence) :
    review check_63da0db82e1a_34 x = .follow ↔ supported check_63da0db82e1a_34 x :=
  supported_iff check_63da0db82e1a_34 x
example : tests check_63da0db82e1a_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63da0db82e1a_36 : Rule := ⟨"63da0db82e1a_36", .criminal, "构成犯罪的"⟩
theorem rule_63da0db82e1a_36 (x : Evidence) :
    review check_63da0db82e1a_36 x = .criminal ↔ supported check_63da0db82e1a_36 x :=
  supported_iff check_63da0db82e1a_36 x
example : tests check_63da0db82e1a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ff530eceab7_22 : Rule := ⟨"6ff530eceab7_22", .criminal, "构成犯罪的"⟩
theorem rule_6ff530eceab7_22 (x : Evidence) :
    review check_6ff530eceab7_22 x = .criminal ↔ supported check_6ff530eceab7_22 x :=
  supported_iff check_6ff530eceab7_22 x
example : tests check_6ff530eceab7_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ff530eceab7_23 : Rule := ⟨"6ff530eceab7_23", .criminal, "构成犯罪的"⟩
theorem rule_6ff530eceab7_23 (x : Evidence) :
    review check_6ff530eceab7_23 x = .criminal ↔ supported check_6ff530eceab7_23 x :=
  supported_iff check_6ff530eceab7_23 x
example : tests check_6ff530eceab7_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90613f378254_28 : Rule := ⟨"90613f378254_28", .criminal, "构成犯罪的"⟩
theorem rule_90613f378254_28 (x : Evidence) :
    review check_90613f378254_28 x = .criminal ↔ supported check_90613f378254_28 x :=
  supported_iff check_90613f378254_28 x
example : tests check_90613f378254_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90613f378254_29 : Rule := ⟨"90613f378254_29", .criminal, "构成犯罪的"⟩
theorem rule_90613f378254_29 (x : Evidence) :
    review check_90613f378254_29 x = .criminal ↔ supported check_90613f378254_29 x :=
  supported_iff check_90613f378254_29 x
example : tests check_90613f378254_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b49acdd4bc7e_39 : Rule := ⟨"b49acdd4bc7e_39", .criminal, "构成犯罪的"⟩
theorem rule_b49acdd4bc7e_39 (x : Evidence) :
    review check_b49acdd4bc7e_39 x = .criminal ↔ supported check_b49acdd4bc7e_39 x :=
  supported_iff check_b49acdd4bc7e_39 x
example : tests check_b49acdd4bc7e_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acc75c4018f7_71 : Rule := ⟨"acc75c4018f7_71", .criminal, "构成犯罪的"⟩
theorem rule_acc75c4018f7_71 (x : Evidence) :
    review check_acc75c4018f7_71 x = .criminal ↔ supported check_acc75c4018f7_71 x :=
  supported_iff check_acc75c4018f7_71 x
example : tests check_acc75c4018f7_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0e6ee2ddbb1_51 : Rule := ⟨"f0e6ee2ddbb1_51", .criminal, "构成犯罪的"⟩
theorem rule_f0e6ee2ddbb1_51 (x : Evidence) :
    review check_f0e6ee2ddbb1_51 x = .criminal ↔ supported check_f0e6ee2ddbb1_51 x :=
  supported_iff check_f0e6ee2ddbb1_51 x
example : tests check_f0e6ee2ddbb1_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f044ec505346_50 : Rule := ⟨"f044ec505346_50", .criminal, "构成犯罪的"⟩
theorem rule_f044ec505346_50 (x : Evidence) :
    review check_f044ec505346_50 x = .criminal ↔ supported check_f044ec505346_50 x :=
  supported_iff check_f044ec505346_50 x
example : tests check_f044ec505346_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d37096abfea_55 : Rule := ⟨"1d37096abfea_55", .criminal, "构成犯罪的"⟩
theorem rule_1d37096abfea_55 (x : Evidence) :
    review check_1d37096abfea_55 x = .criminal ↔ supported check_1d37096abfea_55 x :=
  supported_iff check_1d37096abfea_55 x
example : tests check_1d37096abfea_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_872408d1a3ee_37 : Rule := ⟨"872408d1a3ee_37", .criminal, "构成犯罪的"⟩
theorem rule_872408d1a3ee_37 (x : Evidence) :
    review check_872408d1a3ee_37 x = .criminal ↔ supported check_872408d1a3ee_37 x :=
  supported_iff check_872408d1a3ee_37 x
example : tests check_872408d1a3ee_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第五十三条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8935f8495fab_53 : Rule := ⟨"8935f8495fab_53", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8935f8495fab_53 (x : Evidence) :
    review check_8935f8495fab_53 x = .follow ↔ supported check_8935f8495fab_53 x :=
  supported_iff check_8935f8495fab_53 x
example : tests check_8935f8495fab_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8935f8495fab_54 : Rule := ⟨"8935f8495fab_54", .criminal, "构成犯罪的"⟩
theorem rule_8935f8495fab_54 (x : Evidence) :
    review check_8935f8495fab_54 x = .criminal ↔ supported check_8935f8495fab_54 x :=
  supported_iff check_8935f8495fab_54 x
example : tests check_8935f8495fab_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edde271e7cee_29 : Rule := ⟨"edde271e7cee_29", .criminal, "构成犯罪的"⟩
theorem rule_edde271e7cee_29 (x : Evidence) :
    review check_edde271e7cee_29 x = .criminal ↔ supported check_edde271e7cee_29 x :=
  supported_iff check_edde271e7cee_29 x
example : tests check_edde271e7cee_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edde271e7cee_30 : Rule := ⟨"edde271e7cee_30", .criminal, "构成犯罪的"⟩
theorem rule_edde271e7cee_30 (x : Evidence) :
    review check_edde271e7cee_30 x = .criminal ↔ supported check_edde271e7cee_30 x :=
  supported_iff check_edde271e7cee_30 x
example : tests check_edde271e7cee_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
