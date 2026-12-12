import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_6a04c9e59538_16 : Rule := ⟨"6a04c9e59538_16", .regulations, "法律、法规另有规定的"⟩
theorem rule_6a04c9e59538_16 (x : Evidence) :
    review check_6a04c9e59538_16 x = .follow ↔ supported check_6a04c9e59538_16 x :=
  supported_iff check_6a04c9e59538_16 x
example : tests check_6a04c9e59538_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d49b7259674_29 : Rule := ⟨"0d49b7259674_29", .criminal, "构成犯罪的"⟩
theorem rule_0d49b7259674_29 (x : Evidence) :
    review check_0d49b7259674_29 x = .criminal ↔ supported check_0d49b7259674_29 x :=
  supported_iff check_0d49b7259674_29 x
example : tests check_0d49b7259674_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d49b7259674_30 : Rule := ⟨"0d49b7259674_30", .criminal, "构成犯罪的"⟩
theorem rule_0d49b7259674_30 (x : Evidence) :
    review check_0d49b7259674_30 x = .criminal ↔ supported check_0d49b7259674_30 x :=
  supported_iff check_0d49b7259674_30 x
example : tests check_0d49b7259674_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d49b7259674_31 : Rule := ⟨"0d49b7259674_31", .criminal, "构成犯罪的"⟩
theorem rule_0d49b7259674_31 (x : Evidence) :
    review check_0d49b7259674_31 x = .criminal ↔ supported check_0d49b7259674_31 x :=
  supported_iff check_0d49b7259674_31 x
example : tests check_0d49b7259674_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_480b70ef33e5_63 : Rule := ⟨"480b70ef33e5_63", .criminal, "构成犯罪的"⟩
theorem rule_480b70ef33e5_63 (x : Evidence) :
    review check_480b70ef33e5_63 x = .criminal ↔ supported check_480b70ef33e5_63 x :=
  supported_iff check_480b70ef33e5_63 x
example : tests check_480b70ef33e5_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d60bbb56fa37_48 : Rule := ⟨"d60bbb56fa37_48", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d60bbb56fa37_48 (x : Evidence) :
    review check_d60bbb56fa37_48 x = .follow ↔ supported check_d60bbb56fa37_48 x :=
  supported_iff check_d60bbb56fa37_48 x
example : tests check_d60bbb56fa37_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d60bbb56fa37_55 : Rule := ⟨"d60bbb56fa37_55", .criminal, "构成犯罪的"⟩
theorem rule_d60bbb56fa37_55 (x : Evidence) :
    review check_d60bbb56fa37_55 x = .criminal ↔ supported check_d60bbb56fa37_55 x :=
  supported_iff check_d60bbb56fa37_55 x
example : tests check_d60bbb56fa37_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d60bbb56fa37_56 : Rule := ⟨"d60bbb56fa37_56", .criminal, "构成犯罪的"⟩
theorem rule_d60bbb56fa37_56 (x : Evidence) :
    review check_d60bbb56fa37_56 x = .criminal ↔ supported check_d60bbb56fa37_56 x :=
  supported_iff check_d60bbb56fa37_56 x
example : tests check_d60bbb56fa37_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d9ddf058f06_26 : Rule := ⟨"7d9ddf058f06_26", .criminal, "构成犯罪的"⟩
theorem rule_7d9ddf058f06_26 (x : Evidence) :
    review check_7d9ddf058f06_26 x = .criminal ↔ supported check_7d9ddf058f06_26 x :=
  supported_iff check_7d9ddf058f06_26 x
example : tests check_7d9ddf058f06_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f2cb1e6fbf80_24 : Rule := ⟨"f2cb1e6fbf80_24", .judicial, "构成犯罪的"⟩
theorem rule_f2cb1e6fbf80_24 (x : Evidence) :
    review check_f2cb1e6fbf80_24 x = .judicial ↔ supported check_f2cb1e6fbf80_24 x :=
  supported_iff check_f2cb1e6fbf80_24 x
example : tests check_f2cb1e6fbf80_24 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第三十四条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e3ad5a99602b_34 : Rule := ⟨"e3ad5a99602b_34", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e3ad5a99602b_34 (x : Evidence) :
    review check_e3ad5a99602b_34 x = .follow ↔ supported check_e3ad5a99602b_34 x :=
  supported_iff check_e3ad5a99602b_34 x
example : tests check_e3ad5a99602b_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第五十条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_19c266686d9d_50 : Rule := ⟨"19c266686d9d_50", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_19c266686d9d_50 (x : Evidence) :
    review check_19c266686d9d_50 x = .follow ↔ supported check_19c266686d9d_50 x :=
  supported_iff check_19c266686d9d_50 x
example : tests check_19c266686d9d_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_993539fdd7ec_58 : Rule := ⟨"993539fdd7ec_58", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_993539fdd7ec_58 (x : Evidence) :
    review check_993539fdd7ec_58 x = .follow ↔ supported check_993539fdd7ec_58 x :=
  supported_iff check_993539fdd7ec_58 x
example : tests check_993539fdd7ec_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8714938a5e45_50 : Rule := ⟨"8714938a5e45_50", .criminal, "构成犯罪的"⟩
theorem rule_8714938a5e45_50 (x : Evidence) :
    review check_8714938a5e45_50 x = .criminal ↔ supported check_8714938a5e45_50 x :=
  supported_iff check_8714938a5e45_50 x
example : tests check_8714938a5e45_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7f80dd1bf002_27 : Rule := ⟨"7f80dd1bf002_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7f80dd1bf002_27 (x : Evidence) :
    review check_7f80dd1bf002_27 x = .follow ↔ supported check_7f80dd1bf002_27 x :=
  supported_iff check_7f80dd1bf002_27 x
example : tests check_7f80dd1bf002_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
