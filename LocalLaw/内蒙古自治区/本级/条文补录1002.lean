import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2076cf565ee9_49 : Rule := ⟨"2076cf565ee9_49", .criminal, "构成犯罪的"⟩
theorem rule_2076cf565ee9_49 (x : Evidence) :
    review check_2076cf565ee9_49 x = .criminal ↔ supported check_2076cf565ee9_49 x :=
  supported_iff check_2076cf565ee9_49 x
example : tests check_2076cf565ee9_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d1d29bf5950_45 : Rule := ⟨"2d1d29bf5950_45", .criminal, "构成犯罪的"⟩
theorem rule_2d1d29bf5950_45 (x : Evidence) :
    review check_2d1d29bf5950_45 x = .criminal ↔ supported check_2d1d29bf5950_45 x :=
  supported_iff check_2d1d29bf5950_45 x
example : tests check_2d1d29bf5950_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dab818efd14d_43 : Rule := ⟨"dab818efd14d_43", .criminal, "构成犯罪的"⟩
theorem rule_dab818efd14d_43 (x : Evidence) :
    review check_dab818efd14d_43 x = .criminal ↔ supported check_dab818efd14d_43 x :=
  supported_iff check_dab818efd14d_43 x
example : tests check_dab818efd14d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2c2f9f0e4c1_21 : Rule := ⟨"e2c2f9f0e4c1_21", .criminal, "构成犯罪的"⟩
theorem rule_e2c2f9f0e4c1_21 (x : Evidence) :
    review check_e2c2f9f0e4c1_21 x = .criminal ↔ supported check_e2c2f9f0e4c1_21 x :=
  supported_iff check_e2c2f9f0e4c1_21 x
example : tests check_e2c2f9f0e4c1_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2c2f9f0e4c1_26 : Rule := ⟨"e2c2f9f0e4c1_26", .criminal, "构成犯罪的"⟩
theorem rule_e2c2f9f0e4c1_26 (x : Evidence) :
    review check_e2c2f9f0e4c1_26 x = .criminal ↔ supported check_e2c2f9f0e4c1_26 x :=
  supported_iff check_e2c2f9f0e4c1_26 x
example : tests check_e2c2f9f0e4c1_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c1b0e5c5225_55 : Rule := ⟨"0c1b0e5c5225_55", .criminal, "构成犯罪的"⟩
theorem rule_0c1b0e5c5225_55 (x : Evidence) :
    review check_0c1b0e5c5225_55 x = .criminal ↔ supported check_0c1b0e5c5225_55 x :=
  supported_iff check_0c1b0e5c5225_55 x
example : tests check_0c1b0e5c5225_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8d78feeb680_36 : Rule := ⟨"c8d78feeb680_36", .criminal, "构成犯罪的"⟩
theorem rule_c8d78feeb680_36 (x : Evidence) :
    review check_c8d78feeb680_36 x = .criminal ↔ supported check_c8d78feeb680_36 x :=
  supported_iff check_c8d78feeb680_36 x
example : tests check_c8d78feeb680_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e52f676acb8_59 : Rule := ⟨"3e52f676acb8_59", .criminal, "构成犯罪的"⟩
theorem rule_3e52f676acb8_59 (x : Evidence) :
    review check_3e52f676acb8_59 x = .criminal ↔ supported check_3e52f676acb8_59 x :=
  supported_iff check_3e52f676acb8_59 x
example : tests check_3e52f676acb8_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第五十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25dcaf5699e7_53 : Rule := ⟨"25dcaf5699e7_53", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_25dcaf5699e7_53 (x : Evidence) :
    review check_25dcaf5699e7_53 x = .criminal ↔ supported check_25dcaf5699e7_53 x :=
  supported_iff check_25dcaf5699e7_53 x
example : tests check_25dcaf5699e7_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
