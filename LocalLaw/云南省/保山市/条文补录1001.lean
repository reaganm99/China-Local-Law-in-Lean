import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a71f237d9f2d_44 : Rule := ⟨"a71f237d9f2d_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a71f237d9f2d_44 (x : Evidence) :
    review check_a71f237d9f2d_44 x = .follow ↔ supported check_a71f237d9f2d_44 x :=
  supported_iff check_a71f237d9f2d_44 x
example : tests check_a71f237d9f2d_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a71f237d9f2d_45 : Rule := ⟨"a71f237d9f2d_45", .criminal, "构成犯罪的"⟩
theorem rule_a71f237d9f2d_45 (x : Evidence) :
    review check_a71f237d9f2d_45 x = .criminal ↔ supported check_a71f237d9f2d_45 x :=
  supported_iff check_a71f237d9f2d_45 x
example : tests check_a71f237d9f2d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a71f237d9f2d_46 : Rule := ⟨"a71f237d9f2d_46", .criminal, "构成犯罪的"⟩
theorem rule_a71f237d9f2d_46 (x : Evidence) :
    review check_a71f237d9f2d_46 x = .criminal ↔ supported check_a71f237d9f2d_46 x :=
  supported_iff check_a71f237d9f2d_46 x
example : tests check_a71f237d9f2d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_28c0b26859f3_30 : Rule := ⟨"28c0b26859f3_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_28c0b26859f3_30 (x : Evidence) :
    review check_28c0b26859f3_30 x = .follow ↔ supported check_28c0b26859f3_30 x :=
  supported_iff check_28c0b26859f3_30 x
example : tests check_28c0b26859f3_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d7c4982696b7_37 : Rule := ⟨"d7c4982696b7_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d7c4982696b7_37 (x : Evidence) :
    review check_d7c4982696b7_37 x = .follow ↔ supported check_d7c4982696b7_37 x :=
  supported_iff check_d7c4982696b7_37 x
example : tests check_d7c4982696b7_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_98ccfe2faed2_32 : Rule := ⟨"98ccfe2faed2_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_98ccfe2faed2_32 (x : Evidence) :
    review check_98ccfe2faed2_32 x = .follow ↔ supported check_98ccfe2faed2_32 x :=
  supported_iff check_98ccfe2faed2_32 x
example : tests check_98ccfe2faed2_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43f55ebdc6cc_18 : Rule := ⟨"43f55ebdc6cc_18", .criminal, "构成犯罪的"⟩
theorem rule_43f55ebdc6cc_18 (x : Evidence) :
    review check_43f55ebdc6cc_18 x = .criminal ↔ supported check_43f55ebdc6cc_18 x :=
  supported_iff check_43f55ebdc6cc_18 x
example : tests check_43f55ebdc6cc_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_43f55ebdc6cc_19 : Rule := ⟨"43f55ebdc6cc_19", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_43f55ebdc6cc_19 (x : Evidence) :
    review check_43f55ebdc6cc_19 x = .follow ↔ supported check_43f55ebdc6cc_19 x :=
  supported_iff check_43f55ebdc6cc_19 x
example : tests check_43f55ebdc6cc_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
