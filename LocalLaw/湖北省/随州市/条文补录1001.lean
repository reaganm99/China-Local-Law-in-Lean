import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f9e3262f5df_49 : Rule := ⟨"9f9e3262f5df_49", .criminal, "构成犯罪的"⟩
theorem rule_9f9e3262f5df_49 (x : Evidence) :
    review check_9f9e3262f5df_49 x = .criminal ↔ supported check_9f9e3262f5df_49 x :=
  supported_iff check_9f9e3262f5df_49 x
example : tests check_9f9e3262f5df_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c8f83b0b965_37 : Rule := ⟨"9c8f83b0b965_37", .criminal, "构成犯罪的"⟩
theorem rule_9c8f83b0b965_37 (x : Evidence) :
    review check_9c8f83b0b965_37 x = .criminal ↔ supported check_9c8f83b0b965_37 x :=
  supported_iff check_9c8f83b0b965_37 x
example : tests check_9c8f83b0b965_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c530c4d65959_26 : Rule := ⟨"c530c4d65959_26", .criminal, "构成犯罪的"⟩
theorem rule_c530c4d65959_26 (x : Evidence) :
    review check_c530c4d65959_26 x = .criminal ↔ supported check_c530c4d65959_26 x :=
  supported_iff check_c530c4d65959_26 x
example : tests check_c530c4d65959_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c530c4d65959_27 : Rule := ⟨"c530c4d65959_27", .criminal, "构成犯罪的"⟩
theorem rule_c530c4d65959_27 (x : Evidence) :
    review check_c530c4d65959_27 x = .criminal ↔ supported check_c530c4d65959_27 x :=
  supported_iff check_c530c4d65959_27 x
example : tests check_c530c4d65959_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2700e951775a_27 : Rule := ⟨"2700e951775a_27", .criminal, "构成犯罪的"⟩
theorem rule_2700e951775a_27 (x : Evidence) :
    review check_2700e951775a_27 x = .criminal ↔ supported check_2700e951775a_27 x :=
  supported_iff check_2700e951775a_27 x
example : tests check_2700e951775a_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_3f37228aeffc_14 : Rule := ⟨"3f37228aeffc_14", .criminal, "构成犯罪的"⟩
theorem rule_3f37228aeffc_14 (x : Evidence) :
    review check_3f37228aeffc_14 x = .criminal ↔ supported check_3f37228aeffc_14 x :=
  supported_iff check_3f37228aeffc_14 x
example : tests check_3f37228aeffc_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df40b98d88bb_52 : Rule := ⟨"df40b98d88bb_52", .criminal, "构成犯罪的"⟩
theorem rule_df40b98d88bb_52 (x : Evidence) :
    review check_df40b98d88bb_52 x = .criminal ↔ supported check_df40b98d88bb_52 x :=
  supported_iff check_df40b98d88bb_52 x
example : tests check_df40b98d88bb_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33408a3b4faf_42 : Rule := ⟨"33408a3b4faf_42", .criminal, "构成犯罪的"⟩
theorem rule_33408a3b4faf_42 (x : Evidence) :
    review check_33408a3b4faf_42 x = .criminal ↔ supported check_33408a3b4faf_42 x :=
  supported_iff check_33408a3b4faf_42 x
example : tests check_33408a3b4faf_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fa10b9555eb_26 : Rule := ⟨"8fa10b9555eb_26", .criminal, "构成犯罪的"⟩
theorem rule_8fa10b9555eb_26 (x : Evidence) :
    review check_8fa10b9555eb_26 x = .criminal ↔ supported check_8fa10b9555eb_26 x :=
  supported_iff check_8fa10b9555eb_26 x
example : tests check_8fa10b9555eb_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_daadd49ada24_35 : Rule := ⟨"daadd49ada24_35", .criminal, "构成犯罪的"⟩
theorem rule_daadd49ada24_35 (x : Evidence) :
    review check_daadd49ada24_35 x = .criminal ↔ supported check_daadd49ada24_35 x :=
  supported_iff check_daadd49ada24_35 x
example : tests check_daadd49ada24_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb02ac69ccf7_39 : Rule := ⟨"fb02ac69ccf7_39", .criminal, "构成犯罪的"⟩
theorem rule_fb02ac69ccf7_39 (x : Evidence) :
    review check_fb02ac69ccf7_39 x = .criminal ↔ supported check_fb02ac69ccf7_39 x :=
  supported_iff check_fb02ac69ccf7_39 x
example : tests check_fb02ac69ccf7_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36ecfb962fd3_25 : Rule := ⟨"36ecfb962fd3_25", .criminal, "构成犯罪的"⟩
theorem rule_36ecfb962fd3_25 (x : Evidence) :
    review check_36ecfb962fd3_25 x = .criminal ↔ supported check_36ecfb962fd3_25 x :=
  supported_iff check_36ecfb962fd3_25 x
example : tests check_36ecfb962fd3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
