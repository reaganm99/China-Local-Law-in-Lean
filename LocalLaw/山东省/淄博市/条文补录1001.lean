import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c70014a067ec_30 : Rule := ⟨"c70014a067ec_30", .criminal, "构成犯罪的"⟩
theorem rule_c70014a067ec_30 (x : Evidence) :
    review check_c70014a067ec_30 x = .criminal ↔ supported check_c70014a067ec_30 x :=
  supported_iff check_c70014a067ec_30 x
example : tests check_c70014a067ec_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c70014a067ec_32 : Rule := ⟨"c70014a067ec_32", .criminal, "构成犯罪的"⟩
theorem rule_c70014a067ec_32 (x : Evidence) :
    review check_c70014a067ec_32 x = .criminal ↔ supported check_c70014a067ec_32 x :=
  supported_iff check_c70014a067ec_32 x
example : tests check_c70014a067ec_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be37a6e5850b_34 : Rule := ⟨"be37a6e5850b_34", .criminal, "构成犯罪的"⟩
theorem rule_be37a6e5850b_34 (x : Evidence) :
    review check_be37a6e5850b_34 x = .criminal ↔ supported check_be37a6e5850b_34 x :=
  supported_iff check_be37a6e5850b_34 x
example : tests check_be37a6e5850b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be37a6e5850b_35 : Rule := ⟨"be37a6e5850b_35", .criminal, "构成犯罪的"⟩
theorem rule_be37a6e5850b_35 (x : Evidence) :
    review check_be37a6e5850b_35 x = .criminal ↔ supported check_be37a6e5850b_35 x :=
  supported_iff check_be37a6e5850b_35 x
example : tests check_be37a6e5850b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_450c1c9ee4cc_63 : Rule := ⟨"450c1c9ee4cc_63", .criminal, "构成犯罪的"⟩
theorem rule_450c1c9ee4cc_63 (x : Evidence) :
    review check_450c1c9ee4cc_63 x = .criminal ↔ supported check_450c1c9ee4cc_63 x :=
  supported_iff check_450c1c9ee4cc_63 x
example : tests check_450c1c9ee4cc_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_450c1c9ee4cc_64 : Rule := ⟨"450c1c9ee4cc_64", .criminal, "构成犯罪的"⟩
theorem rule_450c1c9ee4cc_64 (x : Evidence) :
    review check_450c1c9ee4cc_64 x = .criminal ↔ supported check_450c1c9ee4cc_64 x :=
  supported_iff check_450c1c9ee4cc_64 x
example : tests check_450c1c9ee4cc_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_450c1c9ee4cc_65 : Rule := ⟨"450c1c9ee4cc_65", .criminal, "构成犯罪的"⟩
theorem rule_450c1c9ee4cc_65 (x : Evidence) :
    review check_450c1c9ee4cc_65 x = .criminal ↔ supported check_450c1c9ee4cc_65 x :=
  supported_iff check_450c1c9ee4cc_65 x
example : tests check_450c1c9ee4cc_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a29dac7b1305_31 : Rule := ⟨"a29dac7b1305_31", .criminal, "构成犯罪的"⟩
theorem rule_a29dac7b1305_31 (x : Evidence) :
    review check_a29dac7b1305_31 x = .criminal ↔ supported check_a29dac7b1305_31 x :=
  supported_iff check_a29dac7b1305_31 x
example : tests check_a29dac7b1305_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42b3b55a88c7_10 : Rule := ⟨"42b3b55a88c7_10", .criminal, "构成犯罪的"⟩
theorem rule_42b3b55a88c7_10 (x : Evidence) :
    review check_42b3b55a88c7_10 x = .criminal ↔ supported check_42b3b55a88c7_10 x :=
  supported_iff check_42b3b55a88c7_10 x
example : tests check_42b3b55a88c7_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84ff438e164a_41 : Rule := ⟨"84ff438e164a_41", .criminal, "构成犯罪的"⟩
theorem rule_84ff438e164a_41 (x : Evidence) :
    review check_84ff438e164a_41 x = .criminal ↔ supported check_84ff438e164a_41 x :=
  supported_iff check_84ff438e164a_41 x
example : tests check_84ff438e164a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84ff438e164a_42 : Rule := ⟨"84ff438e164a_42", .criminal, "构成犯罪的"⟩
theorem rule_84ff438e164a_42 (x : Evidence) :
    review check_84ff438e164a_42 x = .criminal ↔ supported check_84ff438e164a_42 x :=
  supported_iff check_84ff438e164a_42 x
example : tests check_84ff438e164a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b7c0005acd7_53 : Rule := ⟨"6b7c0005acd7_53", .criminal, "构成犯罪的"⟩
theorem rule_6b7c0005acd7_53 (x : Evidence) :
    review check_6b7c0005acd7_53 x = .criminal ↔ supported check_6b7c0005acd7_53 x :=
  supported_iff check_6b7c0005acd7_53 x
example : tests check_6b7c0005acd7_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7fd25d443ef_49 : Rule := ⟨"c7fd25d443ef_49", .criminal, "构成犯罪的"⟩
theorem rule_c7fd25d443ef_49 (x : Evidence) :
    review check_c7fd25d443ef_49 x = .criminal ↔ supported check_c7fd25d443ef_49 x :=
  supported_iff check_c7fd25d443ef_49 x
example : tests check_c7fd25d443ef_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7fd25d443ef_52 : Rule := ⟨"c7fd25d443ef_52", .criminal, "构成犯罪的"⟩
theorem rule_c7fd25d443ef_52 (x : Evidence) :
    review check_c7fd25d443ef_52 x = .criminal ↔ supported check_c7fd25d443ef_52 x :=
  supported_iff check_c7fd25d443ef_52 x
example : tests check_c7fd25d443ef_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acc2d22a4989_43 : Rule := ⟨"acc2d22a4989_43", .criminal, "构成犯罪的"⟩
theorem rule_acc2d22a4989_43 (x : Evidence) :
    review check_acc2d22a4989_43 x = .criminal ↔ supported check_acc2d22a4989_43 x :=
  supported_iff check_acc2d22a4989_43 x
example : tests check_acc2d22a4989_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06f1855bafa6_36 : Rule := ⟨"06f1855bafa6_36", .criminal, "构成犯罪的"⟩
theorem rule_06f1855bafa6_36 (x : Evidence) :
    review check_06f1855bafa6_36 x = .criminal ↔ supported check_06f1855bafa6_36 x :=
  supported_iff check_06f1855bafa6_36 x
example : tests check_06f1855bafa6_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec16154cc421_27 : Rule := ⟨"ec16154cc421_27", .criminal, "构成犯罪的"⟩
theorem rule_ec16154cc421_27 (x : Evidence) :
    review check_ec16154cc421_27 x = .criminal ↔ supported check_ec16154cc421_27 x :=
  supported_iff check_ec16154cc421_27 x
example : tests check_ec16154cc421_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec16154cc421_30 : Rule := ⟨"ec16154cc421_30", .criminal, "构成犯罪的"⟩
theorem rule_ec16154cc421_30 (x : Evidence) :
    review check_ec16154cc421_30 x = .criminal ↔ supported check_ec16154cc421_30 x :=
  supported_iff check_ec16154cc421_30 x
example : tests check_ec16154cc421_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e3a5f471a41_32 : Rule := ⟨"9e3a5f471a41_32", .criminal, "构成犯罪的"⟩
theorem rule_9e3a5f471a41_32 (x : Evidence) :
    review check_9e3a5f471a41_32 x = .criminal ↔ supported check_9e3a5f471a41_32 x :=
  supported_iff check_9e3a5f471a41_32 x
example : tests check_9e3a5f471a41_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_027ede070cb1_45 : Rule := ⟨"027ede070cb1_45", .criminal, "构成犯罪的"⟩
theorem rule_027ede070cb1_45 (x : Evidence) :
    review check_027ede070cb1_45 x = .criminal ↔ supported check_027ede070cb1_45 x :=
  supported_iff check_027ede070cb1_45 x
example : tests check_027ede070cb1_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8d377d02356_38 : Rule := ⟨"a8d377d02356_38", .criminal, "构成犯罪的"⟩
theorem rule_a8d377d02356_38 (x : Evidence) :
    review check_a8d377d02356_38 x = .criminal ↔ supported check_a8d377d02356_38 x :=
  supported_iff check_a8d377d02356_38 x
example : tests check_a8d377d02356_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8d377d02356_39 : Rule := ⟨"a8d377d02356_39", .criminal, "构成犯罪的"⟩
theorem rule_a8d377d02356_39 (x : Evidence) :
    review check_a8d377d02356_39 x = .criminal ↔ supported check_a8d377d02356_39 x :=
  supported_iff check_a8d377d02356_39 x
example : tests check_a8d377d02356_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a706f4520460_46 : Rule := ⟨"a706f4520460_46", .criminal, "构成犯罪的"⟩
theorem rule_a706f4520460_46 (x : Evidence) :
    review check_a706f4520460_46 x = .criminal ↔ supported check_a706f4520460_46 x :=
  supported_iff check_a706f4520460_46 x
example : tests check_a706f4520460_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a18af50f8859_48 : Rule := ⟨"a18af50f8859_48", .criminal, "构成犯罪的"⟩
theorem rule_a18af50f8859_48 (x : Evidence) :
    review check_a18af50f8859_48 x = .criminal ↔ supported check_a18af50f8859_48 x :=
  supported_iff check_a18af50f8859_48 x
example : tests check_a18af50f8859_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4f65ec0abb4_64 : Rule := ⟨"c4f65ec0abb4_64", .criminal, "构成犯罪的"⟩
theorem rule_c4f65ec0abb4_64 (x : Evidence) :
    review check_c4f65ec0abb4_64 x = .criminal ↔ supported check_c4f65ec0abb4_64 x :=
  supported_iff check_c4f65ec0abb4_64 x
example : tests check_c4f65ec0abb4_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a452a06586d9_18 : Rule := ⟨"a452a06586d9_18", .criminal, "构成犯罪的"⟩
theorem rule_a452a06586d9_18 (x : Evidence) :
    review check_a452a06586d9_18 x = .criminal ↔ supported check_a452a06586d9_18 x :=
  supported_iff check_a452a06586d9_18 x
example : tests check_a452a06586d9_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a452a06586d9_19 : Rule := ⟨"a452a06586d9_19", .criminal, "构成犯罪的"⟩
theorem rule_a452a06586d9_19 (x : Evidence) :
    review check_a452a06586d9_19 x = .criminal ↔ supported check_a452a06586d9_19 x :=
  supported_iff check_a452a06586d9_19 x
example : tests check_a452a06586d9_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bba5986f57b5_31 : Rule := ⟨"bba5986f57b5_31", .criminal, "构成犯罪的"⟩
theorem rule_bba5986f57b5_31 (x : Evidence) :
    review check_bba5986f57b5_31 x = .criminal ↔ supported check_bba5986f57b5_31 x :=
  supported_iff check_bba5986f57b5_31 x
example : tests check_bba5986f57b5_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24f50eb6686a_27 : Rule := ⟨"24f50eb6686a_27", .criminal, "构成犯罪的"⟩
theorem rule_24f50eb6686a_27 (x : Evidence) :
    review check_24f50eb6686a_27 x = .criminal ↔ supported check_24f50eb6686a_27 x :=
  supported_iff check_24f50eb6686a_27 x
example : tests check_24f50eb6686a_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc53312064fc_59 : Rule := ⟨"dc53312064fc_59", .criminal, "构成犯罪的"⟩
theorem rule_dc53312064fc_59 (x : Evidence) :
    review check_dc53312064fc_59 x = .criminal ↔ supported check_dc53312064fc_59 x :=
  supported_iff check_dc53312064fc_59 x
example : tests check_dc53312064fc_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_cf3ea7570375_19 : Rule := ⟨"cf3ea7570375_19", .criminal, "构成犯罪的"⟩
theorem rule_cf3ea7570375_19 (x : Evidence) :
    review check_cf3ea7570375_19 x = .criminal ↔ supported check_cf3ea7570375_19 x :=
  supported_iff check_cf3ea7570375_19 x
example : tests check_cf3ea7570375_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf3ea7570375_22 : Rule := ⟨"cf3ea7570375_22", .criminal, "构成犯罪的"⟩
theorem rule_cf3ea7570375_22 (x : Evidence) :
    review check_cf3ea7570375_22 x = .criminal ↔ supported check_cf3ea7570375_22 x :=
  supported_iff check_cf3ea7570375_22 x
example : tests check_cf3ea7570375_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01e3bef050d1_59 : Rule := ⟨"01e3bef050d1_59", .criminal, "构成犯罪的"⟩
theorem rule_01e3bef050d1_59 (x : Evidence) :
    review check_01e3bef050d1_59 x = .criminal ↔ supported check_01e3bef050d1_59 x :=
  supported_iff check_01e3bef050d1_59 x
example : tests check_01e3bef050d1_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b057df54041_39 : Rule := ⟨"7b057df54041_39", .criminal, "构成犯罪的"⟩
theorem rule_7b057df54041_39 (x : Evidence) :
    review check_7b057df54041_39 x = .criminal ↔ supported check_7b057df54041_39 x :=
  supported_iff check_7b057df54041_39 x
example : tests check_7b057df54041_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4acb9d271eeb_23 : Rule := ⟨"4acb9d271eeb_23", .criminal, "构成犯罪的"⟩
theorem rule_4acb9d271eeb_23 (x : Evidence) :
    review check_4acb9d271eeb_23 x = .criminal ↔ supported check_4acb9d271eeb_23 x :=
  supported_iff check_4acb9d271eeb_23 x
example : tests check_4acb9d271eeb_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61b347cb2aa0_24 : Rule := ⟨"61b347cb2aa0_24", .criminal, "构成犯罪的"⟩
theorem rule_61b347cb2aa0_24 (x : Evidence) :
    review check_61b347cb2aa0_24 x = .criminal ↔ supported check_61b347cb2aa0_24 x :=
  supported_iff check_61b347cb2aa0_24 x
example : tests check_61b347cb2aa0_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61b347cb2aa0_25 : Rule := ⟨"61b347cb2aa0_25", .criminal, "构成犯罪的"⟩
theorem rule_61b347cb2aa0_25 (x : Evidence) :
    review check_61b347cb2aa0_25 x = .criminal ↔ supported check_61b347cb2aa0_25 x :=
  supported_iff check_61b347cb2aa0_25 x
example : tests check_61b347cb2aa0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e51f296a882d_10 : Rule := ⟨"e51f296a882d_10", .judicial, "构成犯罪的"⟩
theorem rule_e51f296a882d_10 (x : Evidence) :
    review check_e51f296a882d_10 x = .judicial ↔ supported check_e51f296a882d_10 x :=
  supported_iff check_e51f296a882d_10 x
example : tests check_e51f296a882d_10 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8036a5a74981_27 : Rule := ⟨"8036a5a74981_27", .criminal, "构成犯罪的"⟩
theorem rule_8036a5a74981_27 (x : Evidence) :
    review check_8036a5a74981_27 x = .criminal ↔ supported check_8036a5a74981_27 x :=
  supported_iff check_8036a5a74981_27 x
example : tests check_8036a5a74981_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3808cc90842_46 : Rule := ⟨"a3808cc90842_46", .criminal, "构成犯罪的"⟩
theorem rule_a3808cc90842_46 (x : Evidence) :
    review check_a3808cc90842_46 x = .criminal ↔ supported check_a3808cc90842_46 x :=
  supported_iff check_a3808cc90842_46 x
example : tests check_a3808cc90842_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dbdd09f77f2_19 : Rule := ⟨"1dbdd09f77f2_19", .criminal, "构成犯罪的"⟩
theorem rule_1dbdd09f77f2_19 (x : Evidence) :
    review check_1dbdd09f77f2_19 x = .criminal ↔ supported check_1dbdd09f77f2_19 x :=
  supported_iff check_1dbdd09f77f2_19 x
example : tests check_1dbdd09f77f2_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
