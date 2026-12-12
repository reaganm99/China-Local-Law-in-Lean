import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_866070201625_30 : Rule := ⟨"866070201625_30", .criminal, "构成犯罪的"⟩
theorem rule_866070201625_30 (x : Evidence) :
    review check_866070201625_30 x = .criminal ↔ supported check_866070201625_30 x :=
  supported_iff check_866070201625_30 x
example : tests check_866070201625_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fab9b548bbe1_25 : Rule := ⟨"fab9b548bbe1_25", .criminal, "构成犯罪的"⟩
theorem rule_fab9b548bbe1_25 (x : Evidence) :
    review check_fab9b548bbe1_25 x = .criminal ↔ supported check_fab9b548bbe1_25 x :=
  supported_iff check_fab9b548bbe1_25 x
example : tests check_fab9b548bbe1_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68e3f826fcbd_40 : Rule := ⟨"68e3f826fcbd_40", .criminal, "构成犯罪的"⟩
theorem rule_68e3f826fcbd_40 (x : Evidence) :
    review check_68e3f826fcbd_40 x = .criminal ↔ supported check_68e3f826fcbd_40 x :=
  supported_iff check_68e3f826fcbd_40 x
example : tests check_68e3f826fcbd_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_833689853cc3_33 : Rule := ⟨"833689853cc3_33", .criminal, "构成犯罪的"⟩
theorem rule_833689853cc3_33 (x : Evidence) :
    review check_833689853cc3_33 x = .criminal ↔ supported check_833689853cc3_33 x :=
  supported_iff check_833689853cc3_33 x
example : tests check_833689853cc3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57375bba726f_25 : Rule := ⟨"57375bba726f_25", .criminal, "构成犯罪的"⟩
theorem rule_57375bba726f_25 (x : Evidence) :
    review check_57375bba726f_25 x = .criminal ↔ supported check_57375bba726f_25 x :=
  supported_iff check_57375bba726f_25 x
example : tests check_57375bba726f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ae9c336785c_35 : Rule := ⟨"8ae9c336785c_35", .criminal, "构成犯罪的"⟩
theorem rule_8ae9c336785c_35 (x : Evidence) :
    review check_8ae9c336785c_35 x = .criminal ↔ supported check_8ae9c336785c_35 x :=
  supported_iff check_8ae9c336785c_35 x
example : tests check_8ae9c336785c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57b87593fd10_47 : Rule := ⟨"57b87593fd10_47", .criminal, "构成犯罪的"⟩
theorem rule_57b87593fd10_47 (x : Evidence) :
    review check_57b87593fd10_47 x = .criminal ↔ supported check_57b87593fd10_47 x :=
  supported_iff check_57b87593fd10_47 x
example : tests check_57b87593fd10_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c19816269e7_19 : Rule := ⟨"1c19816269e7_19", .criminal, "构成犯罪的"⟩
theorem rule_1c19816269e7_19 (x : Evidence) :
    review check_1c19816269e7_19 x = .criminal ↔ supported check_1c19816269e7_19 x :=
  supported_iff check_1c19816269e7_19 x
example : tests check_1c19816269e7_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十六条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dd849316cd96_26 : Rule := ⟨"dd849316cd96_26", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_dd849316cd96_26 (x : Evidence) :
    review check_dd849316cd96_26 x = .follow ↔ supported check_dd849316cd96_26 x :=
  supported_iff check_dd849316cd96_26 x
example : tests check_dd849316cd96_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd849316cd96_35 : Rule := ⟨"dd849316cd96_35", .criminal, "构成犯罪的"⟩
theorem rule_dd849316cd96_35 (x : Evidence) :
    review check_dd849316cd96_35 x = .criminal ↔ supported check_dd849316cd96_35 x :=
  supported_iff check_dd849316cd96_35 x
example : tests check_dd849316cd96_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dc24a9dc065_31 : Rule := ⟨"9dc24a9dc065_31", .criminal, "构成犯罪的"⟩
theorem rule_9dc24a9dc065_31 (x : Evidence) :
    review check_9dc24a9dc065_31 x = .criminal ↔ supported check_9dc24a9dc065_31 x :=
  supported_iff check_9dc24a9dc065_31 x
example : tests check_9dc24a9dc065_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bd5ade0056f_28 : Rule := ⟨"3bd5ade0056f_28", .criminal, "构成犯罪的"⟩
theorem rule_3bd5ade0056f_28 (x : Evidence) :
    review check_3bd5ade0056f_28 x = .criminal ↔ supported check_3bd5ade0056f_28 x :=
  supported_iff check_3bd5ade0056f_28 x
example : tests check_3bd5ade0056f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d97717d95e4_39 : Rule := ⟨"8d97717d95e4_39", .criminal, "构成犯罪的"⟩
theorem rule_8d97717d95e4_39 (x : Evidence) :
    review check_8d97717d95e4_39 x = .criminal ↔ supported check_8d97717d95e4_39 x :=
  supported_iff check_8d97717d95e4_39 x
example : tests check_8d97717d95e4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9fe932e6b89_15 : Rule := ⟨"e9fe932e6b89_15", .criminal, "构成犯罪的"⟩
theorem rule_e9fe932e6b89_15 (x : Evidence) :
    review check_e9fe932e6b89_15 x = .criminal ↔ supported check_e9fe932e6b89_15 x :=
  supported_iff check_e9fe932e6b89_15 x
example : tests check_e9fe932e6b89_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0f77e9bab36_29 : Rule := ⟨"a0f77e9bab36_29", .criminal, "构成犯罪的"⟩
theorem rule_a0f77e9bab36_29 (x : Evidence) :
    review check_a0f77e9bab36_29 x = .criminal ↔ supported check_a0f77e9bab36_29 x :=
  supported_iff check_a0f77e9bab36_29 x
example : tests check_a0f77e9bab36_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec05bfbecb8b_24 : Rule := ⟨"ec05bfbecb8b_24", .criminal, "构成犯罪的"⟩
theorem rule_ec05bfbecb8b_24 (x : Evidence) :
    review check_ec05bfbecb8b_24 x = .criminal ↔ supported check_ec05bfbecb8b_24 x :=
  supported_iff check_ec05bfbecb8b_24 x
example : tests check_ec05bfbecb8b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第二十八条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ec05bfbecb8b_28 : Rule := ⟨"ec05bfbecb8b_28", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_ec05bfbecb8b_28 (x : Evidence) :
    review check_ec05bfbecb8b_28 x = .follow ↔ supported check_ec05bfbecb8b_28 x :=
  supported_iff check_ec05bfbecb8b_28 x
example : tests check_ec05bfbecb8b_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec05bfbecb8b_29 : Rule := ⟨"ec05bfbecb8b_29", .criminal, "构成犯罪的"⟩
theorem rule_ec05bfbecb8b_29 (x : Evidence) :
    review check_ec05bfbecb8b_29 x = .criminal ↔ supported check_ec05bfbecb8b_29 x :=
  supported_iff check_ec05bfbecb8b_29 x
example : tests check_ec05bfbecb8b_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
