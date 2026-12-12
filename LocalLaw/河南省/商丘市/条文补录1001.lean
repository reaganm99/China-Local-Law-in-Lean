import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a385226236e7_44 : Rule := ⟨"a385226236e7_44", .criminal, "构成犯罪的"⟩
theorem rule_a385226236e7_44 (x : Evidence) :
    review check_a385226236e7_44 x = .criminal ↔ supported check_a385226236e7_44 x :=
  supported_iff check_a385226236e7_44 x
example : tests check_a385226236e7_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_66a9bb86ca12_35 : Rule := ⟨"66a9bb86ca12_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_66a9bb86ca12_35 (x : Evidence) :
    review check_66a9bb86ca12_35 x = .follow ↔ supported check_66a9bb86ca12_35 x :=
  supported_iff check_66a9bb86ca12_35 x
example : tests check_66a9bb86ca12_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc52aa856450_20 : Rule := ⟨"dc52aa856450_20", .criminal, "构成犯罪的"⟩
theorem rule_dc52aa856450_20 (x : Evidence) :
    review check_dc52aa856450_20 x = .criminal ↔ supported check_dc52aa856450_20 x :=
  supported_iff check_dc52aa856450_20 x
example : tests check_dc52aa856450_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dc52aa856450_21 : Rule := ⟨"dc52aa856450_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_dc52aa856450_21 (x : Evidence) :
    review check_dc52aa856450_21 x = .follow ↔ supported check_dc52aa856450_21 x :=
  supported_iff check_dc52aa856450_21 x
example : tests check_dc52aa856450_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fb1d9cc573bc_33 : Rule := ⟨"fb1d9cc573bc_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fb1d9cc573bc_33 (x : Evidence) :
    review check_fb1d9cc573bc_33 x = .follow ↔ supported check_fb1d9cc573bc_33 x :=
  supported_iff check_fb1d9cc573bc_33 x
example : tests check_fb1d9cc573bc_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_436f31576348_20 : Rule := ⟨"436f31576348_20", .criminal, "构成犯罪的"⟩
theorem rule_436f31576348_20 (x : Evidence) :
    review check_436f31576348_20 x = .criminal ↔ supported check_436f31576348_20 x :=
  supported_iff check_436f31576348_20 x
example : tests check_436f31576348_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec39fe8976c3_41 : Rule := ⟨"ec39fe8976c3_41", .criminal, "构成犯罪的"⟩
theorem rule_ec39fe8976c3_41 (x : Evidence) :
    review check_ec39fe8976c3_41 x = .criminal ↔ supported check_ec39fe8976c3_41 x :=
  supported_iff check_ec39fe8976c3_41 x
example : tests check_ec39fe8976c3_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec39fe8976c3_46 : Rule := ⟨"ec39fe8976c3_46", .criminal, "构成犯罪的"⟩
theorem rule_ec39fe8976c3_46 (x : Evidence) :
    review check_ec39fe8976c3_46 x = .criminal ↔ supported check_ec39fe8976c3_46 x :=
  supported_iff check_ec39fe8976c3_46 x
example : tests check_ec39fe8976c3_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_331a29eef70e_25 : Rule := ⟨"331a29eef70e_25", .criminal, "构成犯罪的"⟩
theorem rule_331a29eef70e_25 (x : Evidence) :
    review check_331a29eef70e_25 x = .criminal ↔ supported check_331a29eef70e_25 x :=
  supported_iff check_331a29eef70e_25 x
example : tests check_331a29eef70e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a8c97fc4fc55_27 : Rule := ⟨"a8c97fc4fc55_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a8c97fc4fc55_27 (x : Evidence) :
    review check_a8c97fc4fc55_27 x = .follow ↔ supported check_a8c97fc4fc55_27 x :=
  supported_iff check_a8c97fc4fc55_27 x
example : tests check_a8c97fc4fc55_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_441ce5c388cc_38 : Rule := ⟨"441ce5c388cc_38", .criminal, "构成犯罪的"⟩
theorem rule_441ce5c388cc_38 (x : Evidence) :
    review check_441ce5c388cc_38 x = .criminal ↔ supported check_441ce5c388cc_38 x :=
  supported_iff check_441ce5c388cc_38 x
example : tests check_441ce5c388cc_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ee5e55183f5b_24 : Rule := ⟨"ee5e55183f5b_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ee5e55183f5b_24 (x : Evidence) :
    review check_ee5e55183f5b_24 x = .follow ↔ supported check_ee5e55183f5b_24 x :=
  supported_iff check_ee5e55183f5b_24 x
example : tests check_ee5e55183f5b_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee5e55183f5b_26 : Rule := ⟨"ee5e55183f5b_26", .criminal, "构成犯罪的"⟩
theorem rule_ee5e55183f5b_26 (x : Evidence) :
    review check_ee5e55183f5b_26 x = .criminal ↔ supported check_ee5e55183f5b_26 x :=
  supported_iff check_ee5e55183f5b_26 x
example : tests check_ee5e55183f5b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_797cf8e6ff6f_44 : Rule := ⟨"797cf8e6ff6f_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_797cf8e6ff6f_44 (x : Evidence) :
    review check_797cf8e6ff6f_44 x = .follow ↔ supported check_797cf8e6ff6f_44 x :=
  supported_iff check_797cf8e6ff6f_44 x
example : tests check_797cf8e6ff6f_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_797cf8e6ff6f_45 : Rule := ⟨"797cf8e6ff6f_45", .criminal, "构成犯罪的"⟩
theorem rule_797cf8e6ff6f_45 (x : Evidence) :
    review check_797cf8e6ff6f_45 x = .criminal ↔ supported check_797cf8e6ff6f_45 x :=
  supported_iff check_797cf8e6ff6f_45 x
example : tests check_797cf8e6ff6f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第十七条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_aba14773c211_17 : Rule := ⟨"aba14773c211_17", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_aba14773c211_17 (x : Evidence) :
    review check_aba14773c211_17 x = .follow ↔ supported check_aba14773c211_17 x :=
  supported_iff check_aba14773c211_17 x
example : tests check_aba14773c211_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aba14773c211_18 : Rule := ⟨"aba14773c211_18", .criminal, "构成犯罪的"⟩
theorem rule_aba14773c211_18 (x : Evidence) :
    review check_aba14773c211_18 x = .criminal ↔ supported check_aba14773c211_18 x :=
  supported_iff check_aba14773c211_18 x
example : tests check_aba14773c211_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
