import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第九十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_942a65b11222_90 : Rule := ⟨"942a65b11222_90", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_942a65b11222_90 (x : Evidence) :
    review check_942a65b11222_90 x = .follow ↔ supported check_942a65b11222_90 x :=
  supported_iff check_942a65b11222_90 x
example : tests check_942a65b11222_90 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第四十五条（节选）　违反本条例的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bdb3d05b3392_45 : Rule := ⟨"bdb3d05b3392_45", .administrative, "违反本条例的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_bdb3d05b3392_45 (x : Evidence) :
    review check_bdb3d05b3392_45 x = .follow ↔ supported check_bdb3d05b3392_45 x :=
  supported_iff check_bdb3d05b3392_45 x
example : tests check_bdb3d05b3392_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十六条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_90dd1051502b_36 : Rule := ⟨"90dd1051502b_36", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_90dd1051502b_36 (x : Evidence) :
    review check_90dd1051502b_36 x = .follow ↔ supported check_90dd1051502b_36 x :=
  supported_iff check_90dd1051502b_36 x
example : tests check_90dd1051502b_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90dd1051502b_58 : Rule := ⟨"90dd1051502b_58", .criminal, "构成犯罪的"⟩
theorem rule_90dd1051502b_58 (x : Evidence) :
    review check_90dd1051502b_58 x = .criminal ↔ supported check_90dd1051502b_58 x :=
  supported_iff check_90dd1051502b_58 x
example : tests check_90dd1051502b_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d8e0b707c23_65 : Rule := ⟨"3d8e0b707c23_65", .criminal, "构成犯罪的"⟩
theorem rule_3d8e0b707c23_65 (x : Evidence) :
    review check_3d8e0b707c23_65 x = .criminal ↔ supported check_3d8e0b707c23_65 x :=
  supported_iff check_3d8e0b707c23_65 x
example : tests check_3d8e0b707c23_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第六十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_3d8e0b707c23_67 : Rule := ⟨"3d8e0b707c23_67", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_3d8e0b707c23_67 (x : Evidence) :
    review check_3d8e0b707c23_67 x = .follow ↔ supported check_3d8e0b707c23_67 x :=
  supported_iff check_3d8e0b707c23_67 x
example : tests check_3d8e0b707c23_67 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a8640773da2_39 : Rule := ⟨"9a8640773da2_39", .criminal, "构成犯罪的"⟩
theorem rule_9a8640773da2_39 (x : Evidence) :
    review check_9a8640773da2_39 x = .criminal ↔ supported check_9a8640773da2_39 x :=
  supported_iff check_9a8640773da2_39 x
example : tests check_9a8640773da2_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_66410aa3f088_42 : Rule := ⟨"66410aa3f088_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_66410aa3f088_42 (x : Evidence) :
    review check_66410aa3f088_42 x = .follow ↔ supported check_66410aa3f088_42 x :=
  supported_iff check_66410aa3f088_42 x
example : tests check_66410aa3f088_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_0dc05f45e9b9_27 : Rule := ⟨"0dc05f45e9b9_27", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_0dc05f45e9b9_27 (x : Evidence) :
    review check_0dc05f45e9b9_27 x = .follow ↔ supported check_0dc05f45e9b9_27 x :=
  supported_iff check_0dc05f45e9b9_27 x
example : tests check_0dc05f45e9b9_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八十七条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_115f71d614de_87 : Rule := ⟨"115f71d614de_87", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_115f71d614de_87 (x : Evidence) :
    review check_115f71d614de_87 x = .criminal ↔ supported check_115f71d614de_87 x :=
  supported_iff check_115f71d614de_87 x
example : tests check_115f71d614de_87 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7b73e7fdc556_37 : Rule := ⟨"7b73e7fdc556_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7b73e7fdc556_37 (x : Evidence) :
    review check_7b73e7fdc556_37 x = .follow ↔ supported check_7b73e7fdc556_37 x :=
  supported_iff check_7b73e7fdc556_37 x
example : tests check_7b73e7fdc556_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b73e7fdc556_38 : Rule := ⟨"7b73e7fdc556_38", .criminal, "构成犯罪的"⟩
theorem rule_7b73e7fdc556_38 (x : Evidence) :
    review check_7b73e7fdc556_38 x = .criminal ↔ supported check_7b73e7fdc556_38 x :=
  supported_iff check_7b73e7fdc556_38 x
example : tests check_7b73e7fdc556_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b73e7fdc556_41 : Rule := ⟨"7b73e7fdc556_41", .criminal, "构成犯罪的"⟩
theorem rule_7b73e7fdc556_41 (x : Evidence) :
    review check_7b73e7fdc556_41 x = .criminal ↔ supported check_7b73e7fdc556_41 x :=
  supported_iff check_7b73e7fdc556_41 x
example : tests check_7b73e7fdc556_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9aa1d2537adf_42 : Rule := ⟨"9aa1d2537adf_42", .judicial, "构成犯罪的"⟩
theorem rule_9aa1d2537adf_42 (x : Evidence) :
    review check_9aa1d2537adf_42 x = .judicial ↔ supported check_9aa1d2537adf_42 x :=
  supported_iff check_9aa1d2537adf_42 x
example : tests check_9aa1d2537adf_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9aa1d2537adf_44 : Rule := ⟨"9aa1d2537adf_44", .judicial, "构成犯罪的"⟩
theorem rule_9aa1d2537adf_44 (x : Evidence) :
    review check_9aa1d2537adf_44 x = .judicial ↔ supported check_9aa1d2537adf_44 x :=
  supported_iff check_9aa1d2537adf_44 x
example : tests check_9aa1d2537adf_44 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c71534bd0c83_58 : Rule := ⟨"c71534bd0c83_58", .criminal, "构成犯罪的"⟩
theorem rule_c71534bd0c83_58 (x : Evidence) :
    review check_c71534bd0c83_58 x = .criminal ↔ supported check_c71534bd0c83_58 x :=
  supported_iff check_c71534bd0c83_58 x
example : tests check_c71534bd0c83_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第五十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b0d0a0fc89a5_55 : Rule := ⟨"b0d0a0fc89a5_55", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b0d0a0fc89a5_55 (x : Evidence) :
    review check_b0d0a0fc89a5_55 x = .follow ↔ supported check_b0d0a0fc89a5_55 x :=
  supported_iff check_b0d0a0fc89a5_55 x
example : tests check_b0d0a0fc89a5_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0d0a0fc89a5_56 : Rule := ⟨"b0d0a0fc89a5_56", .criminal, "构成犯罪的"⟩
theorem rule_b0d0a0fc89a5_56 (x : Evidence) :
    review check_b0d0a0fc89a5_56 x = .criminal ↔ supported check_b0d0a0fc89a5_56 x :=
  supported_iff check_b0d0a0fc89a5_56 x
example : tests check_b0d0a0fc89a5_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68fd06760ad0_42 : Rule := ⟨"68fd06760ad0_42", .criminal, "构成犯罪的"⟩
theorem rule_68fd06760ad0_42 (x : Evidence) :
    review check_68fd06760ad0_42 x = .criminal ↔ supported check_68fd06760ad0_42 x :=
  supported_iff check_68fd06760ad0_42 x
example : tests check_68fd06760ad0_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_68fd06760ad0_45 : Rule := ⟨"68fd06760ad0_45", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_68fd06760ad0_45 (x : Evidence) :
    review check_68fd06760ad0_45 x = .follow ↔ supported check_68fd06760ad0_45 x :=
  supported_iff check_68fd06760ad0_45 x
example : tests check_68fd06760ad0_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39788490fa08_38 : Rule := ⟨"39788490fa08_38", .criminal, "构成犯罪的"⟩
theorem rule_39788490fa08_38 (x : Evidence) :
    review check_39788490fa08_38 x = .criminal ↔ supported check_39788490fa08_38 x :=
  supported_iff check_39788490fa08_38 x
example : tests check_39788490fa08_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5a3e04a9e1a_44 : Rule := ⟨"d5a3e04a9e1a_44", .criminal, "构成犯罪的"⟩
theorem rule_d5a3e04a9e1a_44 (x : Evidence) :
    review check_d5a3e04a9e1a_44 x = .criminal ↔ supported check_d5a3e04a9e1a_44 x :=
  supported_iff check_d5a3e04a9e1a_44 x
example : tests check_d5a3e04a9e1a_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44d0d7093bf8_47 : Rule := ⟨"44d0d7093bf8_47", .criminal, "构成犯罪的"⟩
theorem rule_44d0d7093bf8_47 (x : Evidence) :
    review check_44d0d7093bf8_47 x = .criminal ↔ supported check_44d0d7093bf8_47 x :=
  supported_iff check_44d0d7093bf8_47 x
example : tests check_44d0d7093bf8_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_87562f6119c7_13 : Rule := ⟨"87562f6119c7_13", .regulations, "法律、法规另有规定的"⟩
theorem rule_87562f6119c7_13 (x : Evidence) :
    review check_87562f6119c7_13 x = .follow ↔ supported check_87562f6119c7_13 x :=
  supported_iff check_87562f6119c7_13 x
example : tests check_87562f6119c7_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_60dc079f50f2_51 : Rule := ⟨"60dc079f50f2_51", .regulations, "违反本条例规定的其他行为，法律、法规有法律责任规定的"⟩
theorem rule_60dc079f50f2_51 (x : Evidence) :
    review check_60dc079f50f2_51 x = .follow ↔ supported check_60dc079f50f2_51 x :=
  supported_iff check_60dc079f50f2_51 x
example : tests check_60dc079f50f2_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60dc079f50f2_53 : Rule := ⟨"60dc079f50f2_53", .criminal, "构成犯罪的"⟩
theorem rule_60dc079f50f2_53 (x : Evidence) :
    review check_60dc079f50f2_53 x = .criminal ↔ supported check_60dc079f50f2_53 x :=
  supported_iff check_60dc079f50f2_53 x
example : tests check_60dc079f50f2_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b8f78d49542e_38 : Rule := ⟨"b8f78d49542e_38", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b8f78d49542e_38 (x : Evidence) :
    review check_b8f78d49542e_38 x = .follow ↔ supported check_b8f78d49542e_38 x :=
  supported_iff check_b8f78d49542e_38 x
example : tests check_b8f78d49542e_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_882d21ad74e2_53 : Rule := ⟨"882d21ad74e2_53", .criminal, "构成犯罪的"⟩
theorem rule_882d21ad74e2_53 (x : Evidence) :
    review check_882d21ad74e2_53 x = .criminal ↔ supported check_882d21ad74e2_53 x :=
  supported_iff check_882d21ad74e2_53 x
example : tests check_882d21ad74e2_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8b6c80f213af_37 : Rule := ⟨"8b6c80f213af_37", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_8b6c80f213af_37 (x : Evidence) :
    review check_8b6c80f213af_37 x = .follow ↔ supported check_8b6c80f213af_37 x :=
  supported_iff check_8b6c80f213af_37 x
example : tests check_8b6c80f213af_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6a6d80b280cc_50 : Rule := ⟨"6a6d80b280cc_50", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_6a6d80b280cc_50 (x : Evidence) :
    review check_6a6d80b280cc_50 x = .follow ↔ supported check_6a6d80b280cc_50 x :=
  supported_iff check_6a6d80b280cc_50 x
example : tests check_6a6d80b280cc_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a6d80b280cc_52 : Rule := ⟨"6a6d80b280cc_52", .criminal, "构成犯罪的"⟩
theorem rule_6a6d80b280cc_52 (x : Evidence) :
    review check_6a6d80b280cc_52 x = .criminal ↔ supported check_6a6d80b280cc_52 x :=
  supported_iff check_6a6d80b280cc_52 x
example : tests check_6a6d80b280cc_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57107dad1d56_26 : Rule := ⟨"57107dad1d56_26", .criminal, "构成犯罪的"⟩
theorem rule_57107dad1d56_26 (x : Evidence) :
    review check_57107dad1d56_26 x = .criminal ↔ supported check_57107dad1d56_26 x :=
  supported_iff check_57107dad1d56_26 x
example : tests check_57107dad1d56_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ad3c0fecc48_32 : Rule := ⟨"5ad3c0fecc48_32", .criminal, "构成犯罪的"⟩
theorem rule_5ad3c0fecc48_32 (x : Evidence) :
    review check_5ad3c0fecc48_32 x = .criminal ↔ supported check_5ad3c0fecc48_32 x :=
  supported_iff check_5ad3c0fecc48_32 x
example : tests check_5ad3c0fecc48_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5ad3c0fecc48_33 : Rule := ⟨"5ad3c0fecc48_33", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5ad3c0fecc48_33 (x : Evidence) :
    review check_5ad3c0fecc48_33 x = .follow ↔ supported check_5ad3c0fecc48_33 x :=
  supported_iff check_5ad3c0fecc48_33 x
example : tests check_5ad3c0fecc48_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ad3c0fecc48_34 : Rule := ⟨"5ad3c0fecc48_34", .criminal, "构成犯罪的"⟩
theorem rule_5ad3c0fecc48_34 (x : Evidence) :
    review check_5ad3c0fecc48_34 x = .criminal ↔ supported check_5ad3c0fecc48_34 x :=
  supported_iff check_5ad3c0fecc48_34 x
example : tests check_5ad3c0fecc48_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_11747e6df200_41 : Rule := ⟨"11747e6df200_41", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_11747e6df200_41 (x : Evidence) :
    review check_11747e6df200_41 x = .follow ↔ supported check_11747e6df200_41 x :=
  supported_iff check_11747e6df200_41 x
example : tests check_11747e6df200_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2567c2f6331b_43 : Rule := ⟨"2567c2f6331b_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2567c2f6331b_43 (x : Evidence) :
    review check_2567c2f6331b_43 x = .follow ↔ supported check_2567c2f6331b_43 x :=
  supported_iff check_2567c2f6331b_43 x
example : tests check_2567c2f6331b_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_089c427b2d2f_43 : Rule := ⟨"089c427b2d2f_43", .regulations, "违反本条例规定的其他行为，法律、法规另有处罚规定的"⟩
theorem rule_089c427b2d2f_43 (x : Evidence) :
    review check_089c427b2d2f_43 x = .follow ↔ supported check_089c427b2d2f_43 x :=
  supported_iff check_089c427b2d2f_43 x
example : tests check_089c427b2d2f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e5abfe534a05_28 : Rule := ⟨"e5abfe534a05_28", .regulations, "法律、法规另有规定的"⟩
theorem rule_e5abfe534a05_28 (x : Evidence) :
    review check_e5abfe534a05_28 x = .follow ↔ supported check_e5abfe534a05_28 x :=
  supported_iff check_e5abfe534a05_28 x
example : tests check_e5abfe534a05_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5abfe534a05_50 : Rule := ⟨"e5abfe534a05_50", .criminal, "构成犯罪的"⟩
theorem rule_e5abfe534a05_50 (x : Evidence) :
    review check_e5abfe534a05_50 x = .criminal ↔ supported check_e5abfe534a05_50 x :=
  supported_iff check_e5abfe534a05_50 x
example : tests check_e5abfe534a05_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5abfe534a05_53 : Rule := ⟨"e5abfe534a05_53", .criminal, "构成犯罪的"⟩
theorem rule_e5abfe534a05_53 (x : Evidence) :
    review check_e5abfe534a05_53 x = .criminal ↔ supported check_e5abfe534a05_53 x :=
  supported_iff check_e5abfe534a05_53 x
example : tests check_e5abfe534a05_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5abfe534a05_56 : Rule := ⟨"e5abfe534a05_56", .criminal, "构成犯罪的"⟩
theorem rule_e5abfe534a05_56 (x : Evidence) :
    review check_e5abfe534a05_56 x = .criminal ↔ supported check_e5abfe534a05_56 x :=
  supported_iff check_e5abfe534a05_56 x
example : tests check_e5abfe534a05_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e5abfe534a05_57 : Rule := ⟨"e5abfe534a05_57", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_e5abfe534a05_57 (x : Evidence) :
    review check_e5abfe534a05_57 x = .follow ↔ supported check_e5abfe534a05_57 x :=
  supported_iff check_e5abfe534a05_57 x
example : tests check_e5abfe534a05_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_79513a30ca8f_2 : Rule := ⟨"79513a30ca8f_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_79513a30ca8f_2 (x : Evidence) :
    review check_79513a30ca8f_2 x = .follow ↔ supported check_79513a30ca8f_2 x :=
  supported_iff check_79513a30ca8f_2 x
example : tests check_79513a30ca8f_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第八十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_79513a30ca8f_80 : Rule := ⟨"79513a30ca8f_80", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_79513a30ca8f_80 (x : Evidence) :
    review check_79513a30ca8f_80 x = .follow ↔ supported check_79513a30ca8f_80 x :=
  supported_iff check_79513a30ca8f_80 x
example : tests check_79513a30ca8f_80 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a983eb2c3aed_76 : Rule := ⟨"a983eb2c3aed_76", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a983eb2c3aed_76 (x : Evidence) :
    review check_a983eb2c3aed_76 x = .follow ↔ supported check_a983eb2c3aed_76 x :=
  supported_iff check_a983eb2c3aed_76 x
example : tests check_a983eb2c3aed_76 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a983eb2c3aed_77 : Rule := ⟨"a983eb2c3aed_77", .criminal, "构成犯罪的"⟩
theorem rule_a983eb2c3aed_77 (x : Evidence) :
    review check_a983eb2c3aed_77 x = .criminal ↔ supported check_a983eb2c3aed_77 x :=
  supported_iff check_a983eb2c3aed_77 x
example : tests check_a983eb2c3aed_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_9667a1721f6c_2 : Rule := ⟨"9667a1721f6c_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_9667a1721f6c_2 (x : Evidence) :
    review check_9667a1721f6c_2 x = .follow ↔ supported check_9667a1721f6c_2 x :=
  supported_iff check_9667a1721f6c_2 x
example : tests check_9667a1721f6c_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9667a1721f6c_30 : Rule := ⟨"9667a1721f6c_30", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_9667a1721f6c_30 (x : Evidence) :
    review check_9667a1721f6c_30 x = .follow ↔ supported check_9667a1721f6c_30 x :=
  supported_iff check_9667a1721f6c_30 x
example : tests check_9667a1721f6c_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_20aa1fb37fbd_23 : Rule := ⟨"20aa1fb37fbd_23", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_20aa1fb37fbd_23 (x : Evidence) :
    review check_20aa1fb37fbd_23 x = .follow ↔ supported check_20aa1fb37fbd_23 x :=
  supported_iff check_20aa1fb37fbd_23 x
example : tests check_20aa1fb37fbd_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20aa1fb37fbd_24 : Rule := ⟨"20aa1fb37fbd_24", .criminal, "构成犯罪的"⟩
theorem rule_20aa1fb37fbd_24 (x : Evidence) :
    review check_20aa1fb37fbd_24 x = .criminal ↔ supported check_20aa1fb37fbd_24 x :=
  supported_iff check_20aa1fb37fbd_24 x
example : tests check_20aa1fb37fbd_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百零六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_872bf1468634_106 : Rule := ⟨"872bf1468634_106", .criminal, "构成犯罪的"⟩
theorem rule_872bf1468634_106 (x : Evidence) :
    review check_872bf1468634_106 x = .criminal ↔ supported check_872bf1468634_106 x :=
  supported_iff check_872bf1468634_106 x
example : tests check_872bf1468634_106 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百一十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_872bf1468634_111 : Rule := ⟨"872bf1468634_111", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_872bf1468634_111 (x : Evidence) :
    review check_872bf1468634_111 x = .follow ↔ supported check_872bf1468634_111 x :=
  supported_iff check_872bf1468634_111 x
example : tests check_872bf1468634_111 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ec8e9484c4d5_55 : Rule := ⟨"ec8e9484c4d5_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ec8e9484c4d5_55 (x : Evidence) :
    review check_ec8e9484c4d5_55 x = .follow ↔ supported check_ec8e9484c4d5_55 x :=
  supported_iff check_ec8e9484c4d5_55 x
example : tests check_ec8e9484c4d5_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_92a292533651_46 : Rule := ⟨"92a292533651_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_92a292533651_46 (x : Evidence) :
    review check_92a292533651_46 x = .follow ↔ supported check_92a292533651_46 x :=
  supported_iff check_92a292533651_46 x
example : tests check_92a292533651_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a07a741cbbe_49 : Rule := ⟨"5a07a741cbbe_49", .criminal, "构成犯罪的"⟩
theorem rule_5a07a741cbbe_49 (x : Evidence) :
    review check_5a07a741cbbe_49 x = .criminal ↔ supported check_5a07a741cbbe_49 x :=
  supported_iff check_5a07a741cbbe_49 x
example : tests check_5a07a741cbbe_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ac633ebc2004_36 : Rule := ⟨"ac633ebc2004_36", .judicial, "构成犯罪的"⟩
theorem rule_ac633ebc2004_36 (x : Evidence) :
    review check_ac633ebc2004_36 x = .judicial ↔ supported check_ac633ebc2004_36 x :=
  supported_iff check_ac633ebc2004_36 x
example : tests check_ac633ebc2004_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百一十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fbd45f5ed53_112 : Rule := ⟨"8fbd45f5ed53_112", .criminal, "构成犯罪的"⟩
theorem rule_8fbd45f5ed53_112 (x : Evidence) :
    review check_8fbd45f5ed53_112 x = .criminal ↔ supported check_8fbd45f5ed53_112 x :=
  supported_iff check_8fbd45f5ed53_112 x
example : tests check_8fbd45f5ed53_112 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百一十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fbd45f5ed53_114 : Rule := ⟨"8fbd45f5ed53_114", .criminal, "构成犯罪的"⟩
theorem rule_8fbd45f5ed53_114 (x : Evidence) :
    review check_8fbd45f5ed53_114 x = .criminal ↔ supported check_8fbd45f5ed53_114 x :=
  supported_iff check_8fbd45f5ed53_114 x
example : tests check_8fbd45f5ed53_114 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第一百一十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8fbd45f5ed53_115 : Rule := ⟨"8fbd45f5ed53_115", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_8fbd45f5ed53_115 (x : Evidence) :
    review check_8fbd45f5ed53_115 x = .follow ↔ supported check_8fbd45f5ed53_115 x :=
  supported_iff check_8fbd45f5ed53_115 x
example : tests check_8fbd45f5ed53_115 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0d63188a0bfd_44 : Rule := ⟨"0d63188a0bfd_44", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_0d63188a0bfd_44 (x : Evidence) :
    review check_0d63188a0bfd_44 x = .follow ↔ supported check_0d63188a0bfd_44 x :=
  supported_iff check_0d63188a0bfd_44 x
example : tests check_0d63188a0bfd_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_959e08de7261_43 : Rule := ⟨"959e08de7261_43", .criminal, "构成犯罪的"⟩
theorem rule_959e08de7261_43 (x : Evidence) :
    review check_959e08de7261_43 x = .criminal ↔ supported check_959e08de7261_43 x :=
  supported_iff check_959e08de7261_43 x
example : tests check_959e08de7261_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_959e08de7261_44 : Rule := ⟨"959e08de7261_44", .judicial, "构成犯罪的"⟩
theorem rule_959e08de7261_44 (x : Evidence) :
    review check_959e08de7261_44 x = .judicial ↔ supported check_959e08de7261_44 x :=
  supported_iff check_959e08de7261_44 x
example : tests check_959e08de7261_44 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_959e08de7261_47 : Rule := ⟨"959e08de7261_47", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_959e08de7261_47 (x : Evidence) :
    review check_959e08de7261_47 x = .follow ↔ supported check_959e08de7261_47 x :=
  supported_iff check_959e08de7261_47 x
example : tests check_959e08de7261_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_459b02bc5b9d_19 : Rule := ⟨"459b02bc5b9d_19", .criminal, "构成犯罪的"⟩
theorem rule_459b02bc5b9d_19 (x : Evidence) :
    review check_459b02bc5b9d_19 x = .criminal ↔ supported check_459b02bc5b9d_19 x :=
  supported_iff check_459b02bc5b9d_19 x
example : tests check_459b02bc5b9d_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第二十五条（节选）　违反本规定的行为，法律、行政法规有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_459b02bc5b9d_25 : Rule := ⟨"459b02bc5b9d_25", .administrative, "违反本规定的行为，法律、行政法规有法律责任规定的"⟩
theorem rule_459b02bc5b9d_25 (x : Evidence) :
    review check_459b02bc5b9d_25 x = .follow ↔ supported check_459b02bc5b9d_25 x :=
  supported_iff check_459b02bc5b9d_25 x
example : tests check_459b02bc5b9d_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c4495325ef9_51 : Rule := ⟨"8c4495325ef9_51", .criminal, "构成犯罪的"⟩
theorem rule_8c4495325ef9_51 (x : Evidence) :
    review check_8c4495325ef9_51 x = .criminal ↔ supported check_8c4495325ef9_51 x :=
  supported_iff check_8c4495325ef9_51 x
example : tests check_8c4495325ef9_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4fd6db380f87_39 : Rule := ⟨"4fd6db380f87_39", .judicial, "构成犯罪的"⟩
theorem rule_4fd6db380f87_39 (x : Evidence) :
    review check_4fd6db380f87_39 x = .judicial ↔ supported check_4fd6db380f87_39 x :=
  supported_iff check_4fd6db380f87_39 x
example : tests check_4fd6db380f87_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68a00af2e0b4_43 : Rule := ⟨"68a00af2e0b4_43", .criminal, "构成犯罪的"⟩
theorem rule_68a00af2e0b4_43 (x : Evidence) :
    review check_68a00af2e0b4_43 x = .criminal ↔ supported check_68a00af2e0b4_43 x :=
  supported_iff check_68a00af2e0b4_43 x
example : tests check_68a00af2e0b4_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_68a00af2e0b4_47 : Rule := ⟨"68a00af2e0b4_47", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_68a00af2e0b4_47 (x : Evidence) :
    review check_68a00af2e0b4_47 x = .follow ↔ supported check_68a00af2e0b4_47 x :=
  supported_iff check_68a00af2e0b4_47 x
example : tests check_68a00af2e0b4_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c67cd539f8b_57 : Rule := ⟨"4c67cd539f8b_57", .criminal, "构成犯罪的"⟩
theorem rule_4c67cd539f8b_57 (x : Evidence) :
    review check_4c67cd539f8b_57 x = .criminal ↔ supported check_4c67cd539f8b_57 x :=
  supported_iff check_4c67cd539f8b_57 x
example : tests check_4c67cd539f8b_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4c67cd539f8b_61 : Rule := ⟨"4c67cd539f8b_61", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_4c67cd539f8b_61 (x : Evidence) :
    review check_4c67cd539f8b_61 x = .follow ↔ supported check_4c67cd539f8b_61 x :=
  supported_iff check_4c67cd539f8b_61 x
example : tests check_4c67cd539f8b_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e26d9d33de57_35 : Rule := ⟨"e26d9d33de57_35", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e26d9d33de57_35 (x : Evidence) :
    review check_e26d9d33de57_35 x = .follow ↔ supported check_e26d9d33de57_35 x :=
  supported_iff check_e26d9d33de57_35 x
example : tests check_e26d9d33de57_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eca64a133a9b_62 : Rule := ⟨"eca64a133a9b_62", .criminal, "构成犯罪的"⟩
theorem rule_eca64a133a9b_62 (x : Evidence) :
    review check_eca64a133a9b_62 x = .criminal ↔ supported check_eca64a133a9b_62 x :=
  supported_iff check_eca64a133a9b_62 x
example : tests check_eca64a133a9b_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eca64a133a9b_63 : Rule := ⟨"eca64a133a9b_63", .criminal, "构成犯罪的"⟩
theorem rule_eca64a133a9b_63 (x : Evidence) :
    review check_eca64a133a9b_63 x = .criminal ↔ supported check_eca64a133a9b_63 x :=
  supported_iff check_eca64a133a9b_63 x
example : tests check_eca64a133a9b_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4f2315f8572f_52 : Rule := ⟨"4f2315f8572f_52", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4f2315f8572f_52 (x : Evidence) :
    review check_4f2315f8572f_52 x = .follow ↔ supported check_4f2315f8572f_52 x :=
  supported_iff check_4f2315f8572f_52 x
example : tests check_4f2315f8572f_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ef23a25d815c_34 : Rule := ⟨"ef23a25d815c_34", .judicial, "构成犯罪的"⟩
theorem rule_ef23a25d815c_34 (x : Evidence) :
    review check_ef23a25d815c_34 x = .judicial ↔ supported check_ef23a25d815c_34 x :=
  supported_iff check_ef23a25d815c_34 x
example : tests check_ef23a25d815c_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ef23a25d815c_35 : Rule := ⟨"ef23a25d815c_35", .judicial, "构成犯罪的"⟩
theorem rule_ef23a25d815c_35 (x : Evidence) :
    review check_ef23a25d815c_35 x = .judicial ↔ supported check_ef23a25d815c_35 x :=
  supported_iff check_ef23a25d815c_35 x
example : tests check_ef23a25d815c_35 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e3264b2340ff_38 : Rule := ⟨"e3264b2340ff_38", .judicial, "构成犯罪的"⟩
theorem rule_e3264b2340ff_38 (x : Evidence) :
    review check_e3264b2340ff_38 x = .judicial ↔ supported check_e3264b2340ff_38 x :=
  supported_iff check_e3264b2340ff_38 x
example : tests check_e3264b2340ff_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e3264b2340ff_39 : Rule := ⟨"e3264b2340ff_39", .judicial, "构成犯罪的"⟩
theorem rule_e3264b2340ff_39 (x : Evidence) :
    review check_e3264b2340ff_39 x = .judicial ↔ supported check_e3264b2340ff_39 x :=
  supported_iff check_e3264b2340ff_39 x
example : tests check_e3264b2340ff_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e3264b2340ff_42 : Rule := ⟨"e3264b2340ff_42", .judicial, "构成犯罪的"⟩
theorem rule_e3264b2340ff_42 (x : Evidence) :
    review check_e3264b2340ff_42 x = .judicial ↔ supported check_e3264b2340ff_42 x :=
  supported_iff check_e3264b2340ff_42 x
example : tests check_e3264b2340ff_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_44af9bd304ee_55 : Rule := ⟨"44af9bd304ee_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_44af9bd304ee_55 (x : Evidence) :
    review check_44af9bd304ee_55 x = .follow ↔ supported check_44af9bd304ee_55 x :=
  supported_iff check_44af9bd304ee_55 x
example : tests check_44af9bd304ee_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44af9bd304ee_58 : Rule := ⟨"44af9bd304ee_58", .criminal, "构成犯罪的"⟩
theorem rule_44af9bd304ee_58 (x : Evidence) :
    review check_44af9bd304ee_58 x = .criminal ↔ supported check_44af9bd304ee_58 x :=
  supported_iff check_44af9bd304ee_58 x
example : tests check_44af9bd304ee_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b8971c3d0208_36 : Rule := ⟨"b8971c3d0208_36", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b8971c3d0208_36 (x : Evidence) :
    review check_b8971c3d0208_36 x = .follow ↔ supported check_b8971c3d0208_36 x :=
  supported_iff check_b8971c3d0208_36 x
example : tests check_b8971c3d0208_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4bf013a2fbe_42 : Rule := ⟨"e4bf013a2fbe_42", .criminal, "构成犯罪的"⟩
theorem rule_e4bf013a2fbe_42 (x : Evidence) :
    review check_e4bf013a2fbe_42 x = .criminal ↔ supported check_e4bf013a2fbe_42 x :=
  supported_iff check_e4bf013a2fbe_42 x
example : tests check_e4bf013a2fbe_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4bf013a2fbe_43 : Rule := ⟨"e4bf013a2fbe_43", .criminal, "构成犯罪的"⟩
theorem rule_e4bf013a2fbe_43 (x : Evidence) :
    review check_e4bf013a2fbe_43 x = .criminal ↔ supported check_e4bf013a2fbe_43 x :=
  supported_iff check_e4bf013a2fbe_43 x
example : tests check_e4bf013a2fbe_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第四十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_10fc39ce3a38_42 : Rule := ⟨"10fc39ce3a38_42", .judicial, "构成犯罪的"⟩
theorem rule_10fc39ce3a38_42 (x : Evidence) :
    review check_10fc39ce3a38_42 x = .judicial ↔ supported check_10fc39ce3a38_42 x :=
  supported_iff check_10fc39ce3a38_42 x
example : tests check_10fc39ce3a38_42 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第四十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_10fc39ce3a38_43 : Rule := ⟨"10fc39ce3a38_43", .judicial, "构成犯罪的"⟩
theorem rule_10fc39ce3a38_43 (x : Evidence) :
    review check_10fc39ce3a38_43 x = .judicial ↔ supported check_10fc39ce3a38_43 x :=
  supported_iff check_10fc39ce3a38_43 x
example : tests check_10fc39ce3a38_43 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd25b39cb4e5_67 : Rule := ⟨"cd25b39cb4e5_67", .criminal, "构成犯罪的"⟩
theorem rule_cd25b39cb4e5_67 (x : Evidence) :
    review check_cd25b39cb4e5_67 x = .criminal ↔ supported check_cd25b39cb4e5_67 x :=
  supported_iff check_cd25b39cb4e5_67 x
example : tests check_cd25b39cb4e5_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0ebfe740a93_40 : Rule := ⟨"d0ebfe740a93_40", .criminal, "构成犯罪的"⟩
theorem rule_d0ebfe740a93_40 (x : Evidence) :
    review check_d0ebfe740a93_40 x = .criminal ↔ supported check_d0ebfe740a93_40 x :=
  supported_iff check_d0ebfe740a93_40 x
example : tests check_d0ebfe740a93_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d0ebfe740a93_41 : Rule := ⟨"d0ebfe740a93_41", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d0ebfe740a93_41 (x : Evidence) :
    review check_d0ebfe740a93_41 x = .follow ↔ supported check_d0ebfe740a93_41 x :=
  supported_iff check_d0ebfe740a93_41 x
example : tests check_d0ebfe740a93_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第五十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4c1341e9c87e_58 : Rule := ⟨"4c1341e9c87e_58", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_4c1341e9c87e_58 (x : Evidence) :
    review check_4c1341e9c87e_58 x = .follow ↔ supported check_4c1341e9c87e_58 x :=
  supported_iff check_4c1341e9c87e_58 x
example : tests check_4c1341e9c87e_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第六十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4c1341e9c87e_60 : Rule := ⟨"4c1341e9c87e_60", .judicial, "构成犯罪的"⟩
theorem rule_4c1341e9c87e_60 (x : Evidence) :
    review check_4c1341e9c87e_60 x = .judicial ↔ supported check_4c1341e9c87e_60 x :=
  supported_iff check_4c1341e9c87e_60 x
example : tests check_4c1341e9c87e_60 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a14496b584e_27 : Rule := ⟨"7a14496b584e_27", .criminal, "构成犯罪的"⟩
theorem rule_7a14496b584e_27 (x : Evidence) :
    review check_7a14496b584e_27 x = .criminal ↔ supported check_7a14496b584e_27 x :=
  supported_iff check_7a14496b584e_27 x
example : tests check_7a14496b584e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a14496b584e_28 : Rule := ⟨"7a14496b584e_28", .criminal, "构成犯罪的"⟩
theorem rule_7a14496b584e_28 (x : Evidence) :
    review check_7a14496b584e_28 x = .criminal ↔ supported check_7a14496b584e_28 x :=
  supported_iff check_7a14496b584e_28 x
example : tests check_7a14496b584e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4fbd3fe73ca_43 : Rule := ⟨"e4fbd3fe73ca_43", .criminal, "构成犯罪的"⟩
theorem rule_e4fbd3fe73ca_43 (x : Evidence) :
    review check_e4fbd3fe73ca_43 x = .criminal ↔ supported check_e4fbd3fe73ca_43 x :=
  supported_iff check_e4fbd3fe73ca_43 x
example : tests check_e4fbd3fe73ca_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4fbd3fe73ca_44 : Rule := ⟨"e4fbd3fe73ca_44", .criminal, "构成犯罪的"⟩
theorem rule_e4fbd3fe73ca_44 (x : Evidence) :
    review check_e4fbd3fe73ca_44 x = .criminal ↔ supported check_e4fbd3fe73ca_44 x :=
  supported_iff check_e4fbd3fe73ca_44 x
example : tests check_e4fbd3fe73ca_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4fbd3fe73ca_45 : Rule := ⟨"e4fbd3fe73ca_45", .criminal, "构成犯罪的"⟩
theorem rule_e4fbd3fe73ca_45 (x : Evidence) :
    review check_e4fbd3fe73ca_45 x = .criminal ↔ supported check_e4fbd3fe73ca_45 x :=
  supported_iff check_e4fbd3fe73ca_45 x
example : tests check_e4fbd3fe73ca_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e4fbd3fe73ca_46 : Rule := ⟨"e4fbd3fe73ca_46", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e4fbd3fe73ca_46 (x : Evidence) :
    review check_e4fbd3fe73ca_46 x = .follow ↔ supported check_e4fbd3fe73ca_46 x :=
  supported_iff check_e4fbd3fe73ca_46 x
example : tests check_e4fbd3fe73ca_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f2b8b2069c3_42 : Rule := ⟨"8f2b8b2069c3_42", .criminal, "构成犯罪的"⟩
theorem rule_8f2b8b2069c3_42 (x : Evidence) :
    review check_8f2b8b2069c3_42 x = .criminal ↔ supported check_8f2b8b2069c3_42 x :=
  supported_iff check_8f2b8b2069c3_42 x
example : tests check_8f2b8b2069c3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f2b8b2069c3_49 : Rule := ⟨"8f2b8b2069c3_49", .criminal, "构成犯罪的"⟩
theorem rule_8f2b8b2069c3_49 (x : Evidence) :
    review check_8f2b8b2069c3_49 x = .criminal ↔ supported check_8f2b8b2069c3_49 x :=
  supported_iff check_8f2b8b2069c3_49 x
example : tests check_8f2b8b2069c3_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e77297139ef6_18 : Rule := ⟨"e77297139ef6_18", .judicial, "构成犯罪的"⟩
theorem rule_e77297139ef6_18 (x : Evidence) :
    review check_e77297139ef6_18 x = .judicial ↔ supported check_e77297139ef6_18 x :=
  supported_iff check_e77297139ef6_18 x
example : tests check_e77297139ef6_18 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第五十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_de5a51cdc7f9_50 : Rule := ⟨"de5a51cdc7f9_50", .judicial, "构成犯罪的"⟩
theorem rule_de5a51cdc7f9_50 (x : Evidence) :
    review check_de5a51cdc7f9_50 x = .judicial ↔ supported check_de5a51cdc7f9_50 x :=
  supported_iff check_de5a51cdc7f9_50 x
example : tests check_de5a51cdc7f9_50 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dd78c77459d_69 : Rule := ⟨"1dd78c77459d_69", .criminal, "构成犯罪的"⟩
theorem rule_1dd78c77459d_69 (x : Evidence) :
    review check_1dd78c77459d_69 x = .criminal ↔ supported check_1dd78c77459d_69 x :=
  supported_iff check_1dd78c77459d_69 x
example : tests check_1dd78c77459d_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_dfa9e110d150_33 : Rule := ⟨"dfa9e110d150_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_dfa9e110d150_33 (x : Evidence) :
    review check_dfa9e110d150_33 x = .follow ↔ supported check_dfa9e110d150_33 x :=
  supported_iff check_dfa9e110d150_33 x
example : tests check_dfa9e110d150_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfa9e110d150_34 : Rule := ⟨"dfa9e110d150_34", .criminal, "构成犯罪的"⟩
theorem rule_dfa9e110d150_34 (x : Evidence) :
    review check_dfa9e110d150_34 x = .criminal ↔ supported check_dfa9e110d150_34 x :=
  supported_iff check_dfa9e110d150_34 x
example : tests check_dfa9e110d150_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_566e97c064b0_7 : Rule := ⟨"566e97c064b0_7", .criminal, "构成犯罪的"⟩
theorem rule_566e97c064b0_7 (x : Evidence) :
    review check_566e97c064b0_7 x = .criminal ↔ supported check_566e97c064b0_7 x :=
  supported_iff check_566e97c064b0_7 x
example : tests check_566e97c064b0_7 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_566e97c064b0_8 : Rule := ⟨"566e97c064b0_8", .criminal, "构成犯罪的"⟩
theorem rule_566e97c064b0_8 (x : Evidence) :
    review check_566e97c064b0_8 x = .criminal ↔ supported check_566e97c064b0_8 x :=
  supported_iff check_566e97c064b0_8 x
example : tests check_566e97c064b0_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e4ea36d8450_77 : Rule := ⟨"0e4ea36d8450_77", .criminal, "构成犯罪的"⟩
theorem rule_0e4ea36d8450_77 (x : Evidence) :
    review check_0e4ea36d8450_77 x = .criminal ↔ supported check_0e4ea36d8450_77 x :=
  supported_iff check_0e4ea36d8450_77 x
example : tests check_0e4ea36d8450_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第七十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0e4ea36d8450_78 : Rule := ⟨"0e4ea36d8450_78", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_0e4ea36d8450_78 (x : Evidence) :
    review check_0e4ea36d8450_78 x = .follow ↔ supported check_0e4ea36d8450_78 x :=
  supported_iff check_0e4ea36d8450_78 x
example : tests check_0e4ea36d8450_78 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cd97ca87bbe7_41 : Rule := ⟨"cd97ca87bbe7_41", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_cd97ca87bbe7_41 (x : Evidence) :
    review check_cd97ca87bbe7_41 x = .follow ↔ supported check_cd97ca87bbe7_41 x :=
  supported_iff check_cd97ca87bbe7_41 x
example : tests check_cd97ca87bbe7_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fa6cdae210a_57 : Rule := ⟨"6fa6cdae210a_57", .criminal, "构成犯罪的"⟩
theorem rule_6fa6cdae210a_57 (x : Evidence) :
    review check_6fa6cdae210a_57 x = .criminal ↔ supported check_6fa6cdae210a_57 x :=
  supported_iff check_6fa6cdae210a_57 x
example : tests check_6fa6cdae210a_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fa6cdae210a_58 : Rule := ⟨"6fa6cdae210a_58", .criminal, "构成犯罪的"⟩
theorem rule_6fa6cdae210a_58 (x : Evidence) :
    review check_6fa6cdae210a_58 x = .criminal ↔ supported check_6fa6cdae210a_58 x :=
  supported_iff check_6fa6cdae210a_58 x
example : tests check_6fa6cdae210a_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6fa6cdae210a_59 : Rule := ⟨"6fa6cdae210a_59", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_6fa6cdae210a_59 (x : Evidence) :
    review check_6fa6cdae210a_59 x = .follow ↔ supported check_6fa6cdae210a_59 x :=
  supported_iff check_6fa6cdae210a_59 x
example : tests check_6fa6cdae210a_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d47ff023e80b_27 : Rule := ⟨"d47ff023e80b_27", .criminal, "构成犯罪的"⟩
theorem rule_d47ff023e80b_27 (x : Evidence) :
    review check_d47ff023e80b_27 x = .criminal ↔ supported check_d47ff023e80b_27 x :=
  supported_iff check_d47ff023e80b_27 x
example : tests check_d47ff023e80b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d47ff023e80b_28 : Rule := ⟨"d47ff023e80b_28", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d47ff023e80b_28 (x : Evidence) :
    review check_d47ff023e80b_28 x = .follow ↔ supported check_d47ff023e80b_28 x :=
  supported_iff check_d47ff023e80b_28 x
example : tests check_d47ff023e80b_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第六十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24bcf4fbd2f5_61 : Rule := ⟨"24bcf4fbd2f5_61", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_24bcf4fbd2f5_61 (x : Evidence) :
    review check_24bcf4fbd2f5_61 x = .criminal ↔ supported check_24bcf4fbd2f5_61 x :=
  supported_iff check_24bcf4fbd2f5_61 x
example : tests check_24bcf4fbd2f5_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_3dbf31db2e1d_29 : Rule := ⟨"3dbf31db2e1d_29", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_3dbf31db2e1d_29 (x : Evidence) :
    review check_3dbf31db2e1d_29 x = .follow ↔ supported check_3dbf31db2e1d_29 x :=
  supported_iff check_3dbf31db2e1d_29 x
example : tests check_3dbf31db2e1d_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dbf31db2e1d_33 : Rule := ⟨"3dbf31db2e1d_33", .criminal, "构成犯罪的"⟩
theorem rule_3dbf31db2e1d_33 (x : Evidence) :
    review check_3dbf31db2e1d_33 x = .criminal ↔ supported check_3dbf31db2e1d_33 x :=
  supported_iff check_3dbf31db2e1d_33 x
example : tests check_3dbf31db2e1d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3dbf31db2e1d_41 : Rule := ⟨"3dbf31db2e1d_41", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_3dbf31db2e1d_41 (x : Evidence) :
    review check_3dbf31db2e1d_41 x = .follow ↔ supported check_3dbf31db2e1d_41 x :=
  supported_iff check_3dbf31db2e1d_41 x
example : tests check_3dbf31db2e1d_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0d6822fc71dd_47 : Rule := ⟨"0d6822fc71dd_47", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0d6822fc71dd_47 (x : Evidence) :
    review check_0d6822fc71dd_47 x = .follow ↔ supported check_0d6822fc71dd_47 x :=
  supported_iff check_0d6822fc71dd_47 x
example : tests check_0d6822fc71dd_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28b65dc24aef_49 : Rule := ⟨"28b65dc24aef_49", .criminal, "构成犯罪的"⟩
theorem rule_28b65dc24aef_49 (x : Evidence) :
    review check_28b65dc24aef_49 x = .criminal ↔ supported check_28b65dc24aef_49 x :=
  supported_iff check_28b65dc24aef_49 x
example : tests check_28b65dc24aef_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8a1329c7f4f4_30 : Rule := ⟨"8a1329c7f4f4_30", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_8a1329c7f4f4_30 (x : Evidence) :
    review check_8a1329c7f4f4_30 x = .follow ↔ supported check_8a1329c7f4f4_30 x :=
  supported_iff check_8a1329c7f4f4_30 x
example : tests check_8a1329c7f4f4_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
