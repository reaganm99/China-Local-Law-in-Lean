import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第四十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_22d3c53fcb99_44 : Rule := ⟨"22d3c53fcb99_44", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_22d3c53fcb99_44 (x : Evidence) :
    review check_22d3c53fcb99_44 x = .follow ↔ supported check_22d3c53fcb99_44 x :=
  supported_iff check_22d3c53fcb99_44 x
example : tests check_22d3c53fcb99_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_baf7d672ccde_45 : Rule := ⟨"baf7d672ccde_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_baf7d672ccde_45 (x : Evidence) :
    review check_baf7d672ccde_45 x = .follow ↔ supported check_baf7d672ccde_45 x :=
  supported_iff check_baf7d672ccde_45 x
example : tests check_baf7d672ccde_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_741d521c1464_45 : Rule := ⟨"741d521c1464_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_741d521c1464_45 (x : Evidence) :
    review check_741d521c1464_45 x = .follow ↔ supported check_741d521c1464_45 x :=
  supported_iff check_741d521c1464_45 x
example : tests check_741d521c1464_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第四十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1987789056d3_42 : Rule := ⟨"1987789056d3_42", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_1987789056d3_42 (x : Evidence) :
    review check_1987789056d3_42 x = .criminal ↔ supported check_1987789056d3_42 x :=
  supported_iff check_1987789056d3_42 x
example : tests check_1987789056d3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f86e7cb33047_34 : Rule := ⟨"f86e7cb33047_34", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f86e7cb33047_34 (x : Evidence) :
    review check_f86e7cb33047_34 x = .follow ↔ supported check_f86e7cb33047_34 x :=
  supported_iff check_f86e7cb33047_34 x
example : tests check_f86e7cb33047_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bce3ffa604a_37 : Rule := ⟨"4bce3ffa604a_37", .criminal, "构成犯罪的"⟩
theorem rule_4bce3ffa604a_37 (x : Evidence) :
    review check_4bce3ffa604a_37 x = .criminal ↔ supported check_4bce3ffa604a_37 x :=
  supported_iff check_4bce3ffa604a_37 x
example : tests check_4bce3ffa604a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_dfafabc849dc_24 : Rule := ⟨"dfafabc849dc_24", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_dfafabc849dc_24 (x : Evidence) :
    review check_dfafabc849dc_24 x = .follow ↔ supported check_dfafabc849dc_24 x :=
  supported_iff check_dfafabc849dc_24 x
example : tests check_dfafabc849dc_24 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5ba7229fe39b_43 : Rule := ⟨"5ba7229fe39b_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_5ba7229fe39b_43 (x : Evidence) :
    review check_5ba7229fe39b_43 x = .follow ↔ supported check_5ba7229fe39b_43 x :=
  supported_iff check_5ba7229fe39b_43 x
example : tests check_5ba7229fe39b_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_75335300d542_8 : Rule := ⟨"75335300d542_8", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_75335300d542_8 (x : Evidence) :
    review check_75335300d542_8 x = .follow ↔ supported check_75335300d542_8 x :=
  supported_iff check_75335300d542_8 x
example : tests check_75335300d542_8 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_75335300d542_10 : Rule := ⟨"75335300d542_10", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_75335300d542_10 (x : Evidence) :
    review check_75335300d542_10 x = .follow ↔ supported check_75335300d542_10 x :=
  supported_iff check_75335300d542_10 x
example : tests check_75335300d542_10 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_b7d210d21da6_41 : Rule := ⟨"b7d210d21da6_41", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_b7d210d21da6_41 (x : Evidence) :
    review check_b7d210d21da6_41 x = .follow ↔ supported check_b7d210d21da6_41 x :=
  supported_iff check_b7d210d21da6_41 x
example : tests check_b7d210d21da6_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9254a041d75b_33 : Rule := ⟨"9254a041d75b_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9254a041d75b_33 (x : Evidence) :
    review check_9254a041d75b_33 x = .follow ↔ supported check_9254a041d75b_33 x :=
  supported_iff check_9254a041d75b_33 x
example : tests check_9254a041d75b_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_45e0a4ea979f_46 : Rule := ⟨"45e0a4ea979f_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_45e0a4ea979f_46 (x : Evidence) :
    review check_45e0a4ea979f_46 x = .follow ↔ supported check_45e0a4ea979f_46 x :=
  supported_iff check_45e0a4ea979f_46 x
example : tests check_45e0a4ea979f_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_32640ccc1c9a_31 : Rule := ⟨"32640ccc1c9a_31", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_32640ccc1c9a_31 (x : Evidence) :
    review check_32640ccc1c9a_31 x = .follow ↔ supported check_32640ccc1c9a_31 x :=
  supported_iff check_32640ccc1c9a_31 x
example : tests check_32640ccc1c9a_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_27ae4f0e088d_42 : Rule := ⟨"27ae4f0e088d_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_27ae4f0e088d_42 (x : Evidence) :
    review check_27ae4f0e088d_42 x = .follow ↔ supported check_27ae4f0e088d_42 x :=
  supported_iff check_27ae4f0e088d_42 x
example : tests check_27ae4f0e088d_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2aee70f4b30d_25 : Rule := ⟨"2aee70f4b30d_25", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2aee70f4b30d_25 (x : Evidence) :
    review check_2aee70f4b30d_25 x = .follow ↔ supported check_2aee70f4b30d_25 x :=
  supported_iff check_2aee70f4b30d_25 x
example : tests check_2aee70f4b30d_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d18ec3078464_51 : Rule := ⟨"d18ec3078464_51", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d18ec3078464_51 (x : Evidence) :
    review check_d18ec3078464_51 x = .follow ↔ supported check_d18ec3078464_51 x :=
  supported_iff check_d18ec3078464_51 x
example : tests check_d18ec3078464_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a49a5e793ab8_42 : Rule := ⟨"a49a5e793ab8_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a49a5e793ab8_42 (x : Evidence) :
    review check_a49a5e793ab8_42 x = .follow ↔ supported check_a49a5e793ab8_42 x :=
  supported_iff check_a49a5e793ab8_42 x
example : tests check_a49a5e793ab8_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省农作物病虫害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ef69184668c5
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_25fcea670052_29 : Rule := ⟨"25fcea670052_29", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_25fcea670052_29 (x : Evidence) :
    review check_25fcea670052_29 x = .follow ↔ supported check_25fcea670052_29 x :=
  supported_iff check_25fcea670052_29 x
example : tests check_25fcea670052_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第三十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_5d5bd3105c82_30 : Rule := ⟨"5d5bd3105c82_30", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_5d5bd3105c82_30 (x : Evidence) :
    review check_5d5bd3105c82_30 x = .follow ↔ supported check_5d5bd3105c82_30 x :=
  supported_iff check_5d5bd3105c82_30 x
example : tests check_5d5bd3105c82_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5d5bd3105c82_45 : Rule := ⟨"5d5bd3105c82_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_5d5bd3105c82_45 (x : Evidence) :
    review check_5d5bd3105c82_45 x = .follow ↔ supported check_5d5bd3105c82_45 x :=
  supported_iff check_5d5bd3105c82_45 x
example : tests check_5d5bd3105c82_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9948e00ffb02_30 : Rule := ⟨"9948e00ffb02_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9948e00ffb02_30 (x : Evidence) :
    review check_9948e00ffb02_30 x = .follow ↔ supported check_9948e00ffb02_30 x :=
  supported_iff check_9948e00ffb02_30 x
example : tests check_9948e00ffb02_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ab03911eb670_43 : Rule := ⟨"ab03911eb670_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ab03911eb670_43 (x : Evidence) :
    review check_ab03911eb670_43 x = .follow ↔ supported check_ab03911eb670_43 x :=
  supported_iff check_ab03911eb670_43 x
example : tests check_ab03911eb670_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6dd90267e2bc_35 : Rule := ⟨"6dd90267e2bc_35", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6dd90267e2bc_35 (x : Evidence) :
    review check_6dd90267e2bc_35 x = .follow ↔ supported check_6dd90267e2bc_35 x :=
  supported_iff check_6dd90267e2bc_35 x
example : tests check_6dd90267e2bc_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_52971fd3a364_53 : Rule := ⟨"52971fd3a364_53", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_52971fd3a364_53 (x : Evidence) :
    review check_52971fd3a364_53 x = .follow ↔ supported check_52971fd3a364_53 x :=
  supported_iff check_52971fd3a364_53 x
example : tests check_52971fd3a364_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省南麂列岛国家级海洋自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ff30a4690
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c28bcea0a3d9_21 : Rule := ⟨"c28bcea0a3d9_21", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c28bcea0a3d9_21 (x : Evidence) :
    review check_c28bcea0a3d9_21 x = .follow ↔ supported check_c28bcea0a3d9_21 x :=
  supported_iff check_c28bcea0a3d9_21 x
example : tests check_c28bcea0a3d9_21 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_40b7dda35bc5_45 : Rule := ⟨"40b7dda35bc5_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_40b7dda35bc5_45 (x : Evidence) :
    review check_40b7dda35bc5_45 x = .follow ↔ supported check_40b7dda35bc5_45 x :=
  supported_iff check_40b7dda35bc5_45 x
example : tests check_40b7dda35bc5_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_72fef06329bb_25 : Rule := ⟨"72fef06329bb_25", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_72fef06329bb_25 (x : Evidence) :
    review check_72fef06329bb_25 x = .follow ↔ supported check_72fef06329bb_25 x :=
  supported_iff check_72fef06329bb_25 x
example : tests check_72fef06329bb_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b1a3141355f3_38 : Rule := ⟨"b1a3141355f3_38", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b1a3141355f3_38 (x : Evidence) :
    review check_b1a3141355f3_38 x = .follow ↔ supported check_b1a3141355f3_38 x :=
  supported_iff check_b1a3141355f3_38 x
example : tests check_b1a3141355f3_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4ea9ff0f7c0_50 : Rule := ⟨"e4ea9ff0f7c0_50", .criminal, "构成犯罪的"⟩
theorem rule_e4ea9ff0f7c0_50 (x : Evidence) :
    review check_e4ea9ff0f7c0_50 x = .criminal ↔ supported check_e4ea9ff0f7c0_50 x :=
  supported_iff check_e4ea9ff0f7c0_50 x
example : tests check_e4ea9ff0f7c0_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_309bb9be6370_56 : Rule := ⟨"309bb9be6370_56", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_309bb9be6370_56 (x : Evidence) :
    review check_309bb9be6370_56 x = .follow ↔ supported check_309bb9be6370_56 x :=
  supported_iff check_309bb9be6370_56 x
example : tests check_309bb9be6370_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_60cad60d0f0b_71 : Rule := ⟨"60cad60d0f0b_71", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_60cad60d0f0b_71 (x : Evidence) :
    review check_60cad60d0f0b_71 x = .follow ↔ supported check_60cad60d0f0b_71 x :=
  supported_iff check_60cad60d0f0b_71 x
example : tests check_60cad60d0f0b_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0c33a0f57465_34 : Rule := ⟨"0c33a0f57465_34", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0c33a0f57465_34 (x : Evidence) :
    review check_0c33a0f57465_34 x = .follow ↔ supported check_0c33a0f57465_34 x :=
  supported_iff check_0c33a0f57465_34 x
example : tests check_0c33a0f57465_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_148161758c79_37 : Rule := ⟨"148161758c79_37", .criminal, "构成犯罪的"⟩
theorem rule_148161758c79_37 (x : Evidence) :
    review check_148161758c79_37 x = .criminal ↔ supported check_148161758c79_37 x :=
  supported_iff check_148161758c79_37 x
example : tests check_148161758c79_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_148161758c79_38 : Rule := ⟨"148161758c79_38", .criminal, "构成犯罪的"⟩
theorem rule_148161758c79_38 (x : Evidence) :
    review check_148161758c79_38 x = .criminal ↔ supported check_148161758c79_38 x :=
  supported_iff check_148161758c79_38 x
example : tests check_148161758c79_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e17812b3f9ad_67 : Rule := ⟨"e17812b3f9ad_67", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e17812b3f9ad_67 (x : Evidence) :
    review check_e17812b3f9ad_67 x = .follow ↔ supported check_e17812b3f9ad_67 x :=
  supported_iff check_e17812b3f9ad_67 x
example : tests check_e17812b3f9ad_67 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ae19cd47572f_42 : Rule := ⟨"ae19cd47572f_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ae19cd47572f_42 (x : Evidence) :
    review check_ae19cd47572f_42 x = .follow ↔ supported check_ae19cd47572f_42 x :=
  supported_iff check_ae19cd47572f_42 x
example : tests check_ae19cd47572f_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae19cd47572f_45 : Rule := ⟨"ae19cd47572f_45", .criminal, "构成犯罪的"⟩
theorem rule_ae19cd47572f_45 (x : Evidence) :
    review check_ae19cd47572f_45 x = .criminal ↔ supported check_ae19cd47572f_45 x :=
  supported_iff check_ae19cd47572f_45 x
example : tests check_ae19cd47572f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6d2c6d399ac6_46 : Rule := ⟨"6d2c6d399ac6_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6d2c6d399ac6_46 (x : Evidence) :
    review check_6d2c6d399ac6_46 x = .follow ↔ supported check_6d2c6d399ac6_46 x :=
  supported_iff check_6d2c6d399ac6_46 x
example : tests check_6d2c6d399ac6_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_13650b78b3d6_26 : Rule := ⟨"13650b78b3d6_26", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_13650b78b3d6_26 (x : Evidence) :
    review check_13650b78b3d6_26 x = .follow ↔ supported check_13650b78b3d6_26 x :=
  supported_iff check_13650b78b3d6_26 x
example : tests check_13650b78b3d6_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_54f0da2e9810_55 : Rule := ⟨"54f0da2e9810_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_54f0da2e9810_55 (x : Evidence) :
    review check_54f0da2e9810_55 x = .follow ↔ supported check_54f0da2e9810_55 x :=
  supported_iff check_54f0da2e9810_55 x
example : tests check_54f0da2e9810_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_eba578d8fae2_32 : Rule := ⟨"eba578d8fae2_32", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_eba578d8fae2_32 (x : Evidence) :
    review check_eba578d8fae2_32 x = .follow ↔ supported check_eba578d8fae2_32 x :=
  supported_iff check_eba578d8fae2_32 x
example : tests check_eba578d8fae2_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0c1cdcfae74b_53 : Rule := ⟨"0c1cdcfae74b_53", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0c1cdcfae74b_53 (x : Evidence) :
    review check_0c1cdcfae74b_53 x = .follow ↔ supported check_0c1cdcfae74b_53 x :=
  supported_iff check_0c1cdcfae74b_53 x
example : tests check_0c1cdcfae74b_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b5167ffa0dff_55 : Rule := ⟨"b5167ffa0dff_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b5167ffa0dff_55 (x : Evidence) :
    review check_b5167ffa0dff_55 x = .follow ↔ supported check_b5167ffa0dff_55 x :=
  supported_iff check_b5167ffa0dff_55 x
example : tests check_b5167ffa0dff_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0cabe18ee21_39 : Rule := ⟨"f0cabe18ee21_39", .criminal, "构成犯罪的"⟩
theorem rule_f0cabe18ee21_39 (x : Evidence) :
    review check_f0cabe18ee21_39 x = .criminal ↔ supported check_f0cabe18ee21_39 x :=
  supported_iff check_f0cabe18ee21_39 x
example : tests check_f0cabe18ee21_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a4cc217cc0336
原文节选
第四十二条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e6d1aa177d08_42 : Rule := ⟨"e6d1aa177d08_42", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e6d1aa177d08_42 (x : Evidence) :
    review check_e6d1aa177d08_42 x = .follow ↔ supported check_e6d1aa177d08_42 x :=
  supported_iff check_e6d1aa177d08_42 x
example : tests check_e6d1aa177d08_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第四十条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_45d0e196758b_40 : Rule := ⟨"45d0e196758b_40", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_45d0e196758b_40 (x : Evidence) :
    review check_45d0e196758b_40 x = .follow ↔ supported check_45d0e196758b_40 x :=
  supported_iff check_45d0e196758b_40 x
example : tests check_45d0e196758b_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_685ed0246023_49 : Rule := ⟨"685ed0246023_49", .criminal, "构成犯罪的"⟩
theorem rule_685ed0246023_49 (x : Evidence) :
    review check_685ed0246023_49 x = .criminal ↔ supported check_685ed0246023_49 x :=
  supported_iff check_685ed0246023_49 x
example : tests check_685ed0246023_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第二十六条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_652dc64df345_26 : Rule := ⟨"652dc64df345_26", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_652dc64df345_26 (x : Evidence) :
    review check_652dc64df345_26 x = .follow ↔ supported check_652dc64df345_26 x :=
  supported_iff check_652dc64df345_26 x
example : tests check_652dc64df345_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第四十七条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c8c53797ea94_47 : Rule := ⟨"c8c53797ea94_47", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c8c53797ea94_47 (x : Evidence) :
    review check_c8c53797ea94_47 x = .follow ↔ supported check_c8c53797ea94_47 x :=
  supported_iff check_c8c53797ea94_47 x
example : tests check_c8c53797ea94_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0c47ceb99515_53 : Rule := ⟨"0c47ceb99515_53", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0c47ceb99515_53 (x : Evidence) :
    review check_0c47ceb99515_53 x = .follow ↔ supported check_0c47ceb99515_53 x :=
  supported_iff check_0c47ceb99515_53 x
example : tests check_0c47ceb99515_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_454992841977_30 : Rule := ⟨"454992841977_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_454992841977_30 (x : Evidence) :
    review check_454992841977_30 x = .follow ↔ supported check_454992841977_30 x :=
  supported_iff check_454992841977_30 x
example : tests check_454992841977_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_78ffd45f68da_37 : Rule := ⟨"78ffd45f68da_37", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_78ffd45f68da_37 (x : Evidence) :
    review check_78ffd45f68da_37 x = .follow ↔ supported check_78ffd45f68da_37 x :=
  supported_iff check_78ffd45f68da_37 x
example : tests check_78ffd45f68da_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_14fe127ce9b8_69 : Rule := ⟨"14fe127ce9b8_69", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_14fe127ce9b8_69 (x : Evidence) :
    review check_14fe127ce9b8_69 x = .follow ↔ supported check_14fe127ce9b8_69 x :=
  supported_iff check_14fe127ce9b8_69 x
example : tests check_14fe127ce9b8_69 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第二十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_27b8b8410cb3_25 : Rule := ⟨"27b8b8410cb3_25", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_27b8b8410cb3_25 (x : Evidence) :
    review check_27b8b8410cb3_25 x = .follow ↔ supported check_27b8b8410cb3_25 x :=
  supported_iff check_27b8b8410cb3_25 x
example : tests check_27b8b8410cb3_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f88a3c505d39_30 : Rule := ⟨"f88a3c505d39_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f88a3c505d39_30 (x : Evidence) :
    review check_f88a3c505d39_30 x = .follow ↔ supported check_f88a3c505d39_30 x :=
  supported_iff check_f88a3c505d39_30 x
example : tests check_f88a3c505d39_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1f575bc8621_44 : Rule := ⟨"f1f575bc8621_44", .criminal, "构成犯罪的"⟩
theorem rule_f1f575bc8621_44 (x : Evidence) :
    review check_f1f575bc8621_44 x = .criminal ↔ supported check_f1f575bc8621_44 x :=
  supported_iff check_f1f575bc8621_44 x
example : tests check_f1f575bc8621_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1f575bc8621_45 : Rule := ⟨"f1f575bc8621_45", .criminal, "构成犯罪的"⟩
theorem rule_f1f575bc8621_45 (x : Evidence) :
    review check_f1f575bc8621_45 x = .criminal ↔ supported check_f1f575bc8621_45 x :=
  supported_iff check_f1f575bc8621_45 x
example : tests check_f1f575bc8621_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1f575bc8621_47 : Rule := ⟨"f1f575bc8621_47", .criminal, "构成犯罪的"⟩
theorem rule_f1f575bc8621_47 (x : Evidence) :
    review check_f1f575bc8621_47 x = .criminal ↔ supported check_f1f575bc8621_47 x :=
  supported_iff check_f1f575bc8621_47 x
example : tests check_f1f575bc8621_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a4dde59e5ff_41 : Rule := ⟨"9a4dde59e5ff_41", .criminal, "构成犯罪的"⟩
theorem rule_9a4dde59e5ff_41 (x : Evidence) :
    review check_9a4dde59e5ff_41 x = .criminal ↔ supported check_9a4dde59e5ff_41 x :=
  supported_iff check_9a4dde59e5ff_41 x
example : tests check_9a4dde59e5ff_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a4dde59e5ff_43 : Rule := ⟨"9a4dde59e5ff_43", .criminal, "构成犯罪的"⟩
theorem rule_9a4dde59e5ff_43 (x : Evidence) :
    review check_9a4dde59e5ff_43 x = .criminal ↔ supported check_9a4dde59e5ff_43 x :=
  supported_iff check_9a4dde59e5ff_43 x
example : tests check_9a4dde59e5ff_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第三十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7de2d199d388_33 : Rule := ⟨"7de2d199d388_33", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_7de2d199d388_33 (x : Evidence) :
    review check_7de2d199d388_33 x = .criminal ↔ supported check_7de2d199d388_33 x :=
  supported_iff check_7de2d199d388_33 x
example : tests check_7de2d199d388_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ef5f872e704_41 : Rule := ⟨"8ef5f872e704_41", .criminal, "构成犯罪的"⟩
theorem rule_8ef5f872e704_41 (x : Evidence) :
    review check_8ef5f872e704_41 x = .criminal ↔ supported check_8ef5f872e704_41 x :=
  supported_iff check_8ef5f872e704_41 x
example : tests check_8ef5f872e704_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第四十五条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_639556777e20_45 : Rule := ⟨"639556777e20_45", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_639556777e20_45 (x : Evidence) :
    review check_639556777e20_45 x = .criminal ↔ supported check_639556777e20_45 x :=
  supported_iff check_639556777e20_45 x
example : tests check_639556777e20_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8621638f3179_45 : Rule := ⟨"8621638f3179_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_8621638f3179_45 (x : Evidence) :
    review check_8621638f3179_45 x = .follow ↔ supported check_8621638f3179_45 x :=
  supported_iff check_8621638f3179_45 x
example : tests check_8621638f3179_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3386188d33d6_36 : Rule := ⟨"3386188d33d6_36", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3386188d33d6_36 (x : Evidence) :
    review check_3386188d33d6_36 x = .follow ↔ supported check_3386188d33d6_36 x :=
  supported_iff check_3386188d33d6_36 x
example : tests check_3386188d33d6_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第二十三条（节选）　违反本条例的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ab5d506e1e08_23 : Rule := ⟨"ab5d506e1e08_23", .administrative, "违反本条例的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ab5d506e1e08_23 (x : Evidence) :
    review check_ab5d506e1e08_23 x = .follow ↔ supported check_ab5d506e1e08_23 x :=
  supported_iff check_ab5d506e1e08_23 x
example : tests check_ab5d506e1e08_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bfbeabfd8dc9_36 : Rule := ⟨"bfbeabfd8dc9_36", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_bfbeabfd8dc9_36 (x : Evidence) :
    review check_bfbeabfd8dc9_36 x = .follow ↔ supported check_bfbeabfd8dc9_36 x :=
  supported_iff check_bfbeabfd8dc9_36 x
example : tests check_bfbeabfd8dc9_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第二十七条（节选）　违反本条例的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2c00c8acf75e_27 : Rule := ⟨"2c00c8acf75e_27", .administrative, "违反本条例的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2c00c8acf75e_27 (x : Evidence) :
    review check_2c00c8acf75e_27 x = .follow ↔ supported check_2c00c8acf75e_27 x :=
  supported_iff check_2c00c8acf75e_27 x
example : tests check_2c00c8acf75e_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8874c67ea657_59 : Rule := ⟨"8874c67ea657_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_8874c67ea657_59 (x : Evidence) :
    review check_8874c67ea657_59 x = .follow ↔ supported check_8874c67ea657_59 x :=
  supported_iff check_8874c67ea657_59 x
example : tests check_8874c67ea657_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第六十三条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50e39c7537f2_63 : Rule := ⟨"50e39c7537f2_63", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_50e39c7537f2_63 (x : Evidence) :
    review check_50e39c7537f2_63 x = .criminal ↔ supported check_50e39c7537f2_63 x :=
  supported_iff check_50e39c7537f2_63 x
example : tests check_50e39c7537f2_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_41aaf2065c3f_48 : Rule := ⟨"41aaf2065c3f_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_41aaf2065c3f_48 (x : Evidence) :
    review check_41aaf2065c3f_48 x = .follow ↔ supported check_41aaf2065c3f_48 x :=
  supported_iff check_41aaf2065c3f_48 x
example : tests check_41aaf2065c3f_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第二十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_733d5bc98035_20 : Rule := ⟨"733d5bc98035_20", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_733d5bc98035_20 (x : Evidence) :
    review check_733d5bc98035_20 x = .follow ↔ supported check_733d5bc98035_20 x :=
  supported_iff check_733d5bc98035_20 x
example : tests check_733d5bc98035_20 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_cd402b52b1fa_32 : Rule := ⟨"cd402b52b1fa_32", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_cd402b52b1fa_32 (x : Evidence) :
    review check_cd402b52b1fa_32 x = .follow ↔ supported check_cd402b52b1fa_32 x :=
  supported_iff check_cd402b52b1fa_32 x
example : tests check_cd402b52b1fa_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ccccba7c81f0_64 : Rule := ⟨"ccccba7c81f0_64", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ccccba7c81f0_64 (x : Evidence) :
    review check_ccccba7c81f0_64 x = .follow ↔ supported check_ccccba7c81f0_64 x :=
  supported_iff check_ccccba7c81f0_64 x
example : tests check_ccccba7c81f0_64 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_77ad534b25e0_30 : Rule := ⟨"77ad534b25e0_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_77ad534b25e0_30 (x : Evidence) :
    review check_77ad534b25e0_30 x = .follow ↔ supported check_77ad534b25e0_30 x :=
  supported_iff check_77ad534b25e0_30 x
example : tests check_77ad534b25e0_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_edb23f184acc_14 : Rule := ⟨"edb23f184acc_14", .regulations, "法律、法规另有规定的"⟩
theorem rule_edb23f184acc_14 (x : Evidence) :
    review check_edb23f184acc_14 x = .follow ↔ supported check_edb23f184acc_14 x :=
  supported_iff check_edb23f184acc_14 x
example : tests check_edb23f184acc_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edb23f184acc_42 : Rule := ⟨"edb23f184acc_42", .criminal, "构成犯罪的"⟩
theorem rule_edb23f184acc_42 (x : Evidence) :
    review check_edb23f184acc_42 x = .criminal ↔ supported check_edb23f184acc_42 x :=
  supported_iff check_edb23f184acc_42 x
example : tests check_edb23f184acc_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c7969bfd8c5_38 : Rule := ⟨"8c7969bfd8c5_38", .criminal, "构成犯罪的"⟩
theorem rule_8c7969bfd8c5_38 (x : Evidence) :
    review check_8c7969bfd8c5_38 x = .criminal ↔ supported check_8c7969bfd8c5_38 x :=
  supported_iff check_8c7969bfd8c5_38 x
example : tests check_8c7969bfd8c5_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_93dc882ded32_53 : Rule := ⟨"93dc882ded32_53", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_93dc882ded32_53 (x : Evidence) :
    review check_93dc882ded32_53 x = .follow ↔ supported check_93dc882ded32_53 x :=
  supported_iff check_93dc882ded32_53 x
example : tests check_93dc882ded32_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d499ecdbddb1_45 : Rule := ⟨"d499ecdbddb1_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d499ecdbddb1_45 (x : Evidence) :
    review check_d499ecdbddb1_45 x = .follow ↔ supported check_d499ecdbddb1_45 x :=
  supported_iff check_d499ecdbddb1_45 x
example : tests check_d499ecdbddb1_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_07db8d648960_2 : Rule := ⟨"07db8d648960_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_07db8d648960_2 (x : Evidence) :
    review check_07db8d648960_2 x = .follow ↔ supported check_07db8d648960_2 x :=
  supported_iff check_07db8d648960_2 x
example : tests check_07db8d648960_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_07db8d648960_46 : Rule := ⟨"07db8d648960_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_07db8d648960_46 (x : Evidence) :
    review check_07db8d648960_46 x = .follow ↔ supported check_07db8d648960_46 x :=
  supported_iff check_07db8d648960_46 x
example : tests check_07db8d648960_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_d5c92af4539d_2 : Rule := ⟨"d5c92af4539d_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_d5c92af4539d_2 (x : Evidence) :
    review check_d5c92af4539d_2 x = .follow ↔ supported check_d5c92af4539d_2 x :=
  supported_iff check_d5c92af4539d_2 x
example : tests check_d5c92af4539d_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b8ea50ba8504_33 : Rule := ⟨"b8ea50ba8504_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b8ea50ba8504_33 (x : Evidence) :
    review check_b8ea50ba8504_33 x = .follow ↔ supported check_b8ea50ba8504_33 x :=
  supported_iff check_b8ea50ba8504_33 x
example : tests check_b8ea50ba8504_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5d48e7916ba_44 : Rule := ⟨"a5d48e7916ba_44", .criminal, "构成犯罪的"⟩
theorem rule_a5d48e7916ba_44 (x : Evidence) :
    review check_a5d48e7916ba_44 x = .criminal ↔ supported check_a5d48e7916ba_44 x :=
  supported_iff check_a5d48e7916ba_44 x
example : tests check_a5d48e7916ba_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5d48e7916ba_46 : Rule := ⟨"a5d48e7916ba_46", .criminal, "构成犯罪的"⟩
theorem rule_a5d48e7916ba_46 (x : Evidence) :
    review check_a5d48e7916ba_46 x = .criminal ↔ supported check_a5d48e7916ba_46 x :=
  supported_iff check_a5d48e7916ba_46 x
example : tests check_a5d48e7916ba_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5d48e7916ba_47 : Rule := ⟨"a5d48e7916ba_47", .criminal, "构成犯罪的"⟩
theorem rule_a5d48e7916ba_47 (x : Evidence) :
    review check_a5d48e7916ba_47 x = .criminal ↔ supported check_a5d48e7916ba_47 x :=
  supported_iff check_a5d48e7916ba_47 x
example : tests check_a5d48e7916ba_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5d48e7916ba_48 : Rule := ⟨"a5d48e7916ba_48", .criminal, "构成犯罪的"⟩
theorem rule_a5d48e7916ba_48 (x : Evidence) :
    review check_a5d48e7916ba_48 x = .criminal ↔ supported check_a5d48e7916ba_48 x :=
  supported_iff check_a5d48e7916ba_48 x
example : tests check_a5d48e7916ba_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e1daa62f07b2_44 : Rule := ⟨"e1daa62f07b2_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e1daa62f07b2_44 (x : Evidence) :
    review check_e1daa62f07b2_44 x = .follow ↔ supported check_e1daa62f07b2_44 x :=
  supported_iff check_e1daa62f07b2_44 x
example : tests check_e1daa62f07b2_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7934e130489a_39 : Rule := ⟨"7934e130489a_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_7934e130489a_39 (x : Evidence) :
    review check_7934e130489a_39 x = .follow ↔ supported check_7934e130489a_39 x :=
  supported_iff check_7934e130489a_39 x
example : tests check_7934e130489a_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_97c2d006f5e4_31 : Rule := ⟨"97c2d006f5e4_31", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_97c2d006f5e4_31 (x : Evidence) :
    review check_97c2d006f5e4_31 x = .follow ↔ supported check_97c2d006f5e4_31 x :=
  supported_iff check_97c2d006f5e4_31 x
example : tests check_97c2d006f5e4_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b99909327e05_48 : Rule := ⟨"b99909327e05_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b99909327e05_48 (x : Evidence) :
    review check_b99909327e05_48 x = .follow ↔ supported check_b99909327e05_48 x :=
  supported_iff check_b99909327e05_48 x
example : tests check_b99909327e05_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5235ea733c1f_39 : Rule := ⟨"5235ea733c1f_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5235ea733c1f_39 (x : Evidence) :
    review check_5235ea733c1f_39 x = .follow ↔ supported check_5235ea733c1f_39 x :=
  supported_iff check_5235ea733c1f_39 x
example : tests check_5235ea733c1f_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_611dfddf80fa_26 : Rule := ⟨"611dfddf80fa_26", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_611dfddf80fa_26 (x : Evidence) :
    review check_611dfddf80fa_26 x = .follow ↔ supported check_611dfddf80fa_26 x :=
  supported_iff check_611dfddf80fa_26 x
example : tests check_611dfddf80fa_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9a4be0f5e2d3_30 : Rule := ⟨"9a4be0f5e2d3_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9a4be0f5e2d3_30 (x : Evidence) :
    review check_9a4be0f5e2d3_30 x = .follow ↔ supported check_9a4be0f5e2d3_30 x :=
  supported_iff check_9a4be0f5e2d3_30 x
example : tests check_9a4be0f5e2d3_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0f4c5c2f849f_45 : Rule := ⟨"0f4c5c2f849f_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0f4c5c2f849f_45 (x : Evidence) :
    review check_0f4c5c2f849f_45 x = .follow ↔ supported check_0f4c5c2f849f_45 x :=
  supported_iff check_0f4c5c2f849f_45 x
example : tests check_0f4c5c2f849f_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2a1744aeb26f_17 : Rule := ⟨"2a1744aeb26f_17", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2a1744aeb26f_17 (x : Evidence) :
    review check_2a1744aeb26f_17 x = .follow ↔ supported check_2a1744aeb26f_17 x :=
  supported_iff check_2a1744aeb26f_17 x
example : tests check_2a1744aeb26f_17 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_cd41d87a21bb_32 : Rule := ⟨"cd41d87a21bb_32", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_cd41d87a21bb_32 (x : Evidence) :
    review check_cd41d87a21bb_32 x = .follow ↔ supported check_cd41d87a21bb_32 x :=
  supported_iff check_cd41d87a21bb_32 x
example : tests check_cd41d87a21bb_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9f30a973ea2c_40 : Rule := ⟨"9f30a973ea2c_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9f30a973ea2c_40 (x : Evidence) :
    review check_9f30a973ea2c_40 x = .follow ↔ supported check_9f30a973ea2c_40 x :=
  supported_iff check_9f30a973ea2c_40 x
example : tests check_9f30a973ea2c_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6ee22d207577_31 : Rule := ⟨"6ee22d207577_31", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6ee22d207577_31 (x : Evidence) :
    review check_6ee22d207577_31 x = .follow ↔ supported check_6ee22d207577_31 x :=
  supported_iff check_6ee22d207577_31 x
example : tests check_6ee22d207577_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3c86310b273e_59 : Rule := ⟨"3c86310b273e_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3c86310b273e_59 (x : Evidence) :
    review check_3c86310b273e_59 x = .follow ↔ supported check_3c86310b273e_59 x :=
  supported_iff check_3c86310b273e_59 x
example : tests check_3c86310b273e_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1ff1733f35b3_48 : Rule := ⟨"1ff1733f35b3_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_1ff1733f35b3_48 (x : Evidence) :
    review check_1ff1733f35b3_48 x = .follow ↔ supported check_1ff1733f35b3_48 x :=
  supported_iff check_1ff1733f35b3_48 x
example : tests check_1ff1733f35b3_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2b02537c1054_39 : Rule := ⟨"2b02537c1054_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2b02537c1054_39 (x : Evidence) :
    review check_2b02537c1054_39 x = .follow ↔ supported check_2b02537c1054_39 x :=
  supported_iff check_2b02537c1054_39 x
example : tests check_2b02537c1054_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8c2858cb0fb8_40 : Rule := ⟨"8c2858cb0fb8_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_8c2858cb0fb8_40 (x : Evidence) :
    review check_8c2858cb0fb8_40 x = .follow ↔ supported check_8c2858cb0fb8_40 x :=
  supported_iff check_8c2858cb0fb8_40 x
example : tests check_8c2858cb0fb8_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bb778b941e24_43 : Rule := ⟨"bb778b941e24_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_bb778b941e24_43 (x : Evidence) :
    review check_bb778b941e24_43 x = .follow ↔ supported check_bb778b941e24_43 x :=
  supported_iff check_bb778b941e24_43 x
example : tests check_bb778b941e24_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_f8c3d578aea2_42 : Rule := ⟨"f8c3d578aea2_42", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_f8c3d578aea2_42 (x : Evidence) :
    review check_f8c3d578aea2_42 x = .follow ↔ supported check_f8c3d578aea2_42 x :=
  supported_iff check_f8c3d578aea2_42 x
example : tests check_f8c3d578aea2_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_798d0aa54709_50 : Rule := ⟨"798d0aa54709_50", .criminal, "构成犯罪的"⟩
theorem rule_798d0aa54709_50 (x : Evidence) :
    review check_798d0aa54709_50 x = .criminal ↔ supported check_798d0aa54709_50 x :=
  supported_iff check_798d0aa54709_50 x
example : tests check_798d0aa54709_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1b573c856149_21 : Rule := ⟨"1b573c856149_21", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_1b573c856149_21 (x : Evidence) :
    review check_1b573c856149_21 x = .follow ↔ supported check_1b573c856149_21 x :=
  supported_iff check_1b573c856149_21 x
example : tests check_1b573c856149_21 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2f965052cd82_64 : Rule := ⟨"2f965052cd82_64", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2f965052cd82_64 (x : Evidence) :
    review check_2f965052cd82_64 x = .follow ↔ supported check_2f965052cd82_64 x :=
  supported_iff check_2f965052cd82_64 x
example : tests check_2f965052cd82_64 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_db3c70e51283_75 : Rule := ⟨"db3c70e51283_75", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_db3c70e51283_75 (x : Evidence) :
    review check_db3c70e51283_75 x = .follow ↔ supported check_db3c70e51283_75 x :=
  supported_iff check_db3c70e51283_75 x
example : tests check_db3c70e51283_75 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a30362540735_22 : Rule := ⟨"a30362540735_22", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a30362540735_22 (x : Evidence) :
    review check_a30362540735_22 x = .follow ↔ supported check_a30362540735_22 x :=
  supported_iff check_a30362540735_22 x
example : tests check_a30362540735_22 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d649c9985651_51 : Rule := ⟨"d649c9985651_51", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d649c9985651_51 (x : Evidence) :
    review check_d649c9985651_51 x = .follow ↔ supported check_d649c9985651_51 x :=
  supported_iff check_d649c9985651_51 x
example : tests check_d649c9985651_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2076f8be197a_41 : Rule := ⟨"2076f8be197a_41", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2076f8be197a_41 (x : Evidence) :
    review check_2076f8be197a_41 x = .follow ↔ supported check_2076f8be197a_41 x :=
  supported_iff check_2076f8be197a_41 x
example : tests check_2076f8be197a_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_cc537830a43c_52 : Rule := ⟨"cc537830a43c_52", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_cc537830a43c_52 (x : Evidence) :
    review check_cc537830a43c_52 x = .follow ↔ supported check_cc537830a43c_52 x :=
  supported_iff check_cc537830a43c_52 x
example : tests check_cc537830a43c_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f99aa438d81a_59 : Rule := ⟨"f99aa438d81a_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f99aa438d81a_59 (x : Evidence) :
    review check_f99aa438d81a_59 x = .follow ↔ supported check_f99aa438d81a_59 x :=
  supported_iff check_f99aa438d81a_59 x
example : tests check_f99aa438d81a_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_45cded9256a2_46 : Rule := ⟨"45cded9256a2_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_45cded9256a2_46 (x : Evidence) :
    review check_45cded9256a2_46 x = .follow ↔ supported check_45cded9256a2_46 x :=
  supported_iff check_45cded9256a2_46 x
example : tests check_45cded9256a2_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_84498656d85e_75 : Rule := ⟨"84498656d85e_75", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_84498656d85e_75 (x : Evidence) :
    review check_84498656d85e_75 x = .follow ↔ supported check_84498656d85e_75 x :=
  supported_iff check_84498656d85e_75 x
example : tests check_84498656d85e_75 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_eb63b04da706_50 : Rule := ⟨"eb63b04da706_50", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_eb63b04da706_50 (x : Evidence) :
    review check_eb63b04da706_50 x = .follow ↔ supported check_eb63b04da706_50 x :=
  supported_iff check_eb63b04da706_50 x
example : tests check_eb63b04da706_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_66259d4643ca_29 : Rule := ⟨"66259d4643ca_29", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_66259d4643ca_29 (x : Evidence) :
    review check_66259d4643ca_29 x = .follow ↔ supported check_66259d4643ca_29 x :=
  supported_iff check_66259d4643ca_29 x
example : tests check_66259d4643ca_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2f95ac4c9517_47 : Rule := ⟨"2f95ac4c9517_47", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2f95ac4c9517_47 (x : Evidence) :
    review check_2f95ac4c9517_47 x = .follow ↔ supported check_2f95ac4c9517_47 x :=
  supported_iff check_2f95ac4c9517_47 x
example : tests check_2f95ac4c9517_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a0a93f3d2fce_50 : Rule := ⟨"a0a93f3d2fce_50", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a0a93f3d2fce_50 (x : Evidence) :
    review check_a0a93f3d2fce_50 x = .follow ↔ supported check_a0a93f3d2fce_50 x :=
  supported_iff check_a0a93f3d2fce_50 x
example : tests check_a0a93f3d2fce_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c35b945643f9_14 : Rule := ⟨"c35b945643f9_14", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c35b945643f9_14 (x : Evidence) :
    review check_c35b945643f9_14 x = .follow ↔ supported check_c35b945643f9_14 x :=
  supported_iff check_c35b945643f9_14 x
example : tests check_c35b945643f9_14 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1084ab218d70_43 : Rule := ⟨"1084ab218d70_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_1084ab218d70_43 (x : Evidence) :
    review check_1084ab218d70_43 x = .follow ↔ supported check_1084ab218d70_43 x :=
  supported_iff check_1084ab218d70_43 x
example : tests check_1084ab218d70_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e81b1a594a42_53 : Rule := ⟨"e81b1a594a42_53", .criminal, "构成犯罪的"⟩
theorem rule_e81b1a594a42_53 (x : Evidence) :
    review check_e81b1a594a42_53 x = .criminal ↔ supported check_e81b1a594a42_53 x :=
  supported_iff check_e81b1a594a42_53 x
example : tests check_e81b1a594a42_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e81b1a594a42_54 : Rule := ⟨"e81b1a594a42_54", .criminal, "构成犯罪的"⟩
theorem rule_e81b1a594a42_54 (x : Evidence) :
    review check_e81b1a594a42_54 x = .criminal ↔ supported check_e81b1a594a42_54 x :=
  supported_iff check_e81b1a594a42_54 x
example : tests check_e81b1a594a42_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ca370df2a79b_40 : Rule := ⟨"ca370df2a79b_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ca370df2a79b_40 (x : Evidence) :
    review check_ca370df2a79b_40 x = .follow ↔ supported check_ca370df2a79b_40 x :=
  supported_iff check_ca370df2a79b_40 x
example : tests check_ca370df2a79b_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c27d52a2c860_49 : Rule := ⟨"c27d52a2c860_49", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_c27d52a2c860_49 (x : Evidence) :
    review check_c27d52a2c860_49 x = .follow ↔ supported check_c27d52a2c860_49 x :=
  supported_iff check_c27d52a2c860_49 x
example : tests check_c27d52a2c860_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ea62e8493e30_26 : Rule := ⟨"ea62e8493e30_26", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ea62e8493e30_26 (x : Evidence) :
    review check_ea62e8493e30_26 x = .follow ↔ supported check_ea62e8493e30_26 x :=
  supported_iff check_ea62e8493e30_26 x
example : tests check_ea62e8493e30_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1bc26374fed5_39 : Rule := ⟨"1bc26374fed5_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_1bc26374fed5_39 (x : Evidence) :
    review check_1bc26374fed5_39 x = .follow ↔ supported check_1bc26374fed5_39 x :=
  supported_iff check_1bc26374fed5_39 x
example : tests check_1bc26374fed5_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第五十九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_d5b278273081_59 : Rule := ⟨"d5b278273081_59", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_d5b278273081_59 (x : Evidence) :
    review check_d5b278273081_59 x = .follow ↔ supported check_d5b278273081_59 x :=
  supported_iff check_d5b278273081_59 x
example : tests check_d5b278273081_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d5b278273081_71 : Rule := ⟨"d5b278273081_71", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d5b278273081_71 (x : Evidence) :
    review check_d5b278273081_71 x = .follow ↔ supported check_d5b278273081_71 x :=
  supported_iff check_d5b278273081_71 x
example : tests check_d5b278273081_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8361e885f9b8_19 : Rule := ⟨"8361e885f9b8_19", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8361e885f9b8_19 (x : Evidence) :
    review check_8361e885f9b8_19 x = .follow ↔ supported check_8361e885f9b8_19 x :=
  supported_iff check_8361e885f9b8_19 x
example : tests check_8361e885f9b8_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e87d283d2616_39 : Rule := ⟨"e87d283d2616_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e87d283d2616_39 (x : Evidence) :
    review check_e87d283d2616_39 x = .follow ↔ supported check_e87d283d2616_39 x :=
  supported_iff check_e87d283d2616_39 x
example : tests check_e87d283d2616_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_95084866da84_50 : Rule := ⟨"95084866da84_50", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_95084866da84_50 (x : Evidence) :
    review check_95084866da84_50 x = .follow ↔ supported check_95084866da84_50 x :=
  supported_iff check_95084866da84_50 x
example : tests check_95084866da84_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3c5f1e60fb23_34 : Rule := ⟨"3c5f1e60fb23_34", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3c5f1e60fb23_34 (x : Evidence) :
    review check_3c5f1e60fb23_34 x = .follow ↔ supported check_3c5f1e60fb23_34 x :=
  supported_iff check_3c5f1e60fb23_34 x
example : tests check_3c5f1e60fb23_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_eadb481e1c82_43 : Rule := ⟨"eadb481e1c82_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_eadb481e1c82_43 (x : Evidence) :
    review check_eadb481e1c82_43 x = .follow ↔ supported check_eadb481e1c82_43 x :=
  supported_iff check_eadb481e1c82_43 x
example : tests check_eadb481e1c82_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_27d97e437ab1_41 : Rule := ⟨"27d97e437ab1_41", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_27d97e437ab1_41 (x : Evidence) :
    review check_27d97e437ab1_41 x = .follow ↔ supported check_27d97e437ab1_41 x :=
  supported_iff check_27d97e437ab1_41 x
example : tests check_27d97e437ab1_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_010f64d20836_42 : Rule := ⟨"010f64d20836_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_010f64d20836_42 (x : Evidence) :
    review check_010f64d20836_42 x = .follow ↔ supported check_010f64d20836_42 x :=
  supported_iff check_010f64d20836_42 x
example : tests check_010f64d20836_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87c4c658a4ee_25 : Rule := ⟨"87c4c658a4ee_25", .criminal, "构成犯罪的"⟩
theorem rule_87c4c658a4ee_25 (x : Evidence) :
    review check_87c4c658a4ee_25 x = .criminal ↔ supported check_87c4c658a4ee_25 x :=
  supported_iff check_87c4c658a4ee_25 x
example : tests check_87c4c658a4ee_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
