import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f3cca04da104_41 : Rule := ⟨"f3cca04da104_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f3cca04da104_41 (x : Evidence) :
    review check_f3cca04da104_41 x = .follow ↔ supported check_f3cca04da104_41 x :=
  supported_iff check_f3cca04da104_41 x
example : tests check_f3cca04da104_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3cca04da104_42 : Rule := ⟨"f3cca04da104_42", .criminal, "构成犯罪的"⟩
theorem rule_f3cca04da104_42 (x : Evidence) :
    review check_f3cca04da104_42 x = .criminal ↔ supported check_f3cca04da104_42 x :=
  supported_iff check_f3cca04da104_42 x
example : tests check_f3cca04da104_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ac034c418a84_32 : Rule := ⟨"ac034c418a84_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ac034c418a84_32 (x : Evidence) :
    review check_ac034c418a84_32 x = .follow ↔ supported check_ac034c418a84_32 x :=
  supported_iff check_ac034c418a84_32 x
example : tests check_ac034c418a84_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0c77b42616b3_62 : Rule := ⟨"0c77b42616b3_62", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0c77b42616b3_62 (x : Evidence) :
    review check_0c77b42616b3_62 x = .follow ↔ supported check_0c77b42616b3_62 x :=
  supported_iff check_0c77b42616b3_62 x
example : tests check_0c77b42616b3_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c77b42616b3_64 : Rule := ⟨"0c77b42616b3_64", .criminal, "构成犯罪的"⟩
theorem rule_0c77b42616b3_64 (x : Evidence) :
    review check_0c77b42616b3_64 x = .criminal ↔ supported check_0c77b42616b3_64 x :=
  supported_iff check_0c77b42616b3_64 x
example : tests check_0c77b42616b3_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5c8356ed507_39 : Rule := ⟨"d5c8356ed507_39", .criminal, "构成犯罪的"⟩
theorem rule_d5c8356ed507_39 (x : Evidence) :
    review check_d5c8356ed507_39 x = .criminal ↔ supported check_d5c8356ed507_39 x :=
  supported_iff check_d5c8356ed507_39 x
example : tests check_d5c8356ed507_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fcbba564cc12_34 : Rule := ⟨"fcbba564cc12_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fcbba564cc12_34 (x : Evidence) :
    review check_fcbba564cc12_34 x = .follow ↔ supported check_fcbba564cc12_34 x :=
  supported_iff check_fcbba564cc12_34 x
example : tests check_fcbba564cc12_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_80e786fd73f1_19 : Rule := ⟨"80e786fd73f1_19", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_80e786fd73f1_19 (x : Evidence) :
    review check_80e786fd73f1_19 x = .follow ↔ supported check_80e786fd73f1_19 x :=
  supported_iff check_80e786fd73f1_19 x
example : tests check_80e786fd73f1_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1083206f7556_39 : Rule := ⟨"1083206f7556_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1083206f7556_39 (x : Evidence) :
    review check_1083206f7556_39 x = .follow ↔ supported check_1083206f7556_39 x :=
  supported_iff check_1083206f7556_39 x
example : tests check_1083206f7556_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e700f32e097_28 : Rule := ⟨"5e700f32e097_28", .criminal, "构成犯罪的"⟩
theorem rule_5e700f32e097_28 (x : Evidence) :
    review check_5e700f32e097_28 x = .criminal ↔ supported check_5e700f32e097_28 x :=
  supported_iff check_5e700f32e097_28 x
example : tests check_5e700f32e097_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市四大怀药保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5e700f32e097_29 : Rule := ⟨"5e700f32e097_29", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_5e700f32e097_29 (x : Evidence) :
    review check_5e700f32e097_29 x = .follow ↔ supported check_5e700f32e097_29 x :=
  supported_iff check_5e700f32e097_29 x
example : tests check_5e700f32e097_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ad3f4c51018f_41 : Rule := ⟨"ad3f4c51018f_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ad3f4c51018f_41 (x : Evidence) :
    review check_ad3f4c51018f_41 x = .follow ↔ supported check_ad3f4c51018f_41 x :=
  supported_iff check_ad3f4c51018f_41 x
example : tests check_ad3f4c51018f_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0adaa575d7d1_37 : Rule := ⟨"0adaa575d7d1_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0adaa575d7d1_37 (x : Evidence) :
    review check_0adaa575d7d1_37 x = .follow ↔ supported check_0adaa575d7d1_37 x :=
  supported_iff check_0adaa575d7d1_37 x
example : tests check_0adaa575d7d1_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0adaa575d7d1_39 : Rule := ⟨"0adaa575d7d1_39", .criminal, "构成犯罪的"⟩
theorem rule_0adaa575d7d1_39 (x : Evidence) :
    review check_0adaa575d7d1_39 x = .criminal ↔ supported check_0adaa575d7d1_39 x :=
  supported_iff check_0adaa575d7d1_39 x
example : tests check_0adaa575d7d1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_207f9aafe634_42 : Rule := ⟨"207f9aafe634_42", .criminal, "构成犯罪的"⟩
theorem rule_207f9aafe634_42 (x : Evidence) :
    review check_207f9aafe634_42 x = .criminal ↔ supported check_207f9aafe634_42 x :=
  supported_iff check_207f9aafe634_42 x
example : tests check_207f9aafe634_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第三十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_49d37d16ddd2_33 : Rule := ⟨"49d37d16ddd2_33", .regulations, "法律、法规另有规定的"⟩
theorem rule_49d37d16ddd2_33 (x : Evidence) :
    review check_49d37d16ddd2_33 x = .follow ↔ supported check_49d37d16ddd2_33 x :=
  supported_iff check_49d37d16ddd2_33 x
example : tests check_49d37d16ddd2_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0abe56a7124d_36 : Rule := ⟨"0abe56a7124d_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0abe56a7124d_36 (x : Evidence) :
    review check_0abe56a7124d_36 x = .follow ↔ supported check_0abe56a7124d_36 x :=
  supported_iff check_0abe56a7124d_36 x
example : tests check_0abe56a7124d_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0abe56a7124d_40 : Rule := ⟨"0abe56a7124d_40", .criminal, "构成犯罪的"⟩
theorem rule_0abe56a7124d_40 (x : Evidence) :
    review check_0abe56a7124d_40 x = .criminal ↔ supported check_0abe56a7124d_40 x :=
  supported_iff check_0abe56a7124d_40 x
example : tests check_0abe56a7124d_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_39c6edf11b33_32 : Rule := ⟨"39c6edf11b33_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_39c6edf11b33_32 (x : Evidence) :
    review check_39c6edf11b33_32 x = .follow ↔ supported check_39c6edf11b33_32 x :=
  supported_iff check_39c6edf11b33_32 x
example : tests check_39c6edf11b33_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a155eacb85eb_50 : Rule := ⟨"a155eacb85eb_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a155eacb85eb_50 (x : Evidence) :
    review check_a155eacb85eb_50 x = .follow ↔ supported check_a155eacb85eb_50 x :=
  supported_iff check_a155eacb85eb_50 x
example : tests check_a155eacb85eb_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a155eacb85eb_57 : Rule := ⟨"a155eacb85eb_57", .criminal, "构成犯罪的"⟩
theorem rule_a155eacb85eb_57 (x : Evidence) :
    review check_a155eacb85eb_57 x = .criminal ↔ supported check_a155eacb85eb_57 x :=
  supported_iff check_a155eacb85eb_57 x
example : tests check_a155eacb85eb_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
