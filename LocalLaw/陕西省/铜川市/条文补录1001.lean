import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2ddba0326f9_15 : Rule := ⟨"f2ddba0326f9_15", .criminal, "构成犯罪的"⟩
theorem rule_f2ddba0326f9_15 (x : Evidence) :
    review check_f2ddba0326f9_15 x = .criminal ↔ supported check_f2ddba0326f9_15 x :=
  supported_iff check_f2ddba0326f9_15 x
example : tests check_f2ddba0326f9_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ce4053916b3_18 : Rule := ⟨"2ce4053916b3_18", .criminal, "构成犯罪的"⟩
theorem rule_2ce4053916b3_18 (x : Evidence) :
    review check_2ce4053916b3_18 x = .criminal ↔ supported check_2ce4053916b3_18 x :=
  supported_iff check_2ce4053916b3_18 x
example : tests check_2ce4053916b3_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_08fe3243240e_30 : Rule := ⟨"08fe3243240e_30", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_08fe3243240e_30 (x : Evidence) :
    review check_08fe3243240e_30 x = .follow ↔ supported check_08fe3243240e_30 x :=
  supported_iff check_08fe3243240e_30 x
example : tests check_08fe3243240e_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_f20c5e627f87_40 : Rule := ⟨"f20c5e627f87_40", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_f20c5e627f87_40 (x : Evidence) :
    review check_f20c5e627f87_40 x = .follow ↔ supported check_f20c5e627f87_40 x :=
  supported_iff check_f20c5e627f87_40 x
example : tests check_f20c5e627f87_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a8855950f0cf_36 : Rule := ⟨"a8855950f0cf_36", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a8855950f0cf_36 (x : Evidence) :
    review check_a8855950f0cf_36 x = .follow ↔ supported check_a8855950f0cf_36 x :=
  supported_iff check_a8855950f0cf_36 x
example : tests check_a8855950f0cf_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8855950f0cf_39 : Rule := ⟨"a8855950f0cf_39", .criminal, "构成犯罪的"⟩
theorem rule_a8855950f0cf_39 (x : Evidence) :
    review check_a8855950f0cf_39 x = .criminal ↔ supported check_a8855950f0cf_39 x :=
  supported_iff check_a8855950f0cf_39 x
example : tests check_a8855950f0cf_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68bf4bd9a833_24 : Rule := ⟨"68bf4bd9a833_24", .criminal, "构成犯罪的"⟩
theorem rule_68bf4bd9a833_24 (x : Evidence) :
    review check_68bf4bd9a833_24 x = .criminal ↔ supported check_68bf4bd9a833_24 x :=
  supported_iff check_68bf4bd9a833_24 x
example : tests check_68bf4bd9a833_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b59817a509b_37 : Rule := ⟨"0b59817a509b_37", .criminal, "构成犯罪的"⟩
theorem rule_0b59817a509b_37 (x : Evidence) :
    review check_0b59817a509b_37 x = .criminal ↔ supported check_0b59817a509b_37 x :=
  supported_iff check_0b59817a509b_37 x
example : tests check_0b59817a509b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0b59817a509b_38 : Rule := ⟨"0b59817a509b_38", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_0b59817a509b_38 (x : Evidence) :
    review check_0b59817a509b_38 x = .follow ↔ supported check_0b59817a509b_38 x :=
  supported_iff check_0b59817a509b_38 x
example : tests check_0b59817a509b_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cbd50ff406f_16 : Rule := ⟨"7cbd50ff406f_16", .criminal, "构成犯罪的"⟩
theorem rule_7cbd50ff406f_16 (x : Evidence) :
    review check_7cbd50ff406f_16 x = .criminal ↔ supported check_7cbd50ff406f_16 x :=
  supported_iff check_7cbd50ff406f_16 x
example : tests check_7cbd50ff406f_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81a53972a5c9_25 : Rule := ⟨"81a53972a5c9_25", .criminal, "构成犯罪的"⟩
theorem rule_81a53972a5c9_25 (x : Evidence) :
    review check_81a53972a5c9_25 x = .criminal ↔ supported check_81a53972a5c9_25 x :=
  supported_iff check_81a53972a5c9_25 x
example : tests check_81a53972a5c9_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
