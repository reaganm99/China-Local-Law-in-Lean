import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_71b5291fa827_27 : Rule := ⟨"71b5291fa827_27", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_71b5291fa827_27 (x : Evidence) :
    review check_71b5291fa827_27 x = .follow ↔ supported check_71b5291fa827_27 x :=
  supported_iff check_71b5291fa827_27 x
example : tests check_71b5291fa827_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_6aea984817b4_29 : Rule := ⟨"6aea984817b4_29", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_6aea984817b4_29 (x : Evidence) :
    review check_6aea984817b4_29 x = .follow ↔ supported check_6aea984817b4_29 x :=
  supported_iff check_6aea984817b4_29 x
example : tests check_6aea984817b4_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_3a4a2cfe2c46_49 : Rule := ⟨"3a4a2cfe2c46_49", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_3a4a2cfe2c46_49 (x : Evidence) :
    review check_3a4a2cfe2c46_49 x = .follow ↔ supported check_3a4a2cfe2c46_49 x :=
  supported_iff check_3a4a2cfe2c46_49 x
example : tests check_3a4a2cfe2c46_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_a25b383dc692_39 : Rule := ⟨"a25b383dc692_39", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a25b383dc692_39 (x : Evidence) :
    review check_a25b383dc692_39 x = .follow ↔ supported check_a25b383dc692_39 x :=
  supported_iff check_a25b383dc692_39 x
example : tests check_a25b383dc692_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1ee4ce11d046_25 : Rule := ⟨"1ee4ce11d046_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1ee4ce11d046_25 (x : Evidence) :
    review check_1ee4ce11d046_25 x = .follow ↔ supported check_1ee4ce11d046_25 x :=
  supported_iff check_1ee4ce11d046_25 x
example : tests check_1ee4ce11d046_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49cd2bc0ffd3_41 : Rule := ⟨"49cd2bc0ffd3_41", .criminal, "构成犯罪的"⟩
theorem rule_49cd2bc0ffd3_41 (x : Evidence) :
    review check_49cd2bc0ffd3_41 x = .criminal ↔ supported check_49cd2bc0ffd3_41 x :=
  supported_iff check_49cd2bc0ffd3_41 x
example : tests check_49cd2bc0ffd3_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49cd2bc0ffd3_42 : Rule := ⟨"49cd2bc0ffd3_42", .criminal, "构成犯罪的"⟩
theorem rule_49cd2bc0ffd3_42 (x : Evidence) :
    review check_49cd2bc0ffd3_42 x = .criminal ↔ supported check_49cd2bc0ffd3_42 x :=
  supported_iff check_49cd2bc0ffd3_42 x
example : tests check_49cd2bc0ffd3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce9b5e1b2b82_29 : Rule := ⟨"ce9b5e1b2b82_29", .criminal, "构成犯罪的"⟩
theorem rule_ce9b5e1b2b82_29 (x : Evidence) :
    review check_ce9b5e1b2b82_29 x = .criminal ↔ supported check_ce9b5e1b2b82_29 x :=
  supported_iff check_ce9b5e1b2b82_29 x
example : tests check_ce9b5e1b2b82_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad7f44e6dc70_38 : Rule := ⟨"ad7f44e6dc70_38", .criminal, "构成犯罪的"⟩
theorem rule_ad7f44e6dc70_38 (x : Evidence) :
    review check_ad7f44e6dc70_38 x = .criminal ↔ supported check_ad7f44e6dc70_38 x :=
  supported_iff check_ad7f44e6dc70_38 x
example : tests check_ad7f44e6dc70_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第三十二条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_1b32cbeff3d9_32 : Rule := ⟨"1b32cbeff3d9_32", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_1b32cbeff3d9_32 (x : Evidence) :
    review check_1b32cbeff3d9_32 x = .follow ↔ supported check_1b32cbeff3d9_32 x :=
  supported_iff check_1b32cbeff3d9_32 x
example : tests check_1b32cbeff3d9_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d8230d008d2_21 : Rule := ⟨"6d8230d008d2_21", .criminal, "构成犯罪的"⟩
theorem rule_6d8230d008d2_21 (x : Evidence) :
    review check_6d8230d008d2_21 x = .criminal ↔ supported check_6d8230d008d2_21 x :=
  supported_iff check_6d8230d008d2_21 x
example : tests check_6d8230d008d2_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a247c38206bb_40 : Rule := ⟨"a247c38206bb_40", .criminal, "构成犯罪的"⟩
theorem rule_a247c38206bb_40 (x : Evidence) :
    review check_a247c38206bb_40 x = .criminal ↔ supported check_a247c38206bb_40 x :=
  supported_iff check_a247c38206bb_40 x
example : tests check_a247c38206bb_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_c34574dd3030_21 : Rule := ⟨"c34574dd3030_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c34574dd3030_21 (x : Evidence) :
    review check_c34574dd3030_21 x = .follow ↔ supported check_c34574dd3030_21 x :=
  supported_iff check_c34574dd3030_21 x
example : tests check_c34574dd3030_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e5cfa2a25a7_20 : Rule := ⟨"3e5cfa2a25a7_20", .criminal, "构成犯罪的"⟩
theorem rule_3e5cfa2a25a7_20 (x : Evidence) :
    review check_3e5cfa2a25a7_20 x = .criminal ↔ supported check_3e5cfa2a25a7_20 x :=
  supported_iff check_3e5cfa2a25a7_20 x
example : tests check_3e5cfa2a25a7_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_3e5cfa2a25a7_21 : Rule := ⟨"3e5cfa2a25a7_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3e5cfa2a25a7_21 (x : Evidence) :
    review check_3e5cfa2a25a7_21 x = .follow ↔ supported check_3e5cfa2a25a7_21 x :=
  supported_iff check_3e5cfa2a25a7_21 x
example : tests check_3e5cfa2a25a7_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
