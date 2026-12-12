import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a0cacbf064b_29 : Rule := ⟨"5a0cacbf064b_29", .criminal, "构成犯罪的"⟩
theorem rule_5a0cacbf064b_29 (x : Evidence) :
    review check_5a0cacbf064b_29 x = .criminal ↔ supported check_5a0cacbf064b_29 x :=
  supported_iff check_5a0cacbf064b_29 x
example : tests check_5a0cacbf064b_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2f4a81e183ee_38 : Rule := ⟨"2f4a81e183ee_38", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_2f4a81e183ee_38 (x : Evidence) :
    review check_2f4a81e183ee_38 x = .follow ↔ supported check_2f4a81e183ee_38 x :=
  supported_iff check_2f4a81e183ee_38 x
example : tests check_2f4a81e183ee_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f4a81e183ee_39 : Rule := ⟨"2f4a81e183ee_39", .criminal, "构成犯罪的"⟩
theorem rule_2f4a81e183ee_39 (x : Evidence) :
    review check_2f4a81e183ee_39 x = .criminal ↔ supported check_2f4a81e183ee_39 x :=
  supported_iff check_2f4a81e183ee_39 x
example : tests check_2f4a81e183ee_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70b5883bd33c_53 : Rule := ⟨"70b5883bd33c_53", .criminal, "构成犯罪的"⟩
theorem rule_70b5883bd33c_53 (x : Evidence) :
    review check_70b5883bd33c_53 x = .criminal ↔ supported check_70b5883bd33c_53 x :=
  supported_iff check_70b5883bd33c_53 x
example : tests check_70b5883bd33c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_640436e9e365_36 : Rule := ⟨"640436e9e365_36", .criminal, "构成犯罪的"⟩
theorem rule_640436e9e365_36 (x : Evidence) :
    review check_640436e9e365_36 x = .criminal ↔ supported check_640436e9e365_36 x :=
  supported_iff check_640436e9e365_36 x
example : tests check_640436e9e365_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf855e6c3864_41 : Rule := ⟨"cf855e6c3864_41", .criminal, "构成犯罪的"⟩
theorem rule_cf855e6c3864_41 (x : Evidence) :
    review check_cf855e6c3864_41 x = .criminal ↔ supported check_cf855e6c3864_41 x :=
  supported_iff check_cf855e6c3864_41 x
example : tests check_cf855e6c3864_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf855e6c3864_49 : Rule := ⟨"cf855e6c3864_49", .criminal, "构成犯罪的"⟩
theorem rule_cf855e6c3864_49 (x : Evidence) :
    review check_cf855e6c3864_49 x = .criminal ↔ supported check_cf855e6c3864_49 x :=
  supported_iff check_cf855e6c3864_49 x
example : tests check_cf855e6c3864_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cf855e6c3864_50 : Rule := ⟨"cf855e6c3864_50", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_cf855e6c3864_50 (x : Evidence) :
    review check_cf855e6c3864_50 x = .follow ↔ supported check_cf855e6c3864_50 x :=
  supported_iff check_cf855e6c3864_50 x
example : tests check_cf855e6c3864_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50a9c0b106b1_40 : Rule := ⟨"50a9c0b106b1_40", .criminal, "构成犯罪的"⟩
theorem rule_50a9c0b106b1_40 (x : Evidence) :
    review check_50a9c0b106b1_40 x = .criminal ↔ supported check_50a9c0b106b1_40 x :=
  supported_iff check_50a9c0b106b1_40 x
example : tests check_50a9c0b106b1_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_376494846322_71 : Rule := ⟨"376494846322_71", .criminal, "构成犯罪的"⟩
theorem rule_376494846322_71 (x : Evidence) :
    review check_376494846322_71 x = .criminal ↔ supported check_376494846322_71 x :=
  supported_iff check_376494846322_71 x
example : tests check_376494846322_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
