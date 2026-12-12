import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be6abbd573cf_35 : Rule := ⟨"be6abbd573cf_35", .criminal, "构成犯罪的"⟩
theorem rule_be6abbd573cf_35 (x : Evidence) :
    review check_be6abbd573cf_35 x = .criminal ↔ supported check_be6abbd573cf_35 x :=
  supported_iff check_be6abbd573cf_35 x
example : tests check_be6abbd573cf_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be6abbd573cf_38 : Rule := ⟨"be6abbd573cf_38", .criminal, "构成犯罪的"⟩
theorem rule_be6abbd573cf_38 (x : Evidence) :
    review check_be6abbd573cf_38 x = .criminal ↔ supported check_be6abbd573cf_38 x :=
  supported_iff check_be6abbd573cf_38 x
example : tests check_be6abbd573cf_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_e7e4a3396f0b_32 : Rule := ⟨"e7e4a3396f0b_32", .regulations, "违反本条例规定的行为，法律、法规有规定的"⟩
theorem rule_e7e4a3396f0b_32 (x : Evidence) :
    review check_e7e4a3396f0b_32 x = .follow ↔ supported check_e7e4a3396f0b_32 x :=
  supported_iff check_e7e4a3396f0b_32 x
example : tests check_e7e4a3396f0b_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7e4a3396f0b_39 : Rule := ⟨"e7e4a3396f0b_39", .criminal, "构成犯罪的"⟩
theorem rule_e7e4a3396f0b_39 (x : Evidence) :
    review check_e7e4a3396f0b_39 x = .criminal ↔ supported check_e7e4a3396f0b_39 x :=
  supported_iff check_e7e4a3396f0b_39 x
example : tests check_e7e4a3396f0b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_7050ce6b1e91_28 : Rule := ⟨"7050ce6b1e91_28", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_7050ce6b1e91_28 (x : Evidence) :
    review check_7050ce6b1e91_28 x = .follow ↔ supported check_7050ce6b1e91_28 x :=
  supported_iff check_7050ce6b1e91_28 x
example : tests check_7050ce6b1e91_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7050ce6b1e91_33 : Rule := ⟨"7050ce6b1e91_33", .criminal, "构成犯罪的"⟩
theorem rule_7050ce6b1e91_33 (x : Evidence) :
    review check_7050ce6b1e91_33 x = .criminal ↔ supported check_7050ce6b1e91_33 x :=
  supported_iff check_7050ce6b1e91_33 x
example : tests check_7050ce6b1e91_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de46115e1705_41 : Rule := ⟨"de46115e1705_41", .criminal, "构成犯罪的"⟩
theorem rule_de46115e1705_41 (x : Evidence) :
    review check_de46115e1705_41 x = .criminal ↔ supported check_de46115e1705_41 x :=
  supported_iff check_de46115e1705_41 x
example : tests check_de46115e1705_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第四十八条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_eec162da5149_48 : Rule := ⟨"eec162da5149_48", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_eec162da5149_48 (x : Evidence) :
    review check_eec162da5149_48 x = .follow ↔ supported check_eec162da5149_48 x :=
  supported_iff check_eec162da5149_48 x
example : tests check_eec162da5149_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eec162da5149_52 : Rule := ⟨"eec162da5149_52", .criminal, "构成犯罪的"⟩
theorem rule_eec162da5149_52 (x : Evidence) :
    review check_eec162da5149_52 x = .criminal ↔ supported check_eec162da5149_52 x :=
  supported_iff check_eec162da5149_52 x
example : tests check_eec162da5149_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf7f1cc76ff7_34 : Rule := ⟨"cf7f1cc76ff7_34", .criminal, "构成犯罪的"⟩
theorem rule_cf7f1cc76ff7_34 (x : Evidence) :
    review check_cf7f1cc76ff7_34 x = .criminal ↔ supported check_cf7f1cc76ff7_34 x :=
  supported_iff check_cf7f1cc76ff7_34 x
example : tests check_cf7f1cc76ff7_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_158a42322335_35 : Rule := ⟨"158a42322335_35", .criminal, "构成犯罪的"⟩
theorem rule_158a42322335_35 (x : Evidence) :
    review check_158a42322335_35 x = .criminal ↔ supported check_158a42322335_35 x :=
  supported_iff check_158a42322335_35 x
example : tests check_158a42322335_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da85bf6c716e_45 : Rule := ⟨"da85bf6c716e_45", .criminal, "构成犯罪的"⟩
theorem rule_da85bf6c716e_45 (x : Evidence) :
    review check_da85bf6c716e_45 x = .criminal ↔ supported check_da85bf6c716e_45 x :=
  supported_iff check_da85bf6c716e_45 x
example : tests check_da85bf6c716e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《荆州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de020c3de45f_22 : Rule := ⟨"de020c3de45f_22", .criminal, "构成犯罪的"⟩
theorem rule_de020c3de45f_22 (x : Evidence) :
    review check_de020c3de45f_22 x = .criminal ↔ supported check_de020c3de45f_22 x :=
  supported_iff check_de020c3de45f_22 x
example : tests check_de020c3de45f_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
