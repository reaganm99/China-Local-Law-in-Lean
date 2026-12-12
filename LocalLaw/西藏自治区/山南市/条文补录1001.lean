import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f82f8e034892_20 : Rule := ⟨"f82f8e034892_20", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f82f8e034892_20 (x : Evidence) :
    review check_f82f8e034892_20 x = .follow ↔ supported check_f82f8e034892_20 x :=
  supported_iff check_f82f8e034892_20 x
example : tests check_f82f8e034892_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f82f8e034892_21 : Rule := ⟨"f82f8e034892_21", .criminal, "构成犯罪的"⟩
theorem rule_f82f8e034892_21 (x : Evidence) :
    review check_f82f8e034892_21 x = .criminal ↔ supported check_f82f8e034892_21 x :=
  supported_iff check_f82f8e034892_21 x
example : tests check_f82f8e034892_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_22bdd2e2cd33_30 : Rule := ⟨"22bdd2e2cd33_30", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_22bdd2e2cd33_30 (x : Evidence) :
    review check_22bdd2e2cd33_30 x = .follow ↔ supported check_22bdd2e2cd33_30 x :=
  supported_iff check_22bdd2e2cd33_30 x
example : tests check_22bdd2e2cd33_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97f37fe3d4c7_46 : Rule := ⟨"97f37fe3d4c7_46", .criminal, "构成犯罪的"⟩
theorem rule_97f37fe3d4c7_46 (x : Evidence) :
    review check_97f37fe3d4c7_46 x = .criminal ↔ supported check_97f37fe3d4c7_46 x :=
  supported_iff check_97f37fe3d4c7_46 x
example : tests check_97f37fe3d4c7_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e072be06668_33 : Rule := ⟨"7e072be06668_33", .criminal, "构成犯罪的"⟩
theorem rule_7e072be06668_33 (x : Evidence) :
    review check_7e072be06668_33 x = .criminal ↔ supported check_7e072be06668_33 x :=
  supported_iff check_7e072be06668_33 x
example : tests check_7e072be06668_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad216f7c397d_42 : Rule := ⟨"ad216f7c397d_42", .criminal, "构成犯罪的"⟩
theorem rule_ad216f7c397d_42 (x : Evidence) :
    review check_ad216f7c397d_42 x = .criminal ↔ supported check_ad216f7c397d_42 x :=
  supported_iff check_ad216f7c397d_42 x
example : tests check_ad216f7c397d_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第四十三条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ad216f7c397d_43 : Rule := ⟨"ad216f7c397d_43", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_ad216f7c397d_43 (x : Evidence) :
    review check_ad216f7c397d_43 x = .follow ↔ supported check_ad216f7c397d_43 x :=
  supported_iff check_ad216f7c397d_43 x
example : tests check_ad216f7c397d_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b6f965d9a34_33 : Rule := ⟨"5b6f965d9a34_33", .criminal, "构成犯罪的"⟩
theorem rule_5b6f965d9a34_33 (x : Evidence) :
    review check_5b6f965d9a34_33 x = .criminal ↔ supported check_5b6f965d9a34_33 x :=
  supported_iff check_5b6f965d9a34_33 x
example : tests check_5b6f965d9a34_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b6f965d9a34_36 : Rule := ⟨"5b6f965d9a34_36", .criminal, "构成犯罪的"⟩
theorem rule_5b6f965d9a34_36 (x : Evidence) :
    review check_5b6f965d9a34_36 x = .criminal ↔ supported check_5b6f965d9a34_36 x :=
  supported_iff check_5b6f965d9a34_36 x
example : tests check_5b6f965d9a34_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a781e34c219_36 : Rule := ⟨"0a781e34c219_36", .criminal, "构成犯罪的"⟩
theorem rule_0a781e34c219_36 (x : Evidence) :
    review check_0a781e34c219_36 x = .criminal ↔ supported check_0a781e34c219_36 x :=
  supported_iff check_0a781e34c219_36 x
example : tests check_0a781e34c219_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c45053ce1cc2_46 : Rule := ⟨"c45053ce1cc2_46", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_c45053ce1cc2_46 (x : Evidence) :
    review check_c45053ce1cc2_46 x = .follow ↔ supported check_c45053ce1cc2_46 x :=
  supported_iff check_c45053ce1cc2_46 x
example : tests check_c45053ce1cc2_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
