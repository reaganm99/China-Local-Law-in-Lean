import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d78400280e99_31 : Rule := ⟨"d78400280e99_31", .criminal, "构成犯罪的"⟩
theorem rule_d78400280e99_31 (x : Evidence) :
    review check_d78400280e99_31 x = .criminal ↔ supported check_d78400280e99_31 x :=
  supported_iff check_d78400280e99_31 x
example : tests check_d78400280e99_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd0676113048_64 : Rule := ⟨"fd0676113048_64", .criminal, "构成犯罪的"⟩
theorem rule_fd0676113048_64 (x : Evidence) :
    review check_fd0676113048_64 x = .criminal ↔ supported check_fd0676113048_64 x :=
  supported_iff check_fd0676113048_64 x
example : tests check_fd0676113048_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9d7096a1780_17 : Rule := ⟨"b9d7096a1780_17", .criminal, "构成犯罪的"⟩
theorem rule_b9d7096a1780_17 (x : Evidence) :
    review check_b9d7096a1780_17 x = .criminal ↔ supported check_b9d7096a1780_17 x :=
  supported_iff check_b9d7096a1780_17 x
example : tests check_b9d7096a1780_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9d7096a1780_19 : Rule := ⟨"b9d7096a1780_19", .criminal, "构成犯罪的"⟩
theorem rule_b9d7096a1780_19 (x : Evidence) :
    review check_b9d7096a1780_19 x = .criminal ↔ supported check_b9d7096a1780_19 x :=
  supported_iff check_b9d7096a1780_19 x
example : tests check_b9d7096a1780_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9d7096a1780_21 : Rule := ⟨"b9d7096a1780_21", .criminal, "构成犯罪的"⟩
theorem rule_b9d7096a1780_21 (x : Evidence) :
    review check_b9d7096a1780_21 x = .criminal ↔ supported check_b9d7096a1780_21 x :=
  supported_iff check_b9d7096a1780_21 x
example : tests check_b9d7096a1780_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9d7096a1780_22 : Rule := ⟨"b9d7096a1780_22", .criminal, "构成犯罪的"⟩
theorem rule_b9d7096a1780_22 (x : Evidence) :
    review check_b9d7096a1780_22 x = .criminal ↔ supported check_b9d7096a1780_22 x :=
  supported_iff check_b9d7096a1780_22 x
example : tests check_b9d7096a1780_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5befb561a8b_42 : Rule := ⟨"d5befb561a8b_42", .criminal, "构成犯罪的"⟩
theorem rule_d5befb561a8b_42 (x : Evidence) :
    review check_d5befb561a8b_42 x = .criminal ↔ supported check_d5befb561a8b_42 x :=
  supported_iff check_d5befb561a8b_42 x
example : tests check_d5befb561a8b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5befb561a8b_44 : Rule := ⟨"d5befb561a8b_44", .criminal, "构成犯罪的"⟩
theorem rule_d5befb561a8b_44 (x : Evidence) :
    review check_d5befb561a8b_44 x = .criminal ↔ supported check_d5befb561a8b_44 x :=
  supported_iff check_d5befb561a8b_44 x
example : tests check_d5befb561a8b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b8391d0e3f8_62 : Rule := ⟨"7b8391d0e3f8_62", .criminal, "构成犯罪的"⟩
theorem rule_7b8391d0e3f8_62 (x : Evidence) :
    review check_7b8391d0e3f8_62 x = .criminal ↔ supported check_7b8391d0e3f8_62 x :=
  supported_iff check_7b8391d0e3f8_62 x
example : tests check_7b8391d0e3f8_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b8391d0e3f8_63 : Rule := ⟨"7b8391d0e3f8_63", .criminal, "构成犯罪的"⟩
theorem rule_7b8391d0e3f8_63 (x : Evidence) :
    review check_7b8391d0e3f8_63 x = .criminal ↔ supported check_7b8391d0e3f8_63 x :=
  supported_iff check_7b8391d0e3f8_63 x
example : tests check_7b8391d0e3f8_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5dd8178d2b35_42 : Rule := ⟨"5dd8178d2b35_42", .criminal, "构成犯罪的"⟩
theorem rule_5dd8178d2b35_42 (x : Evidence) :
    review check_5dd8178d2b35_42 x = .criminal ↔ supported check_5dd8178d2b35_42 x :=
  supported_iff check_5dd8178d2b35_42 x
example : tests check_5dd8178d2b35_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f608e370159b_41 : Rule := ⟨"f608e370159b_41", .criminal, "构成犯罪的"⟩
theorem rule_f608e370159b_41 (x : Evidence) :
    review check_f608e370159b_41 x = .criminal ↔ supported check_f608e370159b_41 x :=
  supported_iff check_f608e370159b_41 x
example : tests check_f608e370159b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1f7058b70cb9_79 : Rule := ⟨"1f7058b70cb9_79", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1f7058b70cb9_79 (x : Evidence) :
    review check_1f7058b70cb9_79 x = .follow ↔ supported check_1f7058b70cb9_79 x :=
  supported_iff check_1f7058b70cb9_79 x
example : tests check_1f7058b70cb9_79 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f7058b70cb9_80 : Rule := ⟨"1f7058b70cb9_80", .criminal, "构成犯罪的"⟩
theorem rule_1f7058b70cb9_80 (x : Evidence) :
    review check_1f7058b70cb9_80 x = .criminal ↔ supported check_1f7058b70cb9_80 x :=
  supported_iff check_1f7058b70cb9_80 x
example : tests check_1f7058b70cb9_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f7058b70cb9_83 : Rule := ⟨"1f7058b70cb9_83", .criminal, "构成犯罪的"⟩
theorem rule_1f7058b70cb9_83 (x : Evidence) :
    review check_1f7058b70cb9_83 x = .criminal ↔ supported check_1f7058b70cb9_83 x :=
  supported_iff check_1f7058b70cb9_83 x
example : tests check_1f7058b70cb9_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_f2cfa542b52f_31 : Rule := ⟨"f2cfa542b52f_31", .criminal, "构成犯罪的"⟩
theorem rule_f2cfa542b52f_31 (x : Evidence) :
    review check_f2cfa542b52f_31 x = .criminal ↔ supported check_f2cfa542b52f_31 x :=
  supported_iff check_f2cfa542b52f_31 x
example : tests check_f2cfa542b52f_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a302beea501_50 : Rule := ⟨"9a302beea501_50", .criminal, "构成犯罪的"⟩
theorem rule_9a302beea501_50 (x : Evidence) :
    review check_9a302beea501_50 x = .criminal ↔ supported check_9a302beea501_50 x :=
  supported_iff check_9a302beea501_50 x
example : tests check_9a302beea501_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a302beea501_51 : Rule := ⟨"9a302beea501_51", .criminal, "构成犯罪的"⟩
theorem rule_9a302beea501_51 (x : Evidence) :
    review check_9a302beea501_51 x = .criminal ↔ supported check_9a302beea501_51 x :=
  supported_iff check_9a302beea501_51 x
example : tests check_9a302beea501_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6c3174938729_29 : Rule := ⟨"6c3174938729_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6c3174938729_29 (x : Evidence) :
    review check_6c3174938729_29 x = .follow ↔ supported check_6c3174938729_29 x :=
  supported_iff check_6c3174938729_29 x
example : tests check_6c3174938729_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b66879de6dcf_53 : Rule := ⟨"b66879de6dcf_53", .criminal, "构成犯罪的"⟩
theorem rule_b66879de6dcf_53 (x : Evidence) :
    review check_b66879de6dcf_53 x = .criminal ↔ supported check_b66879de6dcf_53 x :=
  supported_iff check_b66879de6dcf_53 x
example : tests check_b66879de6dcf_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05eda03d566b_35 : Rule := ⟨"05eda03d566b_35", .criminal, "构成犯罪的"⟩
theorem rule_05eda03d566b_35 (x : Evidence) :
    review check_05eda03d566b_35 x = .criminal ↔ supported check_05eda03d566b_35 x :=
  supported_iff check_05eda03d566b_35 x
example : tests check_05eda03d566b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71d2fef7b361_38 : Rule := ⟨"71d2fef7b361_38", .criminal, "构成犯罪的"⟩
theorem rule_71d2fef7b361_38 (x : Evidence) :
    review check_71d2fef7b361_38 x = .criminal ↔ supported check_71d2fef7b361_38 x :=
  supported_iff check_71d2fef7b361_38 x
example : tests check_71d2fef7b361_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_913c11d90d70_48 : Rule := ⟨"913c11d90d70_48", .criminal, "构成犯罪的"⟩
theorem rule_913c11d90d70_48 (x : Evidence) :
    review check_913c11d90d70_48 x = .criminal ↔ supported check_913c11d90d70_48 x :=
  supported_iff check_913c11d90d70_48 x
example : tests check_913c11d90d70_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5152916e18a2_14 : Rule := ⟨"5152916e18a2_14", .regulations, "法律、法规另有规定的"⟩
theorem rule_5152916e18a2_14 (x : Evidence) :
    review check_5152916e18a2_14 x = .follow ↔ supported check_5152916e18a2_14 x :=
  supported_iff check_5152916e18a2_14 x
example : tests check_5152916e18a2_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第八十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_5152916e18a2_82 : Rule := ⟨"5152916e18a2_82", .criminal, "构成犯罪的"⟩
theorem rule_5152916e18a2_82 (x : Evidence) :
    review check_5152916e18a2_82 x = .criminal ↔ supported check_5152916e18a2_82 x :=
  supported_iff check_5152916e18a2_82 x
example : tests check_5152916e18a2_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50454684dd2d_62 : Rule := ⟨"50454684dd2d_62", .criminal, "构成犯罪的"⟩
theorem rule_50454684dd2d_62 (x : Evidence) :
    review check_50454684dd2d_62 x = .criminal ↔ supported check_50454684dd2d_62 x :=
  supported_iff check_50454684dd2d_62 x
example : tests check_50454684dd2d_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36271675561a_34 : Rule := ⟨"36271675561a_34", .criminal, "构成犯罪的"⟩
theorem rule_36271675561a_34 (x : Evidence) :
    review check_36271675561a_34 x = .criminal ↔ supported check_36271675561a_34 x :=
  supported_iff check_36271675561a_34 x
example : tests check_36271675561a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9676546c285_32 : Rule := ⟨"f9676546c285_32", .criminal, "构成犯罪的"⟩
theorem rule_f9676546c285_32 (x : Evidence) :
    review check_f9676546c285_32 x = .criminal ↔ supported check_f9676546c285_32 x :=
  supported_iff check_f9676546c285_32 x
example : tests check_f9676546c285_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b4d06f02c98_52 : Rule := ⟨"0b4d06f02c98_52", .criminal, "构成犯罪的"⟩
theorem rule_0b4d06f02c98_52 (x : Evidence) :
    review check_0b4d06f02c98_52 x = .criminal ↔ supported check_0b4d06f02c98_52 x :=
  supported_iff check_0b4d06f02c98_52 x
example : tests check_0b4d06f02c98_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bf7c35e6774_46 : Rule := ⟨"6bf7c35e6774_46", .criminal, "构成犯罪的"⟩
theorem rule_6bf7c35e6774_46 (x : Evidence) :
    review check_6bf7c35e6774_46 x = .criminal ↔ supported check_6bf7c35e6774_46 x :=
  supported_iff check_6bf7c35e6774_46 x
example : tests check_6bf7c35e6774_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcab172d4a99_37 : Rule := ⟨"fcab172d4a99_37", .criminal, "构成犯罪的"⟩
theorem rule_fcab172d4a99_37 (x : Evidence) :
    review check_fcab172d4a99_37 x = .criminal ↔ supported check_fcab172d4a99_37 x :=
  supported_iff check_fcab172d4a99_37 x
example : tests check_fcab172d4a99_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f45e7c83c59_37 : Rule := ⟨"9f45e7c83c59_37", .criminal, "构成犯罪的"⟩
theorem rule_9f45e7c83c59_37 (x : Evidence) :
    review check_9f45e7c83c59_37 x = .criminal ↔ supported check_9f45e7c83c59_37 x :=
  supported_iff check_9f45e7c83c59_37 x
example : tests check_9f45e7c83c59_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9106782bc39_41 : Rule := ⟨"d9106782bc39_41", .criminal, "构成犯罪的"⟩
theorem rule_d9106782bc39_41 (x : Evidence) :
    review check_d9106782bc39_41 x = .criminal ↔ supported check_d9106782bc39_41 x :=
  supported_iff check_d9106782bc39_41 x
example : tests check_d9106782bc39_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9106782bc39_46 : Rule := ⟨"d9106782bc39_46", .criminal, "构成犯罪的"⟩
theorem rule_d9106782bc39_46 (x : Evidence) :
    review check_d9106782bc39_46 x = .criminal ↔ supported check_d9106782bc39_46 x :=
  supported_iff check_d9106782bc39_46 x
example : tests check_d9106782bc39_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b03e8c085231_64 : Rule := ⟨"b03e8c085231_64", .criminal, "构成犯罪的"⟩
theorem rule_b03e8c085231_64 (x : Evidence) :
    review check_b03e8c085231_64 x = .criminal ↔ supported check_b03e8c085231_64 x :=
  supported_iff check_b03e8c085231_64 x
example : tests check_b03e8c085231_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b03e8c085231_65 : Rule := ⟨"b03e8c085231_65", .criminal, "构成犯罪的"⟩
theorem rule_b03e8c085231_65 (x : Evidence) :
    review check_b03e8c085231_65 x = .criminal ↔ supported check_b03e8c085231_65 x :=
  supported_iff check_b03e8c085231_65 x
example : tests check_b03e8c085231_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f14257b68c7_40 : Rule := ⟨"0f14257b68c7_40", .criminal, "构成犯罪的"⟩
theorem rule_0f14257b68c7_40 (x : Evidence) :
    review check_0f14257b68c7_40 x = .criminal ↔ supported check_0f14257b68c7_40 x :=
  supported_iff check_0f14257b68c7_40 x
example : tests check_0f14257b68c7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f14257b68c7_41 : Rule := ⟨"0f14257b68c7_41", .criminal, "构成犯罪的"⟩
theorem rule_0f14257b68c7_41 (x : Evidence) :
    review check_0f14257b68c7_41 x = .criminal ↔ supported check_0f14257b68c7_41 x :=
  supported_iff check_0f14257b68c7_41 x
example : tests check_0f14257b68c7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f14257b68c7_43 : Rule := ⟨"0f14257b68c7_43", .criminal, "构成犯罪的"⟩
theorem rule_0f14257b68c7_43 (x : Evidence) :
    review check_0f14257b68c7_43 x = .criminal ↔ supported check_0f14257b68c7_43 x :=
  supported_iff check_0f14257b68c7_43 x
example : tests check_0f14257b68c7_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f14257b68c7_44 : Rule := ⟨"0f14257b68c7_44", .criminal, "构成犯罪的"⟩
theorem rule_0f14257b68c7_44 (x : Evidence) :
    review check_0f14257b68c7_44 x = .criminal ↔ supported check_0f14257b68c7_44 x :=
  supported_iff check_0f14257b68c7_44 x
example : tests check_0f14257b68c7_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19bd959a2791_68 : Rule := ⟨"19bd959a2791_68", .criminal, "构成犯罪的"⟩
theorem rule_19bd959a2791_68 (x : Evidence) :
    review check_19bd959a2791_68 x = .criminal ↔ supported check_19bd959a2791_68 x :=
  supported_iff check_19bd959a2791_68 x
example : tests check_19bd959a2791_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19bd959a2791_69 : Rule := ⟨"19bd959a2791_69", .criminal, "构成犯罪的"⟩
theorem rule_19bd959a2791_69 (x : Evidence) :
    review check_19bd959a2791_69 x = .criminal ↔ supported check_19bd959a2791_69 x :=
  supported_iff check_19bd959a2791_69 x
example : tests check_19bd959a2791_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_232aed0c9b24_77 : Rule := ⟨"232aed0c9b24_77", .criminal, "构成犯罪的"⟩
theorem rule_232aed0c9b24_77 (x : Evidence) :
    review check_232aed0c9b24_77 x = .criminal ↔ supported check_232aed0c9b24_77 x :=
  supported_iff check_232aed0c9b24_77 x
example : tests check_232aed0c9b24_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_232aed0c9b24_78 : Rule := ⟨"232aed0c9b24_78", .criminal, "构成犯罪的"⟩
theorem rule_232aed0c9b24_78 (x : Evidence) :
    review check_232aed0c9b24_78 x = .criminal ↔ supported check_232aed0c9b24_78 x :=
  supported_iff check_232aed0c9b24_78 x
example : tests check_232aed0c9b24_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d00e61dcbfa1_78 : Rule := ⟨"d00e61dcbfa1_78", .criminal, "构成犯罪的"⟩
theorem rule_d00e61dcbfa1_78 (x : Evidence) :
    review check_d00e61dcbfa1_78 x = .criminal ↔ supported check_d00e61dcbfa1_78 x :=
  supported_iff check_d00e61dcbfa1_78 x
example : tests check_d00e61dcbfa1_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5123af847c24_24 : Rule := ⟨"5123af847c24_24", .criminal, "构成犯罪的"⟩
theorem rule_5123af847c24_24 (x : Evidence) :
    review check_5123af847c24_24 x = .criminal ↔ supported check_5123af847c24_24 x :=
  supported_iff check_5123af847c24_24 x
example : tests check_5123af847c24_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5308d29a92f2_32 : Rule := ⟨"5308d29a92f2_32", .criminal, "构成犯罪的"⟩
theorem rule_5308d29a92f2_32 (x : Evidence) :
    review check_5308d29a92f2_32 x = .criminal ↔ supported check_5308d29a92f2_32 x :=
  supported_iff check_5308d29a92f2_32 x
example : tests check_5308d29a92f2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a355a167776d_55 : Rule := ⟨"a355a167776d_55", .criminal, "构成犯罪的"⟩
theorem rule_a355a167776d_55 (x : Evidence) :
    review check_a355a167776d_55 x = .criminal ↔ supported check_a355a167776d_55 x :=
  supported_iff check_a355a167776d_55 x
example : tests check_a355a167776d_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a13915b9f595_44 : Rule := ⟨"a13915b9f595_44", .criminal, "构成犯罪的"⟩
theorem rule_a13915b9f595_44 (x : Evidence) :
    review check_a13915b9f595_44 x = .criminal ↔ supported check_a13915b9f595_44 x :=
  supported_iff check_a13915b9f595_44 x
example : tests check_a13915b9f595_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ee2f44c6a15_40 : Rule := ⟨"9ee2f44c6a15_40", .criminal, "构成犯罪的"⟩
theorem rule_9ee2f44c6a15_40 (x : Evidence) :
    review check_9ee2f44c6a15_40 x = .criminal ↔ supported check_9ee2f44c6a15_40 x :=
  supported_iff check_9ee2f44c6a15_40 x
example : tests check_9ee2f44c6a15_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7edb59493f97_18 : Rule := ⟨"7edb59493f97_18", .criminal, "构成犯罪的"⟩
theorem rule_7edb59493f97_18 (x : Evidence) :
    review check_7edb59493f97_18 x = .criminal ↔ supported check_7edb59493f97_18 x :=
  supported_iff check_7edb59493f97_18 x
example : tests check_7edb59493f97_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7edb59493f97_19 : Rule := ⟨"7edb59493f97_19", .criminal, "构成犯罪的"⟩
theorem rule_7edb59493f97_19 (x : Evidence) :
    review check_7edb59493f97_19 x = .criminal ↔ supported check_7edb59493f97_19 x :=
  supported_iff check_7edb59493f97_19 x
example : tests check_7edb59493f97_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08b28a7c83e7_51 : Rule := ⟨"08b28a7c83e7_51", .criminal, "构成犯罪的"⟩
theorem rule_08b28a7c83e7_51 (x : Evidence) :
    review check_08b28a7c83e7_51 x = .criminal ↔ supported check_08b28a7c83e7_51 x :=
  supported_iff check_08b28a7c83e7_51 x
example : tests check_08b28a7c83e7_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08b28a7c83e7_54 : Rule := ⟨"08b28a7c83e7_54", .criminal, "构成犯罪的"⟩
theorem rule_08b28a7c83e7_54 (x : Evidence) :
    review check_08b28a7c83e7_54 x = .criminal ↔ supported check_08b28a7c83e7_54 x :=
  supported_iff check_08b28a7c83e7_54 x
example : tests check_08b28a7c83e7_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08b28a7c83e7_56 : Rule := ⟨"08b28a7c83e7_56", .criminal, "构成犯罪的"⟩
theorem rule_08b28a7c83e7_56 (x : Evidence) :
    review check_08b28a7c83e7_56 x = .criminal ↔ supported check_08b28a7c83e7_56 x :=
  supported_iff check_08b28a7c83e7_56 x
example : tests check_08b28a7c83e7_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08b28a7c83e7_57 : Rule := ⟨"08b28a7c83e7_57", .criminal, "构成犯罪的"⟩
theorem rule_08b28a7c83e7_57 (x : Evidence) :
    review check_08b28a7c83e7_57 x = .criminal ↔ supported check_08b28a7c83e7_57 x :=
  supported_iff check_08b28a7c83e7_57 x
example : tests check_08b28a7c83e7_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_173809891173_19 : Rule := ⟨"173809891173_19", .criminal, "构成犯罪的"⟩
theorem rule_173809891173_19 (x : Evidence) :
    review check_173809891173_19 x = .criminal ↔ supported check_173809891173_19 x :=
  supported_iff check_173809891173_19 x
example : tests check_173809891173_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16ca5008cc00_41 : Rule := ⟨"16ca5008cc00_41", .criminal, "构成犯罪的"⟩
theorem rule_16ca5008cc00_41 (x : Evidence) :
    review check_16ca5008cc00_41 x = .criminal ↔ supported check_16ca5008cc00_41 x :=
  supported_iff check_16ca5008cc00_41 x
example : tests check_16ca5008cc00_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16ca5008cc00_42 : Rule := ⟨"16ca5008cc00_42", .criminal, "构成犯罪的"⟩
theorem rule_16ca5008cc00_42 (x : Evidence) :
    review check_16ca5008cc00_42 x = .criminal ↔ supported check_16ca5008cc00_42 x :=
  supported_iff check_16ca5008cc00_42 x
example : tests check_16ca5008cc00_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed6aa9107147_39 : Rule := ⟨"ed6aa9107147_39", .criminal, "构成犯罪的"⟩
theorem rule_ed6aa9107147_39 (x : Evidence) :
    review check_ed6aa9107147_39 x = .criminal ↔ supported check_ed6aa9107147_39 x :=
  supported_iff check_ed6aa9107147_39 x
example : tests check_ed6aa9107147_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed6aa9107147_40 : Rule := ⟨"ed6aa9107147_40", .criminal, "构成犯罪的"⟩
theorem rule_ed6aa9107147_40 (x : Evidence) :
    review check_ed6aa9107147_40 x = .criminal ↔ supported check_ed6aa9107147_40 x :=
  supported_iff check_ed6aa9107147_40 x
example : tests check_ed6aa9107147_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8538a111b5d9_28 : Rule := ⟨"8538a111b5d9_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8538a111b5d9_28 (x : Evidence) :
    review check_8538a111b5d9_28 x = .follow ↔ supported check_8538a111b5d9_28 x :=
  supported_iff check_8538a111b5d9_28 x
example : tests check_8538a111b5d9_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ec4b6f58f1c_15 : Rule := ⟨"6ec4b6f58f1c_15", .criminal, "构成犯罪的"⟩
theorem rule_6ec4b6f58f1c_15 (x : Evidence) :
    review check_6ec4b6f58f1c_15 x = .criminal ↔ supported check_6ec4b6f58f1c_15 x :=
  supported_iff check_6ec4b6f58f1c_15 x
example : tests check_6ec4b6f58f1c_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ec4b6f58f1c_16 : Rule := ⟨"6ec4b6f58f1c_16", .criminal, "构成犯罪的"⟩
theorem rule_6ec4b6f58f1c_16 (x : Evidence) :
    review check_6ec4b6f58f1c_16 x = .criminal ↔ supported check_6ec4b6f58f1c_16 x :=
  supported_iff check_6ec4b6f58f1c_16 x
example : tests check_6ec4b6f58f1c_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efdbfeede6b7_77 : Rule := ⟨"efdbfeede6b7_77", .criminal, "构成犯罪的"⟩
theorem rule_efdbfeede6b7_77 (x : Evidence) :
    review check_efdbfeede6b7_77 x = .criminal ↔ supported check_efdbfeede6b7_77 x :=
  supported_iff check_efdbfeede6b7_77 x
example : tests check_efdbfeede6b7_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37a5d2476fb6_54 : Rule := ⟨"37a5d2476fb6_54", .criminal, "构成犯罪的"⟩
theorem rule_37a5d2476fb6_54 (x : Evidence) :
    review check_37a5d2476fb6_54 x = .criminal ↔ supported check_37a5d2476fb6_54 x :=
  supported_iff check_37a5d2476fb6_54 x
example : tests check_37a5d2476fb6_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8107e6000256_40 : Rule := ⟨"8107e6000256_40", .criminal, "构成犯罪的"⟩
theorem rule_8107e6000256_40 (x : Evidence) :
    review check_8107e6000256_40 x = .criminal ↔ supported check_8107e6000256_40 x :=
  supported_iff check_8107e6000256_40 x
example : tests check_8107e6000256_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_b878de13e74a_38 : Rule := ⟨"b878de13e74a_38", .regulations, "法律、法规另有规定的"⟩
theorem rule_b878de13e74a_38 (x : Evidence) :
    review check_b878de13e74a_38 x = .follow ↔ supported check_b878de13e74a_38 x :=
  supported_iff check_b878de13e74a_38 x
example : tests check_b878de13e74a_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9463d9cc8fa7_51 : Rule := ⟨"9463d9cc8fa7_51", .criminal, "构成犯罪的"⟩
theorem rule_9463d9cc8fa7_51 (x : Evidence) :
    review check_9463d9cc8fa7_51 x = .criminal ↔ supported check_9463d9cc8fa7_51 x :=
  supported_iff check_9463d9cc8fa7_51 x
example : tests check_9463d9cc8fa7_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9463d9cc8fa7_53 : Rule := ⟨"9463d9cc8fa7_53", .criminal, "构成犯罪的"⟩
theorem rule_9463d9cc8fa7_53 (x : Evidence) :
    review check_9463d9cc8fa7_53 x = .criminal ↔ supported check_9463d9cc8fa7_53 x :=
  supported_iff check_9463d9cc8fa7_53 x
example : tests check_9463d9cc8fa7_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d77b6c85b624_49 : Rule := ⟨"d77b6c85b624_49", .criminal, "构成犯罪的"⟩
theorem rule_d77b6c85b624_49 (x : Evidence) :
    review check_d77b6c85b624_49 x = .criminal ↔ supported check_d77b6c85b624_49 x :=
  supported_iff check_d77b6c85b624_49 x
example : tests check_d77b6c85b624_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d77b6c85b624_50 : Rule := ⟨"d77b6c85b624_50", .criminal, "构成犯罪的"⟩
theorem rule_d77b6c85b624_50 (x : Evidence) :
    review check_d77b6c85b624_50 x = .criminal ↔ supported check_d77b6c85b624_50 x :=
  supported_iff check_d77b6c85b624_50 x
example : tests check_d77b6c85b624_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3cc866b87cd9_47 : Rule := ⟨"3cc866b87cd9_47", .criminal, "构成犯罪的"⟩
theorem rule_3cc866b87cd9_47 (x : Evidence) :
    review check_3cc866b87cd9_47 x = .criminal ↔ supported check_3cc866b87cd9_47 x :=
  supported_iff check_3cc866b87cd9_47 x
example : tests check_3cc866b87cd9_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3affde58831_25 : Rule := ⟨"a3affde58831_25", .criminal, "构成犯罪的"⟩
theorem rule_a3affde58831_25 (x : Evidence) :
    review check_a3affde58831_25 x = .criminal ↔ supported check_a3affde58831_25 x :=
  supported_iff check_a3affde58831_25 x
example : tests check_a3affde58831_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3affde58831_26 : Rule := ⟨"a3affde58831_26", .criminal, "构成犯罪的"⟩
theorem rule_a3affde58831_26 (x : Evidence) :
    review check_a3affde58831_26 x = .criminal ↔ supported check_a3affde58831_26 x :=
  supported_iff check_a3affde58831_26 x
example : tests check_a3affde58831_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f05c7bb461dc_49 : Rule := ⟨"f05c7bb461dc_49", .criminal, "构成犯罪的"⟩
theorem rule_f05c7bb461dc_49 (x : Evidence) :
    review check_f05c7bb461dc_49 x = .criminal ↔ supported check_f05c7bb461dc_49 x :=
  supported_iff check_f05c7bb461dc_49 x
example : tests check_f05c7bb461dc_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ed894ca30c5_53 : Rule := ⟨"2ed894ca30c5_53", .criminal, "构成犯罪的"⟩
theorem rule_2ed894ca30c5_53 (x : Evidence) :
    review check_2ed894ca30c5_53 x = .criminal ↔ supported check_2ed894ca30c5_53 x :=
  supported_iff check_2ed894ca30c5_53 x
example : tests check_2ed894ca30c5_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a5f58f2ad871_21 : Rule := ⟨"a5f58f2ad871_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a5f58f2ad871_21 (x : Evidence) :
    review check_a5f58f2ad871_21 x = .follow ↔ supported check_a5f58f2ad871_21 x :=
  supported_iff check_a5f58f2ad871_21 x
example : tests check_a5f58f2ad871_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c94c44f86b9_42 : Rule := ⟨"0c94c44f86b9_42", .criminal, "构成犯罪的"⟩
theorem rule_0c94c44f86b9_42 (x : Evidence) :
    review check_0c94c44f86b9_42 x = .criminal ↔ supported check_0c94c44f86b9_42 x :=
  supported_iff check_0c94c44f86b9_42 x
example : tests check_0c94c44f86b9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c94c44f86b9_43 : Rule := ⟨"0c94c44f86b9_43", .criminal, "构成犯罪的"⟩
theorem rule_0c94c44f86b9_43 (x : Evidence) :
    review check_0c94c44f86b9_43 x = .criminal ↔ supported check_0c94c44f86b9_43 x :=
  supported_iff check_0c94c44f86b9_43 x
example : tests check_0c94c44f86b9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b285b05dbf89_34 : Rule := ⟨"b285b05dbf89_34", .criminal, "构成犯罪的"⟩
theorem rule_b285b05dbf89_34 (x : Evidence) :
    review check_b285b05dbf89_34 x = .criminal ↔ supported check_b285b05dbf89_34 x :=
  supported_iff check_b285b05dbf89_34 x
example : tests check_b285b05dbf89_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b285b05dbf89_36 : Rule := ⟨"b285b05dbf89_36", .criminal, "构成犯罪的"⟩
theorem rule_b285b05dbf89_36 (x : Evidence) :
    review check_b285b05dbf89_36 x = .criminal ↔ supported check_b285b05dbf89_36 x :=
  supported_iff check_b285b05dbf89_36 x
example : tests check_b285b05dbf89_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1be11c7ab170_31 : Rule := ⟨"1be11c7ab170_31", .criminal, "构成犯罪的"⟩
theorem rule_1be11c7ab170_31 (x : Evidence) :
    review check_1be11c7ab170_31 x = .criminal ↔ supported check_1be11c7ab170_31 x :=
  supported_iff check_1be11c7ab170_31 x
example : tests check_1be11c7ab170_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1be11c7ab170_32 : Rule := ⟨"1be11c7ab170_32", .criminal, "构成犯罪的"⟩
theorem rule_1be11c7ab170_32 (x : Evidence) :
    review check_1be11c7ab170_32 x = .criminal ↔ supported check_1be11c7ab170_32 x :=
  supported_iff check_1be11c7ab170_32 x
example : tests check_1be11c7ab170_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
