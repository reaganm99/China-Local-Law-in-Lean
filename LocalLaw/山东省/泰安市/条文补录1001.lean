import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_baf467034e26_51 : Rule := ⟨"baf467034e26_51", .criminal, "构成犯罪的"⟩
theorem rule_baf467034e26_51 (x : Evidence) :
    review check_baf467034e26_51 x = .criminal ↔ supported check_baf467034e26_51 x :=
  supported_iff check_baf467034e26_51 x
example : tests check_baf467034e26_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7604100afbcc_38 : Rule := ⟨"7604100afbcc_38", .criminal, "构成犯罪的"⟩
theorem rule_7604100afbcc_38 (x : Evidence) :
    review check_7604100afbcc_38 x = .criminal ↔ supported check_7604100afbcc_38 x :=
  supported_iff check_7604100afbcc_38 x
example : tests check_7604100afbcc_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c99f1a381330_38 : Rule := ⟨"c99f1a381330_38", .criminal, "构成犯罪的"⟩
theorem rule_c99f1a381330_38 (x : Evidence) :
    review check_c99f1a381330_38 x = .criminal ↔ supported check_c99f1a381330_38 x :=
  supported_iff check_c99f1a381330_38 x
example : tests check_c99f1a381330_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2c5ca888163_41 : Rule := ⟨"b2c5ca888163_41", .criminal, "构成犯罪的"⟩
theorem rule_b2c5ca888163_41 (x : Evidence) :
    review check_b2c5ca888163_41 x = .criminal ↔ supported check_b2c5ca888163_41 x :=
  supported_iff check_b2c5ca888163_41 x
example : tests check_b2c5ca888163_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2c5ca888163_42 : Rule := ⟨"b2c5ca888163_42", .criminal, "构成犯罪的"⟩
theorem rule_b2c5ca888163_42 (x : Evidence) :
    review check_b2c5ca888163_42 x = .criminal ↔ supported check_b2c5ca888163_42 x :=
  supported_iff check_b2c5ca888163_42 x
example : tests check_b2c5ca888163_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e8a7e200f7a_38 : Rule := ⟨"0e8a7e200f7a_38", .criminal, "构成犯罪的"⟩
theorem rule_0e8a7e200f7a_38 (x : Evidence) :
    review check_0e8a7e200f7a_38 x = .criminal ↔ supported check_0e8a7e200f7a_38 x :=
  supported_iff check_0e8a7e200f7a_38 x
example : tests check_0e8a7e200f7a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99aad82d84eb_31 : Rule := ⟨"99aad82d84eb_31", .criminal, "构成犯罪的"⟩
theorem rule_99aad82d84eb_31 (x : Evidence) :
    review check_99aad82d84eb_31 x = .criminal ↔ supported check_99aad82d84eb_31 x :=
  supported_iff check_99aad82d84eb_31 x
example : tests check_99aad82d84eb_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac8b46ac042b_34 : Rule := ⟨"ac8b46ac042b_34", .criminal, "构成犯罪的"⟩
theorem rule_ac8b46ac042b_34 (x : Evidence) :
    review check_ac8b46ac042b_34 x = .criminal ↔ supported check_ac8b46ac042b_34 x :=
  supported_iff check_ac8b46ac042b_34 x
example : tests check_ac8b46ac042b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_640fdb30557a_46 : Rule := ⟨"640fdb30557a_46", .criminal, "构成犯罪的"⟩
theorem rule_640fdb30557a_46 (x : Evidence) :
    review check_640fdb30557a_46 x = .criminal ↔ supported check_640fdb30557a_46 x :=
  supported_iff check_640fdb30557a_46 x
example : tests check_640fdb30557a_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_640fdb30557a_47 : Rule := ⟨"640fdb30557a_47", .criminal, "构成犯罪的"⟩
theorem rule_640fdb30557a_47 (x : Evidence) :
    review check_640fdb30557a_47 x = .criminal ↔ supported check_640fdb30557a_47 x :=
  supported_iff check_640fdb30557a_47 x
example : tests check_640fdb30557a_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95b86cd61084_39 : Rule := ⟨"95b86cd61084_39", .criminal, "构成犯罪的"⟩
theorem rule_95b86cd61084_39 (x : Evidence) :
    review check_95b86cd61084_39 x = .criminal ↔ supported check_95b86cd61084_39 x :=
  supported_iff check_95b86cd61084_39 x
example : tests check_95b86cd61084_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b547e52de0d2_47 : Rule := ⟨"b547e52de0d2_47", .criminal, "构成犯罪的"⟩
theorem rule_b547e52de0d2_47 (x : Evidence) :
    review check_b547e52de0d2_47 x = .criminal ↔ supported check_b547e52de0d2_47 x :=
  supported_iff check_b547e52de0d2_47 x
example : tests check_b547e52de0d2_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc68abffa4dd_26 : Rule := ⟨"cc68abffa4dd_26", .criminal, "构成犯罪的"⟩
theorem rule_cc68abffa4dd_26 (x : Evidence) :
    review check_cc68abffa4dd_26 x = .criminal ↔ supported check_cc68abffa4dd_26 x :=
  supported_iff check_cc68abffa4dd_26 x
example : tests check_cc68abffa4dd_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8210db2d647_19 : Rule := ⟨"c8210db2d647_19", .criminal, "构成犯罪的"⟩
theorem rule_c8210db2d647_19 (x : Evidence) :
    review check_c8210db2d647_19 x = .criminal ↔ supported check_c8210db2d647_19 x :=
  supported_iff check_c8210db2d647_19 x
example : tests check_c8210db2d647_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b36fc171dda_46 : Rule := ⟨"0b36fc171dda_46", .criminal, "构成犯罪的"⟩
theorem rule_0b36fc171dda_46 (x : Evidence) :
    review check_0b36fc171dda_46 x = .criminal ↔ supported check_0b36fc171dda_46 x :=
  supported_iff check_0b36fc171dda_46 x
example : tests check_0b36fc171dda_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
