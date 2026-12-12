import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac4e1145cbad_43 : Rule := ⟨"ac4e1145cbad_43", .criminal, "构成犯罪的"⟩
theorem rule_ac4e1145cbad_43 (x : Evidence) :
    review check_ac4e1145cbad_43 x = .criminal ↔ supported check_ac4e1145cbad_43 x :=
  supported_iff check_ac4e1145cbad_43 x
example : tests check_ac4e1145cbad_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d02ce5c07da_22 : Rule := ⟨"7d02ce5c07da_22", .criminal, "构成犯罪的"⟩
theorem rule_7d02ce5c07da_22 (x : Evidence) :
    review check_7d02ce5c07da_22 x = .criminal ↔ supported check_7d02ce5c07da_22 x :=
  supported_iff check_7d02ce5c07da_22 x
example : tests check_7d02ce5c07da_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06aadd6bd363_30 : Rule := ⟨"06aadd6bd363_30", .criminal, "构成犯罪的"⟩
theorem rule_06aadd6bd363_30 (x : Evidence) :
    review check_06aadd6bd363_30 x = .criminal ↔ supported check_06aadd6bd363_30 x :=
  supported_iff check_06aadd6bd363_30 x
example : tests check_06aadd6bd363_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f8ef39a9961_28 : Rule := ⟨"7f8ef39a9961_28", .criminal, "构成犯罪的"⟩
theorem rule_7f8ef39a9961_28 (x : Evidence) :
    review check_7f8ef39a9961_28 x = .criminal ↔ supported check_7f8ef39a9961_28 x :=
  supported_iff check_7f8ef39a9961_28 x
example : tests check_7f8ef39a9961_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b688ea95188a_34 : Rule := ⟨"b688ea95188a_34", .criminal, "构成犯罪的"⟩
theorem rule_b688ea95188a_34 (x : Evidence) :
    review check_b688ea95188a_34 x = .criminal ↔ supported check_b688ea95188a_34 x :=
  supported_iff check_b688ea95188a_34 x
example : tests check_b688ea95188a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第五十九条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_ba0116bd5c90_59 : Rule := ⟨"ba0116bd5c90_59", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_ba0116bd5c90_59 (x : Evidence) :
    review check_ba0116bd5c90_59 x = .follow ↔ supported check_ba0116bd5c90_59 x :=
  supported_iff check_ba0116bd5c90_59 x
example : tests check_ba0116bd5c90_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba0116bd5c90_67 : Rule := ⟨"ba0116bd5c90_67", .criminal, "构成犯罪的"⟩
theorem rule_ba0116bd5c90_67 (x : Evidence) :
    review check_ba0116bd5c90_67 x = .criminal ↔ supported check_ba0116bd5c90_67 x :=
  supported_iff check_ba0116bd5c90_67 x
example : tests check_ba0116bd5c90_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fc121543f21_27 : Rule := ⟨"4fc121543f21_27", .criminal, "构成犯罪的"⟩
theorem rule_4fc121543f21_27 (x : Evidence) :
    review check_4fc121543f21_27 x = .criminal ↔ supported check_4fc121543f21_27 x :=
  supported_iff check_4fc121543f21_27 x
example : tests check_4fc121543f21_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_855748727ad2_44 : Rule := ⟨"855748727ad2_44", .criminal, "构成犯罪的"⟩
theorem rule_855748727ad2_44 (x : Evidence) :
    review check_855748727ad2_44 x = .criminal ↔ supported check_855748727ad2_44 x :=
  supported_iff check_855748727ad2_44 x
example : tests check_855748727ad2_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
