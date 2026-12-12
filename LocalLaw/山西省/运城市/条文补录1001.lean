import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20af533136c1_31 : Rule := ⟨"20af533136c1_31", .criminal, "构成犯罪的"⟩
theorem rule_20af533136c1_31 (x : Evidence) :
    review check_20af533136c1_31 x = .criminal ↔ supported check_20af533136c1_31 x :=
  supported_iff check_20af533136c1_31 x
example : tests check_20af533136c1_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5a2842ebe55_18 : Rule := ⟨"a5a2842ebe55_18", .criminal, "构成犯罪的"⟩
theorem rule_a5a2842ebe55_18 (x : Evidence) :
    review check_a5a2842ebe55_18 x = .criminal ↔ supported check_a5a2842ebe55_18 x :=
  supported_iff check_a5a2842ebe55_18 x
example : tests check_a5a2842ebe55_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4ea228da7ef_21 : Rule := ⟨"e4ea228da7ef_21", .criminal, "构成犯罪的"⟩
theorem rule_e4ea228da7ef_21 (x : Evidence) :
    review check_e4ea228da7ef_21 x = .criminal ↔ supported check_e4ea228da7ef_21 x :=
  supported_iff check_e4ea228da7ef_21 x
example : tests check_e4ea228da7ef_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0896c1ab7523_30 : Rule := ⟨"0896c1ab7523_30", .criminal, "构成犯罪的"⟩
theorem rule_0896c1ab7523_30 (x : Evidence) :
    review check_0896c1ab7523_30 x = .criminal ↔ supported check_0896c1ab7523_30 x :=
  supported_iff check_0896c1ab7523_30 x
example : tests check_0896c1ab7523_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d04c33921bfa_33 : Rule := ⟨"d04c33921bfa_33", .criminal, "构成犯罪的"⟩
theorem rule_d04c33921bfa_33 (x : Evidence) :
    review check_d04c33921bfa_33 x = .criminal ↔ supported check_d04c33921bfa_33 x :=
  supported_iff check_d04c33921bfa_33 x
example : tests check_d04c33921bfa_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f236c8fc8fb0_26 : Rule := ⟨"f236c8fc8fb0_26", .criminal, "构成犯罪的"⟩
theorem rule_f236c8fc8fb0_26 (x : Evidence) :
    review check_f236c8fc8fb0_26 x = .criminal ↔ supported check_f236c8fc8fb0_26 x :=
  supported_iff check_f236c8fc8fb0_26 x
example : tests check_f236c8fc8fb0_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第二十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f236c8fc8fb0_27 : Rule := ⟨"f236c8fc8fb0_27", .regulations, "法律、法规另有规定的"⟩
theorem rule_f236c8fc8fb0_27 (x : Evidence) :
    review check_f236c8fc8fb0_27 x = .follow ↔ supported check_f236c8fc8fb0_27 x :=
  supported_iff check_f236c8fc8fb0_27 x
example : tests check_f236c8fc8fb0_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_731e89f3927c_27 : Rule := ⟨"731e89f3927c_27", .criminal, "构成犯罪的"⟩
theorem rule_731e89f3927c_27 (x : Evidence) :
    review check_731e89f3927c_27 x = .criminal ↔ supported check_731e89f3927c_27 x :=
  supported_iff check_731e89f3927c_27 x
example : tests check_731e89f3927c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f621893413e22
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91f42dcfaf89_25 : Rule := ⟨"91f42dcfaf89_25", .criminal, "构成犯罪的"⟩
theorem rule_91f42dcfaf89_25 (x : Evidence) :
    review check_91f42dcfaf89_25 x = .criminal ↔ supported check_91f42dcfaf89_25 x :=
  supported_iff check_91f42dcfaf89_25 x
example : tests check_91f42dcfaf89_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9e1b5bf1216a_33 : Rule := ⟨"9e1b5bf1216a_33", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_9e1b5bf1216a_33 (x : Evidence) :
    review check_9e1b5bf1216a_33 x = .follow ↔ supported check_9e1b5bf1216a_33 x :=
  supported_iff check_9e1b5bf1216a_33 x
example : tests check_9e1b5bf1216a_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2a646298fb4_37 : Rule := ⟨"d2a646298fb4_37", .criminal, "构成犯罪的"⟩
theorem rule_d2a646298fb4_37 (x : Evidence) :
    review check_d2a646298fb4_37 x = .criminal ↔ supported check_d2a646298fb4_37 x :=
  supported_iff check_d2a646298fb4_37 x
example : tests check_d2a646298fb4_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_06d3b005f081_51 : Rule := ⟨"06d3b005f081_51", .criminal, "构成犯罪的"⟩
theorem rule_06d3b005f081_51 (x : Evidence) :
    review check_06d3b005f081_51 x = .criminal ↔ supported check_06d3b005f081_51 x :=
  supported_iff check_06d3b005f081_51 x
example : tests check_06d3b005f081_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06d3b005f081_52 : Rule := ⟨"06d3b005f081_52", .criminal, "构成犯罪的"⟩
theorem rule_06d3b005f081_52 (x : Evidence) :
    review check_06d3b005f081_52 x = .criminal ↔ supported check_06d3b005f081_52 x :=
  supported_iff check_06d3b005f081_52 x
example : tests check_06d3b005f081_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市盐湖保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e761cd0c6ec_25 : Rule := ⟨"4e761cd0c6ec_25", .criminal, "构成犯罪的"⟩
theorem rule_4e761cd0c6ec_25 (x : Evidence) :
    review check_4e761cd0c6ec_25 x = .criminal ↔ supported check_4e761cd0c6ec_25 x :=
  supported_iff check_4e761cd0c6ec_25 x
example : tests check_4e761cd0c6ec_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66cb47dcb11d_33 : Rule := ⟨"66cb47dcb11d_33", .criminal, "构成犯罪的"⟩
theorem rule_66cb47dcb11d_33 (x : Evidence) :
    review check_66cb47dcb11d_33 x = .criminal ↔ supported check_66cb47dcb11d_33 x :=
  supported_iff check_66cb47dcb11d_33 x
example : tests check_66cb47dcb11d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
