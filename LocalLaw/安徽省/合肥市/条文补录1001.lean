import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_acefd529c497_47 : Rule := ⟨"acefd529c497_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_acefd529c497_47 (x : Evidence) :
    review check_acefd529c497_47 x = .follow ↔ supported check_acefd529c497_47 x :=
  supported_iff check_acefd529c497_47 x
example : tests check_acefd529c497_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f42f52b7c44c_23 : Rule := ⟨"f42f52b7c44c_23", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f42f52b7c44c_23 (x : Evidence) :
    review check_f42f52b7c44c_23 x = .follow ↔ supported check_f42f52b7c44c_23 x :=
  supported_iff check_f42f52b7c44c_23 x
example : tests check_f42f52b7c44c_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第二十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8d9ba4f5e1fb_21 : Rule := ⟨"8d9ba4f5e1fb_21", .regulations, "法律、法规另有规定的"⟩
theorem rule_8d9ba4f5e1fb_21 (x : Evidence) :
    review check_8d9ba4f5e1fb_21 x = .follow ↔ supported check_8d9ba4f5e1fb_21 x :=
  supported_iff check_8d9ba4f5e1fb_21 x
example : tests check_8d9ba4f5e1fb_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十四条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8d9ba4f5e1fb_34 : Rule := ⟨"8d9ba4f5e1fb_34", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_8d9ba4f5e1fb_34 (x : Evidence) :
    review check_8d9ba4f5e1fb_34 x = .follow ↔ supported check_8d9ba4f5e1fb_34 x :=
  supported_iff check_8d9ba4f5e1fb_34 x
example : tests check_8d9ba4f5e1fb_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d9ba4f5e1fb_36 : Rule := ⟨"8d9ba4f5e1fb_36", .criminal, "构成犯罪的"⟩
theorem rule_8d9ba4f5e1fb_36 (x : Evidence) :
    review check_8d9ba4f5e1fb_36 x = .criminal ↔ supported check_8d9ba4f5e1fb_36 x :=
  supported_iff check_8d9ba4f5e1fb_36 x
example : tests check_8d9ba4f5e1fb_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d9ba4f5e1fb_37 : Rule := ⟨"8d9ba4f5e1fb_37", .criminal, "构成犯罪的"⟩
theorem rule_8d9ba4f5e1fb_37 (x : Evidence) :
    review check_8d9ba4f5e1fb_37 x = .criminal ↔ supported check_8d9ba4f5e1fb_37 x :=
  supported_iff check_8d9ba4f5e1fb_37 x
example : tests check_8d9ba4f5e1fb_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d9ba4f5e1fb_38 : Rule := ⟨"8d9ba4f5e1fb_38", .criminal, "构成犯罪的"⟩
theorem rule_8d9ba4f5e1fb_38 (x : Evidence) :
    review check_8d9ba4f5e1fb_38 x = .criminal ↔ supported check_8d9ba4f5e1fb_38 x :=
  supported_iff check_8d9ba4f5e1fb_38 x
example : tests check_8d9ba4f5e1fb_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d9ba4f5e1fb_39 : Rule := ⟨"8d9ba4f5e1fb_39", .criminal, "构成犯罪的"⟩
theorem rule_8d9ba4f5e1fb_39 (x : Evidence) :
    review check_8d9ba4f5e1fb_39 x = .criminal ↔ supported check_8d9ba4f5e1fb_39 x :=
  supported_iff check_8d9ba4f5e1fb_39 x
example : tests check_8d9ba4f5e1fb_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d615cb1ded8d_33 : Rule := ⟨"d615cb1ded8d_33", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d615cb1ded8d_33 (x : Evidence) :
    review check_d615cb1ded8d_33 x = .follow ↔ supported check_d615cb1ded8d_33 x :=
  supported_iff check_d615cb1ded8d_33 x
example : tests check_d615cb1ded8d_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0ed234e1bec3_34 : Rule := ⟨"0ed234e1bec3_34", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0ed234e1bec3_34 (x : Evidence) :
    review check_0ed234e1bec3_34 x = .follow ↔ supported check_0ed234e1bec3_34 x :=
  supported_iff check_0ed234e1bec3_34 x
example : tests check_0ed234e1bec3_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_19c55b744c7d_24 : Rule := ⟨"19c55b744c7d_24", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_19c55b744c7d_24 (x : Evidence) :
    review check_19c55b744c7d_24 x = .follow ↔ supported check_19c55b744c7d_24 x :=
  supported_iff check_19c55b744c7d_24 x
example : tests check_19c55b744c7d_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_982f50e8f9d3_21 : Rule := ⟨"982f50e8f9d3_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_982f50e8f9d3_21 (x : Evidence) :
    review check_982f50e8f9d3_21 x = .follow ↔ supported check_982f50e8f9d3_21 x :=
  supported_iff check_982f50e8f9d3_21 x
example : tests check_982f50e8f9d3_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c18dfeedc321_46 : Rule := ⟨"c18dfeedc321_46", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c18dfeedc321_46 (x : Evidence) :
    review check_c18dfeedc321_46 x = .follow ↔ supported check_c18dfeedc321_46 x :=
  supported_iff check_c18dfeedc321_46 x
example : tests check_c18dfeedc321_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7e4dea7042cf_41 : Rule := ⟨"7e4dea7042cf_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7e4dea7042cf_41 (x : Evidence) :
    review check_7e4dea7042cf_41 x = .follow ↔ supported check_7e4dea7042cf_41 x :=
  supported_iff check_7e4dea7042cf_41 x
example : tests check_7e4dea7042cf_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b6de4ce093af_32 : Rule := ⟨"b6de4ce093af_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b6de4ce093af_32 (x : Evidence) :
    review check_b6de4ce093af_32 x = .follow ↔ supported check_b6de4ce093af_32 x :=
  supported_iff check_b6de4ce093af_32 x
example : tests check_b6de4ce093af_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_26073ceee461_51 : Rule := ⟨"26073ceee461_51", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_26073ceee461_51 (x : Evidence) :
    review check_26073ceee461_51 x = .follow ↔ supported check_26073ceee461_51 x :=
  supported_iff check_26073ceee461_51 x
example : tests check_26073ceee461_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_efbf6f3cbffc_43 : Rule := ⟨"efbf6f3cbffc_43", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_efbf6f3cbffc_43 (x : Evidence) :
    review check_efbf6f3cbffc_43 x = .follow ↔ supported check_efbf6f3cbffc_43 x :=
  supported_iff check_efbf6f3cbffc_43 x
example : tests check_efbf6f3cbffc_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_218386b4a27e_22 : Rule := ⟨"218386b4a27e_22", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_218386b4a27e_22 (x : Evidence) :
    review check_218386b4a27e_22 x = .follow ↔ supported check_218386b4a27e_22 x :=
  supported_iff check_218386b4a27e_22 x
example : tests check_218386b4a27e_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_218386b4a27e_24 : Rule := ⟨"218386b4a27e_24", .criminal, "构成犯罪的"⟩
theorem rule_218386b4a27e_24 (x : Evidence) :
    review check_218386b4a27e_24 x = .criminal ↔ supported check_218386b4a27e_24 x :=
  supported_iff check_218386b4a27e_24 x
example : tests check_218386b4a27e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十五条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e1d4b77b5a38_55 : Rule := ⟨"e1d4b77b5a38_55", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_e1d4b77b5a38_55 (x : Evidence) :
    review check_e1d4b77b5a38_55 x = .follow ↔ supported check_e1d4b77b5a38_55 x :=
  supported_iff check_e1d4b77b5a38_55 x
example : tests check_e1d4b77b5a38_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1d4b77b5a38_56 : Rule := ⟨"e1d4b77b5a38_56", .criminal, "构成犯罪的"⟩
theorem rule_e1d4b77b5a38_56 (x : Evidence) :
    review check_e1d4b77b5a38_56 x = .criminal ↔ supported check_e1d4b77b5a38_56 x :=
  supported_iff check_e1d4b77b5a38_56 x
example : tests check_e1d4b77b5a38_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1d4b77b5a38_62 : Rule := ⟨"e1d4b77b5a38_62", .criminal, "构成犯罪的"⟩
theorem rule_e1d4b77b5a38_62 (x : Evidence) :
    review check_e1d4b77b5a38_62 x = .criminal ↔ supported check_e1d4b77b5a38_62 x :=
  supported_iff check_e1d4b77b5a38_62 x
example : tests check_e1d4b77b5a38_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_ee7cbd50941c_39 : Rule := ⟨"ee7cbd50941c_39", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ee7cbd50941c_39 (x : Evidence) :
    review check_ee7cbd50941c_39 x = .follow ↔ supported check_ee7cbd50941c_39 x :=
  supported_iff check_ee7cbd50941c_39 x
example : tests check_ee7cbd50941c_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee7cbd50941c_44 : Rule := ⟨"ee7cbd50941c_44", .criminal, "构成犯罪的"⟩
theorem rule_ee7cbd50941c_44 (x : Evidence) :
    review check_ee7cbd50941c_44 x = .criminal ↔ supported check_ee7cbd50941c_44 x :=
  supported_iff check_ee7cbd50941c_44 x
example : tests check_ee7cbd50941c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f953737490f_35 : Rule := ⟨"3f953737490f_35", .criminal, "构成犯罪的"⟩
theorem rule_3f953737490f_35 (x : Evidence) :
    review check_3f953737490f_35 x = .criminal ↔ supported check_3f953737490f_35 x :=
  supported_iff check_3f953737490f_35 x
example : tests check_3f953737490f_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第三十九条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_3f953737490f_39 : Rule := ⟨"3f953737490f_39", .criminal, "构成犯罪的"⟩
theorem rule_3f953737490f_39 (x : Evidence) :
    review check_3f953737490f_39 x = .criminal ↔ supported check_3f953737490f_39 x :=
  supported_iff check_3f953737490f_39 x
example : tests check_3f953737490f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f953737490f_41 : Rule := ⟨"3f953737490f_41", .criminal, "构成犯罪的"⟩
theorem rule_3f953737490f_41 (x : Evidence) :
    review check_3f953737490f_41 x = .criminal ↔ supported check_3f953737490f_41 x :=
  supported_iff check_3f953737490f_41 x
example : tests check_3f953737490f_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efcd18cdaea5_32 : Rule := ⟨"efcd18cdaea5_32", .criminal, "构成犯罪的"⟩
theorem rule_efcd18cdaea5_32 (x : Evidence) :
    review check_efcd18cdaea5_32 x = .criminal ↔ supported check_efcd18cdaea5_32 x :=
  supported_iff check_efcd18cdaea5_32 x
example : tests check_efcd18cdaea5_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_de787ca0874e_44 : Rule := ⟨"de787ca0874e_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_de787ca0874e_44 (x : Evidence) :
    review check_de787ca0874e_44 x = .follow ↔ supported check_de787ca0874e_44 x :=
  supported_iff check_de787ca0874e_44 x
example : tests check_de787ca0874e_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86919fe9a9e0_20 : Rule := ⟨"86919fe9a9e0_20", .criminal, "构成犯罪的"⟩
theorem rule_86919fe9a9e0_20 (x : Evidence) :
    review check_86919fe9a9e0_20 x = .criminal ↔ supported check_86919fe9a9e0_20 x :=
  supported_iff check_86919fe9a9e0_20 x
example : tests check_86919fe9a9e0_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市市区义务教育阶段学校规划建设的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfdb120d1332
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86919fe9a9e0_21 : Rule := ⟨"86919fe9a9e0_21", .criminal, "构成犯罪的"⟩
theorem rule_86919fe9a9e0_21 (x : Evidence) :
    review check_86919fe9a9e0_21 x = .criminal ↔ supported check_86919fe9a9e0_21 x :=
  supported_iff check_86919fe9a9e0_21 x
example : tests check_86919fe9a9e0_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_bf2c6b460b4e_48 : Rule := ⟨"bf2c6b460b4e_48", .judicial, "构成犯罪的"⟩
theorem rule_bf2c6b460b4e_48 (x : Evidence) :
    review check_bf2c6b460b4e_48 x = .judicial ↔ supported check_bf2c6b460b4e_48 x :=
  supported_iff check_bf2c6b460b4e_48 x
example : tests check_bf2c6b460b4e_48 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5a8f058c4f93_32 : Rule := ⟨"5a8f058c4f93_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5a8f058c4f93_32 (x : Evidence) :
    review check_5a8f058c4f93_32 x = .follow ↔ supported check_5a8f058c4f93_32 x :=
  supported_iff check_5a8f058c4f93_32 x
example : tests check_5a8f058c4f93_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ae5cfdd4786_18 : Rule := ⟨"0ae5cfdd4786_18", .criminal, "构成犯罪的"⟩
theorem rule_0ae5cfdd4786_18 (x : Evidence) :
    review check_0ae5cfdd4786_18 x = .criminal ↔ supported check_0ae5cfdd4786_18 x :=
  supported_iff check_0ae5cfdd4786_18 x
example : tests check_0ae5cfdd4786_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_78a127bf9176_32 : Rule := ⟨"78a127bf9176_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_78a127bf9176_32 (x : Evidence) :
    review check_78a127bf9176_32 x = .follow ↔ supported check_78a127bf9176_32 x :=
  supported_iff check_78a127bf9176_32 x
example : tests check_78a127bf9176_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十六条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c88ce677dfa7_36 : Rule := ⟨"c88ce677dfa7_36", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c88ce677dfa7_36 (x : Evidence) :
    review check_c88ce677dfa7_36 x = .follow ↔ supported check_c88ce677dfa7_36 x :=
  supported_iff check_c88ce677dfa7_36 x
example : tests check_c88ce677dfa7_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市机动车公共停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e7b7744f9
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f48c7f0b6012_29 : Rule := ⟨"f48c7f0b6012_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f48c7f0b6012_29 (x : Evidence) :
    review check_f48c7f0b6012_29 x = .follow ↔ supported check_f48c7f0b6012_29 x :=
  supported_iff check_f48c7f0b6012_29 x
example : tests check_f48c7f0b6012_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9fa3009e1518_23 : Rule := ⟨"9fa3009e1518_23", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9fa3009e1518_23 (x : Evidence) :
    review check_9fa3009e1518_23 x = .follow ↔ supported check_9fa3009e1518_23 x :=
  supported_iff check_9fa3009e1518_23 x
example : tests check_9fa3009e1518_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283621907602
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_673b14dd35ed_29 : Rule := ⟨"673b14dd35ed_29", .criminal, "构成犯罪的"⟩
theorem rule_673b14dd35ed_29 (x : Evidence) :
    review check_673b14dd35ed_29 x = .criminal ↔ supported check_673b14dd35ed_29 x :=
  supported_iff check_673b14dd35ed_29 x
example : tests check_673b14dd35ed_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f508ca6ec35_29 : Rule := ⟨"5f508ca6ec35_29", .criminal, "构成犯罪的"⟩
theorem rule_5f508ca6ec35_29 (x : Evidence) :
    review check_5f508ca6ec35_29 x = .criminal ↔ supported check_5f508ca6ec35_29 x :=
  supported_iff check_5f508ca6ec35_29 x
example : tests check_5f508ca6ec35_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f508ca6ec35_31 : Rule := ⟨"5f508ca6ec35_31", .criminal, "构成犯罪的"⟩
theorem rule_5f508ca6ec35_31 (x : Evidence) :
    review check_5f508ca6ec35_31 x = .criminal ↔ supported check_5f508ca6ec35_31 x :=
  supported_iff check_5f508ca6ec35_31 x
example : tests check_5f508ca6ec35_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6737056e579_41 : Rule := ⟨"c6737056e579_41", .criminal, "构成犯罪的"⟩
theorem rule_c6737056e579_41 (x : Evidence) :
    review check_c6737056e579_41 x = .criminal ↔ supported check_c6737056e579_41 x :=
  supported_iff check_c6737056e579_41 x
example : tests check_c6737056e579_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_537a7c9d3a5a_36 : Rule := ⟨"537a7c9d3a5a_36", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_537a7c9d3a5a_36 (x : Evidence) :
    review check_537a7c9d3a5a_36 x = .follow ↔ supported check_537a7c9d3a5a_36 x :=
  supported_iff check_537a7c9d3a5a_36 x
example : tests check_537a7c9d3a5a_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_d236f17a97c9_52 : Rule := ⟨"d236f17a97c9_52", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d236f17a97c9_52 (x : Evidence) :
    review check_d236f17a97c9_52 x = .follow ↔ supported check_d236f17a97c9_52 x :=
  supported_iff check_d236f17a97c9_52 x
example : tests check_d236f17a97c9_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_4538fa36d0d2_16 : Rule := ⟨"4538fa36d0d2_16", .criminal, "构成犯罪的"⟩
theorem rule_4538fa36d0d2_16 (x : Evidence) :
    review check_4538fa36d0d2_16 x = .criminal ↔ supported check_4538fa36d0d2_16 x :=
  supported_iff check_4538fa36d0d2_16 x
example : tests check_4538fa36d0d2_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae2344198
原文节选
第十九条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4538fa36d0d2_19 : Rule := ⟨"4538fa36d0d2_19", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4538fa36d0d2_19 (x : Evidence) :
    review check_4538fa36d0d2_19 x = .follow ↔ supported check_4538fa36d0d2_19 x :=
  supported_iff check_4538fa36d0d2_19 x
example : tests check_4538fa36d0d2_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4025f028eb97_38 : Rule := ⟨"4025f028eb97_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4025f028eb97_38 (x : Evidence) :
    review check_4025f028eb97_38 x = .follow ↔ supported check_4025f028eb97_38 x :=
  supported_iff check_4025f028eb97_38 x
example : tests check_4025f028eb97_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4025f028eb97_42 : Rule := ⟨"4025f028eb97_42", .criminal, "构成犯罪的"⟩
theorem rule_4025f028eb97_42 (x : Evidence) :
    review check_4025f028eb97_42 x = .criminal ↔ supported check_4025f028eb97_42 x :=
  supported_iff check_4025f028eb97_42 x
example : tests check_4025f028eb97_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十六条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4563cd8632d4_26 : Rule := ⟨"4563cd8632d4_26", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_4563cd8632d4_26 (x : Evidence) :
    review check_4563cd8632d4_26 x = .follow ↔ supported check_4563cd8632d4_26 x :=
  supported_iff check_4563cd8632d4_26 x
example : tests check_4563cd8632d4_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4563cd8632d4_30 : Rule := ⟨"4563cd8632d4_30", .criminal, "构成犯罪的"⟩
theorem rule_4563cd8632d4_30 (x : Evidence) :
    review check_4563cd8632d4_30 x = .criminal ↔ supported check_4563cd8632d4_30 x :=
  supported_iff check_4563cd8632d4_30 x
example : tests check_4563cd8632d4_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e29b95f24a95_29 : Rule := ⟨"e29b95f24a95_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e29b95f24a95_29 (x : Evidence) :
    review check_e29b95f24a95_29 x = .follow ↔ supported check_e29b95f24a95_29 x :=
  supported_iff check_e29b95f24a95_29 x
example : tests check_e29b95f24a95_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f5d3abf38a96_52 : Rule := ⟨"f5d3abf38a96_52", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f5d3abf38a96_52 (x : Evidence) :
    review check_f5d3abf38a96_52 x = .follow ↔ supported check_f5d3abf38a96_52 x :=
  supported_iff check_f5d3abf38a96_52 x
example : tests check_f5d3abf38a96_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第五十四条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_70211215ceab_54 : Rule := ⟨"70211215ceab_54", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_70211215ceab_54 (x : Evidence) :
    review check_70211215ceab_54 x = .follow ↔ supported check_70211215ceab_54 x :=
  supported_iff check_70211215ceab_54 x
example : tests check_70211215ceab_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a761f4bb454d_27 : Rule := ⟨"a761f4bb454d_27", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a761f4bb454d_27 (x : Evidence) :
    review check_a761f4bb454d_27 x = .follow ↔ supported check_a761f4bb454d_27 x :=
  supported_iff check_a761f4bb454d_27 x
example : tests check_a761f4bb454d_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a377b3df02c0_32 : Rule := ⟨"a377b3df02c0_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a377b3df02c0_32 (x : Evidence) :
    review check_a377b3df02c0_32 x = .follow ↔ supported check_a377b3df02c0_32 x :=
  supported_iff check_a377b3df02c0_32 x
example : tests check_a377b3df02c0_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
