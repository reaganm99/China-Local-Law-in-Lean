import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86ce3c6480e9_28 : Rule := ⟨"86ce3c6480e9_28", .criminal, "构成犯罪的"⟩
theorem rule_86ce3c6480e9_28 (x : Evidence) :
    review check_86ce3c6480e9_28 x = .criminal ↔ supported check_86ce3c6480e9_28 x :=
  supported_iff check_86ce3c6480e9_28 x
example : tests check_86ce3c6480e9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第十九条（节选）　违反本规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cfa38e4c2242_19 : Rule := ⟨"cfa38e4c2242_19", .regulations, "违反本规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_cfa38e4c2242_19 (x : Evidence) :
    review check_cfa38e4c2242_19 x = .follow ↔ supported check_cfa38e4c2242_19 x :=
  supported_iff check_cfa38e4c2242_19 x
example : tests check_cfa38e4c2242_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfa38e4c2242_20 : Rule := ⟨"cfa38e4c2242_20", .criminal, "构成犯罪的"⟩
theorem rule_cfa38e4c2242_20 (x : Evidence) :
    review check_cfa38e4c2242_20 x = .criminal ↔ supported check_cfa38e4c2242_20 x :=
  supported_iff check_cfa38e4c2242_20 x
example : tests check_cfa38e4c2242_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5e44d2c5062_27 : Rule := ⟨"f5e44d2c5062_27", .criminal, "构成犯罪的"⟩
theorem rule_f5e44d2c5062_27 (x : Evidence) :
    review check_f5e44d2c5062_27 x = .criminal ↔ supported check_f5e44d2c5062_27 x :=
  supported_iff check_f5e44d2c5062_27 x
example : tests check_f5e44d2c5062_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d18274ccfc10_23 : Rule := ⟨"d18274ccfc10_23", .criminal, "构成犯罪的"⟩
theorem rule_d18274ccfc10_23 (x : Evidence) :
    review check_d18274ccfc10_23 x = .criminal ↔ supported check_d18274ccfc10_23 x :=
  supported_iff check_d18274ccfc10_23 x
example : tests check_d18274ccfc10_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_449bf207f876_21 : Rule := ⟨"449bf207f876_21", .criminal, "构成犯罪的"⟩
theorem rule_449bf207f876_21 (x : Evidence) :
    review check_449bf207f876_21 x = .criminal ↔ supported check_449bf207f876_21 x :=
  supported_iff check_449bf207f876_21 x
example : tests check_449bf207f876_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第四十一条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f9432a4443f3_41 : Rule := ⟨"f9432a4443f3_41", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_f9432a4443f3_41 (x : Evidence) :
    review check_f9432a4443f3_41 x = .follow ↔ supported check_f9432a4443f3_41 x :=
  supported_iff check_f9432a4443f3_41 x
example : tests check_f9432a4443f3_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70fe7d2fcdf7_25 : Rule := ⟨"70fe7d2fcdf7_25", .criminal, "构成犯罪的"⟩
theorem rule_70fe7d2fcdf7_25 (x : Evidence) :
    review check_70fe7d2fcdf7_25 x = .criminal ↔ supported check_70fe7d2fcdf7_25 x :=
  supported_iff check_70fe7d2fcdf7_25 x
example : tests check_70fe7d2fcdf7_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第二十六条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_70fe7d2fcdf7_26 : Rule := ⟨"70fe7d2fcdf7_26", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_70fe7d2fcdf7_26 (x : Evidence) :
    review check_70fe7d2fcdf7_26 x = .follow ↔ supported check_70fe7d2fcdf7_26 x :=
  supported_iff check_70fe7d2fcdf7_26 x
example : tests check_70fe7d2fcdf7_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb1eab8ac1fa_29 : Rule := ⟨"bb1eab8ac1fa_29", .criminal, "构成犯罪的"⟩
theorem rule_bb1eab8ac1fa_29 (x : Evidence) :
    review check_bb1eab8ac1fa_29 x = .criminal ↔ supported check_bb1eab8ac1fa_29 x :=
  supported_iff check_bb1eab8ac1fa_29 x
example : tests check_bb1eab8ac1fa_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第四十一条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_729e86370a9c_41 : Rule := ⟨"729e86370a9c_41", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_729e86370a9c_41 (x : Evidence) :
    review check_729e86370a9c_41 x = .follow ↔ supported check_729e86370a9c_41 x :=
  supported_iff check_729e86370a9c_41 x
example : tests check_729e86370a9c_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e5745a157e6_13 : Rule := ⟨"5e5745a157e6_13", .criminal, "构成犯罪的"⟩
theorem rule_5e5745a157e6_13 (x : Evidence) :
    review check_5e5745a157e6_13 x = .criminal ↔ supported check_5e5745a157e6_13 x :=
  supported_iff check_5e5745a157e6_13 x
example : tests check_5e5745a157e6_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第十七条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5e5745a157e6_17 : Rule := ⟨"5e5745a157e6_17", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5e5745a157e6_17 (x : Evidence) :
    review check_5e5745a157e6_17 x = .follow ↔ supported check_5e5745a157e6_17 x :=
  supported_iff check_5e5745a157e6_17 x
example : tests check_5e5745a157e6_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第三十条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5d81d5b50af1_30 : Rule := ⟨"5d81d5b50af1_30", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_5d81d5b50af1_30 (x : Evidence) :
    review check_5d81d5b50af1_30 x = .follow ↔ supported check_5d81d5b50af1_30 x :=
  supported_iff check_5d81d5b50af1_30 x
example : tests check_5d81d5b50af1_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
