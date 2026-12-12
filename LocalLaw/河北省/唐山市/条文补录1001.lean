import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1880feb9a82f_48 : Rule := ⟨"1880feb9a82f_48", .criminal, "构成犯罪的"⟩
theorem rule_1880feb9a82f_48 (x : Evidence) :
    review check_1880feb9a82f_48 x = .criminal ↔ supported check_1880feb9a82f_48 x :=
  supported_iff check_1880feb9a82f_48 x
example : tests check_1880feb9a82f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_138f7bc1137a_35 : Rule := ⟨"138f7bc1137a_35", .criminal, "构成犯罪的"⟩
theorem rule_138f7bc1137a_35 (x : Evidence) :
    review check_138f7bc1137a_35 x = .criminal ↔ supported check_138f7bc1137a_35 x :=
  supported_iff check_138f7bc1137a_35 x
example : tests check_138f7bc1137a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0e297951f33_27 : Rule := ⟨"e0e297951f33_27", .criminal, "构成犯罪的"⟩
theorem rule_e0e297951f33_27 (x : Evidence) :
    review check_e0e297951f33_27 x = .criminal ↔ supported check_e0e297951f33_27 x :=
  supported_iff check_e0e297951f33_27 x
example : tests check_e0e297951f33_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d91180beef9_63 : Rule := ⟨"7d91180beef9_63", .criminal, "构成犯罪的"⟩
theorem rule_7d91180beef9_63 (x : Evidence) :
    review check_7d91180beef9_63 x = .criminal ↔ supported check_7d91180beef9_63 x :=
  supported_iff check_7d91180beef9_63 x
example : tests check_7d91180beef9_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ac3e881e7463_38 : Rule := ⟨"ac3e881e7463_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ac3e881e7463_38 (x : Evidence) :
    review check_ac3e881e7463_38 x = .follow ↔ supported check_ac3e881e7463_38 x :=
  supported_iff check_ac3e881e7463_38 x
example : tests check_ac3e881e7463_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_339beb2e424b_44 : Rule := ⟨"339beb2e424b_44", .criminal, "构成犯罪的"⟩
theorem rule_339beb2e424b_44 (x : Evidence) :
    review check_339beb2e424b_44 x = .criminal ↔ supported check_339beb2e424b_44 x :=
  supported_iff check_339beb2e424b_44 x
example : tests check_339beb2e424b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_314aa3062457_26 : Rule := ⟨"314aa3062457_26", .criminal, "构成犯罪的"⟩
theorem rule_314aa3062457_26 (x : Evidence) :
    review check_314aa3062457_26 x = .criminal ↔ supported check_314aa3062457_26 x :=
  supported_iff check_314aa3062457_26 x
example : tests check_314aa3062457_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第八十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_67ab0d795a1d_82 : Rule := ⟨"67ab0d795a1d_82", .regulations, "法律、法规另有规定的"⟩
theorem rule_67ab0d795a1d_82 (x : Evidence) :
    review check_67ab0d795a1d_82 x = .follow ↔ supported check_67ab0d795a1d_82 x :=
  supported_iff check_67ab0d795a1d_82 x
example : tests check_67ab0d795a1d_82 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f7c494d0a49_59 : Rule := ⟨"8f7c494d0a49_59", .criminal, "构成犯罪的"⟩
theorem rule_8f7c494d0a49_59 (x : Evidence) :
    review check_8f7c494d0a49_59 x = .criminal ↔ supported check_8f7c494d0a49_59 x :=
  supported_iff check_8f7c494d0a49_59 x
example : tests check_8f7c494d0a49_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f7c494d0a49_60 : Rule := ⟨"8f7c494d0a49_60", .criminal, "构成犯罪的"⟩
theorem rule_8f7c494d0a49_60 (x : Evidence) :
    review check_8f7c494d0a49_60 x = .criminal ↔ supported check_8f7c494d0a49_60 x :=
  supported_iff check_8f7c494d0a49_60 x
example : tests check_8f7c494d0a49_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c9bd2872cb0_38 : Rule := ⟨"2c9bd2872cb0_38", .criminal, "构成犯罪的"⟩
theorem rule_2c9bd2872cb0_38 (x : Evidence) :
    review check_2c9bd2872cb0_38 x = .criminal ↔ supported check_2c9bd2872cb0_38 x :=
  supported_iff check_2c9bd2872cb0_38 x
example : tests check_2c9bd2872cb0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a6112abb562_43 : Rule := ⟨"5a6112abb562_43", .criminal, "构成犯罪的"⟩
theorem rule_5a6112abb562_43 (x : Evidence) :
    review check_5a6112abb562_43 x = .criminal ↔ supported check_5a6112abb562_43 x :=
  supported_iff check_5a6112abb562_43 x
example : tests check_5a6112abb562_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30e7bc99428b_19 : Rule := ⟨"30e7bc99428b_19", .criminal, "构成犯罪的"⟩
theorem rule_30e7bc99428b_19 (x : Evidence) :
    review check_30e7bc99428b_19 x = .criminal ↔ supported check_30e7bc99428b_19 x :=
  supported_iff check_30e7bc99428b_19 x
example : tests check_30e7bc99428b_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_935e61382b9c_47 : Rule := ⟨"935e61382b9c_47", .criminal, "构成犯罪的"⟩
theorem rule_935e61382b9c_47 (x : Evidence) :
    review check_935e61382b9c_47 x = .criminal ↔ supported check_935e61382b9c_47 x :=
  supported_iff check_935e61382b9c_47 x
example : tests check_935e61382b9c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b49eaeb42fd1_17 : Rule := ⟨"b49eaeb42fd1_17", .criminal, "构成犯罪的"⟩
theorem rule_b49eaeb42fd1_17 (x : Evidence) :
    review check_b49eaeb42fd1_17 x = .criminal ↔ supported check_b49eaeb42fd1_17 x :=
  supported_iff check_b49eaeb42fd1_17 x
example : tests check_b49eaeb42fd1_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b49eaeb42fd1_20 : Rule := ⟨"b49eaeb42fd1_20", .criminal, "构成犯罪的"⟩
theorem rule_b49eaeb42fd1_20 (x : Evidence) :
    review check_b49eaeb42fd1_20 x = .criminal ↔ supported check_b49eaeb42fd1_20 x :=
  supported_iff check_b49eaeb42fd1_20 x
example : tests check_b49eaeb42fd1_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第四十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_0630051f09c8_47 : Rule := ⟨"0630051f09c8_47", .regulations, "法律、法规另有规定的"⟩
theorem rule_0630051f09c8_47 (x : Evidence) :
    review check_0630051f09c8_47 x = .follow ↔ supported check_0630051f09c8_47 x :=
  supported_iff check_0630051f09c8_47 x
example : tests check_0630051f09c8_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0630051f09c8_48 : Rule := ⟨"0630051f09c8_48", .criminal, "构成犯罪的"⟩
theorem rule_0630051f09c8_48 (x : Evidence) :
    review check_0630051f09c8_48 x = .criminal ↔ supported check_0630051f09c8_48 x :=
  supported_iff check_0630051f09c8_48 x
example : tests check_0630051f09c8_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c63d367dcba8_21 : Rule := ⟨"c63d367dcba8_21", .criminal, "构成犯罪的"⟩
theorem rule_c63d367dcba8_21 (x : Evidence) :
    review check_c63d367dcba8_21 x = .criminal ↔ supported check_c63d367dcba8_21 x :=
  supported_iff check_c63d367dcba8_21 x
example : tests check_c63d367dcba8_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ee9238dac74_26 : Rule := ⟨"1ee9238dac74_26", .criminal, "构成犯罪的"⟩
theorem rule_1ee9238dac74_26 (x : Evidence) :
    review check_1ee9238dac74_26 x = .criminal ↔ supported check_1ee9238dac74_26 x :=
  supported_iff check_1ee9238dac74_26 x
example : tests check_1ee9238dac74_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ee9238dac74_27 : Rule := ⟨"1ee9238dac74_27", .criminal, "构成犯罪的"⟩
theorem rule_1ee9238dac74_27 (x : Evidence) :
    review check_1ee9238dac74_27 x = .criminal ↔ supported check_1ee9238dac74_27 x :=
  supported_iff check_1ee9238dac74_27 x
example : tests check_1ee9238dac74_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e9999bb8be1_29 : Rule := ⟨"1e9999bb8be1_29", .criminal, "构成犯罪的"⟩
theorem rule_1e9999bb8be1_29 (x : Evidence) :
    review check_1e9999bb8be1_29 x = .criminal ↔ supported check_1e9999bb8be1_29 x :=
  supported_iff check_1e9999bb8be1_29 x
example : tests check_1e9999bb8be1_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aabb976844c2_13 : Rule := ⟨"aabb976844c2_13", .criminal, "构成犯罪的"⟩
theorem rule_aabb976844c2_13 (x : Evidence) :
    review check_aabb976844c2_13 x = .criminal ↔ supported check_aabb976844c2_13 x :=
  supported_iff check_aabb976844c2_13 x
example : tests check_aabb976844c2_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a147b275d23_27 : Rule := ⟨"7a147b275d23_27", .criminal, "构成犯罪的"⟩
theorem rule_7a147b275d23_27 (x : Evidence) :
    review check_7a147b275d23_27 x = .criminal ↔ supported check_7a147b275d23_27 x :=
  supported_iff check_7a147b275d23_27 x
example : tests check_7a147b275d23_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7a147b275d23_31 : Rule := ⟨"7a147b275d23_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7a147b275d23_31 (x : Evidence) :
    review check_7a147b275d23_31 x = .follow ↔ supported check_7a147b275d23_31 x :=
  supported_iff check_7a147b275d23_31 x
example : tests check_7a147b275d23_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第八十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25c00395baee_84 : Rule := ⟨"25c00395baee_84", .criminal, "构成犯罪的"⟩
theorem rule_25c00395baee_84 (x : Evidence) :
    review check_25c00395baee_84 x = .criminal ↔ supported check_25c00395baee_84 x :=
  supported_iff check_25c00395baee_84 x
example : tests check_25c00395baee_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第八十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25c00395baee_88 : Rule := ⟨"25c00395baee_88", .criminal, "构成犯罪的"⟩
theorem rule_25c00395baee_88 (x : Evidence) :
    review check_25c00395baee_88 x = .criminal ↔ supported check_25c00395baee_88 x :=
  supported_iff check_25c00395baee_88 x
example : tests check_25c00395baee_88 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9474c35c808_47 : Rule := ⟨"f9474c35c808_47", .criminal, "构成犯罪的"⟩
theorem rule_f9474c35c808_47 (x : Evidence) :
    review check_f9474c35c808_47 x = .criminal ↔ supported check_f9474c35c808_47 x :=
  supported_iff check_f9474c35c808_47 x
example : tests check_f9474c35c808_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a34b40b41280_53 : Rule := ⟨"a34b40b41280_53", .criminal, "构成犯罪的"⟩
theorem rule_a34b40b41280_53 (x : Evidence) :
    review check_a34b40b41280_53 x = .criminal ↔ supported check_a34b40b41280_53 x :=
  supported_iff check_a34b40b41280_53 x
example : tests check_a34b40b41280_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a34b40b41280_54 : Rule := ⟨"a34b40b41280_54", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a34b40b41280_54 (x : Evidence) :
    review check_a34b40b41280_54 x = .follow ↔ supported check_a34b40b41280_54 x :=
  supported_iff check_a34b40b41280_54 x
example : tests check_a34b40b41280_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6489091798a8_30 : Rule := ⟨"6489091798a8_30", .criminal, "构成犯罪的"⟩
theorem rule_6489091798a8_30 (x : Evidence) :
    review check_6489091798a8_30 x = .criminal ↔ supported check_6489091798a8_30 x :=
  supported_iff check_6489091798a8_30 x
example : tests check_6489091798a8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_481b91635ff2_36 : Rule := ⟨"481b91635ff2_36", .criminal, "构成犯罪的"⟩
theorem rule_481b91635ff2_36 (x : Evidence) :
    review check_481b91635ff2_36 x = .criminal ↔ supported check_481b91635ff2_36 x :=
  supported_iff check_481b91635ff2_36 x
example : tests check_481b91635ff2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81ba530044de_49 : Rule := ⟨"81ba530044de_49", .criminal, "构成犯罪的"⟩
theorem rule_81ba530044de_49 (x : Evidence) :
    review check_81ba530044de_49 x = .criminal ↔ supported check_81ba530044de_49 x :=
  supported_iff check_81ba530044de_49 x
example : tests check_81ba530044de_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b15441ca0f6_17 : Rule := ⟨"6b15441ca0f6_17", .criminal, "构成犯罪的"⟩
theorem rule_6b15441ca0f6_17 (x : Evidence) :
    review check_6b15441ca0f6_17 x = .criminal ↔ supported check_6b15441ca0f6_17 x :=
  supported_iff check_6b15441ca0f6_17 x
example : tests check_6b15441ca0f6_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
