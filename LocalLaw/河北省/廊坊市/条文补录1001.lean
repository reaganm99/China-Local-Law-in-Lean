import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6dcb20bf463_64 : Rule := ⟨"e6dcb20bf463_64", .criminal, "构成犯罪的"⟩
theorem rule_e6dcb20bf463_64 (x : Evidence) :
    review check_e6dcb20bf463_64 x = .criminal ↔ supported check_e6dcb20bf463_64 x :=
  supported_iff check_e6dcb20bf463_64 x
example : tests check_e6dcb20bf463_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6dcb20bf463_65 : Rule := ⟨"e6dcb20bf463_65", .criminal, "构成犯罪的"⟩
theorem rule_e6dcb20bf463_65 (x : Evidence) :
    review check_e6dcb20bf463_65 x = .criminal ↔ supported check_e6dcb20bf463_65 x :=
  supported_iff check_e6dcb20bf463_65 x
example : tests check_e6dcb20bf463_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6dcb20bf463_66 : Rule := ⟨"e6dcb20bf463_66", .criminal, "构成犯罪的"⟩
theorem rule_e6dcb20bf463_66 (x : Evidence) :
    review check_e6dcb20bf463_66 x = .criminal ↔ supported check_e6dcb20bf463_66 x :=
  supported_iff check_e6dcb20bf463_66 x
example : tests check_e6dcb20bf463_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6dcb20bf463_67 : Rule := ⟨"e6dcb20bf463_67", .criminal, "构成犯罪的"⟩
theorem rule_e6dcb20bf463_67 (x : Evidence) :
    review check_e6dcb20bf463_67 x = .criminal ↔ supported check_e6dcb20bf463_67 x :=
  supported_iff check_e6dcb20bf463_67 x
example : tests check_e6dcb20bf463_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第六十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e6dcb20bf463_69 : Rule := ⟨"e6dcb20bf463_69", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_e6dcb20bf463_69 (x : Evidence) :
    review check_e6dcb20bf463_69 x = .follow ↔ supported check_e6dcb20bf463_69 x :=
  supported_iff check_e6dcb20bf463_69 x
example : tests check_e6dcb20bf463_69 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c37eababe586_32 : Rule := ⟨"c37eababe586_32", .criminal, "构成犯罪的"⟩
theorem rule_c37eababe586_32 (x : Evidence) :
    review check_c37eababe586_32 x = .criminal ↔ supported check_c37eababe586_32 x :=
  supported_iff check_c37eababe586_32 x
example : tests check_c37eababe586_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33cafc872240_43 : Rule := ⟨"33cafc872240_43", .criminal, "构成犯罪的"⟩
theorem rule_33cafc872240_43 (x : Evidence) :
    review check_33cafc872240_43 x = .criminal ↔ supported check_33cafc872240_43 x :=
  supported_iff check_33cafc872240_43 x
example : tests check_33cafc872240_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_33cafc872240_44 : Rule := ⟨"33cafc872240_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_33cafc872240_44 (x : Evidence) :
    review check_33cafc872240_44 x = .follow ↔ supported check_33cafc872240_44 x :=
  supported_iff check_33cafc872240_44 x
example : tests check_33cafc872240_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_863980df5f08_40 : Rule := ⟨"863980df5f08_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_863980df5f08_40 (x : Evidence) :
    review check_863980df5f08_40 x = .follow ↔ supported check_863980df5f08_40 x :=
  supported_iff check_863980df5f08_40 x
example : tests check_863980df5f08_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_863980df5f08_43 : Rule := ⟨"863980df5f08_43", .criminal, "构成犯罪的"⟩
theorem rule_863980df5f08_43 (x : Evidence) :
    review check_863980df5f08_43 x = .criminal ↔ supported check_863980df5f08_43 x :=
  supported_iff check_863980df5f08_43 x
example : tests check_863980df5f08_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3fee6be7c462_46 : Rule := ⟨"3fee6be7c462_46", .criminal, "构成犯罪的"⟩
theorem rule_3fee6be7c462_46 (x : Evidence) :
    review check_3fee6be7c462_46 x = .criminal ↔ supported check_3fee6be7c462_46 x :=
  supported_iff check_3fee6be7c462_46 x
example : tests check_3fee6be7c462_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3fee6be7c462_47 : Rule := ⟨"3fee6be7c462_47", .criminal, "构成犯罪的"⟩
theorem rule_3fee6be7c462_47 (x : Evidence) :
    review check_3fee6be7c462_47 x = .criminal ↔ supported check_3fee6be7c462_47 x :=
  supported_iff check_3fee6be7c462_47 x
example : tests check_3fee6be7c462_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed712c418b8c_32 : Rule := ⟨"ed712c418b8c_32", .criminal, "构成犯罪的"⟩
theorem rule_ed712c418b8c_32 (x : Evidence) :
    review check_ed712c418b8c_32 x = .criminal ↔ supported check_ed712c418b8c_32 x :=
  supported_iff check_ed712c418b8c_32 x
example : tests check_ed712c418b8c_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b42560fa6aa_45 : Rule := ⟨"7b42560fa6aa_45", .criminal, "构成犯罪的"⟩
theorem rule_7b42560fa6aa_45 (x : Evidence) :
    review check_7b42560fa6aa_45 x = .criminal ↔ supported check_7b42560fa6aa_45 x :=
  supported_iff check_7b42560fa6aa_45 x
example : tests check_7b42560fa6aa_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17ad3fe628fc_39 : Rule := ⟨"17ad3fe628fc_39", .criminal, "构成犯罪的"⟩
theorem rule_17ad3fe628fc_39 (x : Evidence) :
    review check_17ad3fe628fc_39 x = .criminal ↔ supported check_17ad3fe628fc_39 x :=
  supported_iff check_17ad3fe628fc_39 x
example : tests check_17ad3fe628fc_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_17ad3fe628fc_40 : Rule := ⟨"17ad3fe628fc_40", .regulations, "违反本条例规定的其他行为，法律、法规有法律责任规定的"⟩
theorem rule_17ad3fe628fc_40 (x : Evidence) :
    review check_17ad3fe628fc_40 x = .follow ↔ supported check_17ad3fe628fc_40 x :=
  supported_iff check_17ad3fe628fc_40 x
example : tests check_17ad3fe628fc_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f974640b952f_45 : Rule := ⟨"f974640b952f_45", .criminal, "构成犯罪的"⟩
theorem rule_f974640b952f_45 (x : Evidence) :
    review check_f974640b952f_45 x = .criminal ↔ supported check_f974640b952f_45 x :=
  supported_iff check_f974640b952f_45 x
example : tests check_f974640b952f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e347f538f52d_24 : Rule := ⟨"e347f538f52d_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e347f538f52d_24 (x : Evidence) :
    review check_e347f538f52d_24 x = .follow ↔ supported check_e347f538f52d_24 x :=
  supported_iff check_e347f538f52d_24 x
example : tests check_e347f538f52d_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0b9aacd1562_37 : Rule := ⟨"f0b9aacd1562_37", .criminal, "构成犯罪的"⟩
theorem rule_f0b9aacd1562_37 (x : Evidence) :
    review check_f0b9aacd1562_37 x = .criminal ↔ supported check_f0b9aacd1562_37 x :=
  supported_iff check_f0b9aacd1562_37 x
example : tests check_f0b9aacd1562_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0b9aacd1562_38 : Rule := ⟨"f0b9aacd1562_38", .criminal, "构成犯罪的"⟩
theorem rule_f0b9aacd1562_38 (x : Evidence) :
    review check_f0b9aacd1562_38 x = .criminal ↔ supported check_f0b9aacd1562_38 x :=
  supported_iff check_f0b9aacd1562_38 x
example : tests check_f0b9aacd1562_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f0b9aacd1562_39 : Rule := ⟨"f0b9aacd1562_39", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_f0b9aacd1562_39 (x : Evidence) :
    review check_f0b9aacd1562_39 x = .follow ↔ supported check_f0b9aacd1562_39 x :=
  supported_iff check_f0b9aacd1562_39 x
example : tests check_f0b9aacd1562_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_47fff0524dc5_49 : Rule := ⟨"47fff0524dc5_49", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_47fff0524dc5_49 (x : Evidence) :
    review check_47fff0524dc5_49 x = .follow ↔ supported check_47fff0524dc5_49 x :=
  supported_iff check_47fff0524dc5_49 x
example : tests check_47fff0524dc5_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47fff0524dc5_51 : Rule := ⟨"47fff0524dc5_51", .criminal, "构成犯罪的"⟩
theorem rule_47fff0524dc5_51 (x : Evidence) :
    review check_47fff0524dc5_51 x = .criminal ↔ supported check_47fff0524dc5_51 x :=
  supported_iff check_47fff0524dc5_51 x
example : tests check_47fff0524dc5_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有责任规定的，从其规定。
法律法规转致
-/
def check_c3fdeebea18a_21 : Rule := ⟨"c3fdeebea18a_21", .regulations, "违反本条例规定的行为，法律、法规已有责任规定的"⟩
theorem rule_c3fdeebea18a_21 (x : Evidence) :
    review check_c3fdeebea18a_21 x = .follow ↔ supported check_c3fdeebea18a_21 x :=
  supported_iff check_c3fdeebea18a_21 x
example : tests check_c3fdeebea18a_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
