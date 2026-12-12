import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88ed7bdd31cf_34 : Rule := ⟨"88ed7bdd31cf_34", .criminal, "构成犯罪的"⟩
theorem rule_88ed7bdd31cf_34 (x : Evidence) :
    review check_88ed7bdd31cf_34 x = .criminal ↔ supported check_88ed7bdd31cf_34 x :=
  supported_iff check_88ed7bdd31cf_34 x
example : tests check_88ed7bdd31cf_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_73344a18beca_2 : Rule := ⟨"73344a18beca_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_73344a18beca_2 (x : Evidence) :
    review check_73344a18beca_2 x = .follow ↔ supported check_73344a18beca_2 x :=
  supported_iff check_73344a18beca_2 x
example : tests check_73344a18beca_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73344a18beca_74 : Rule := ⟨"73344a18beca_74", .criminal, "构成犯罪的"⟩
theorem rule_73344a18beca_74 (x : Evidence) :
    review check_73344a18beca_74 x = .criminal ↔ supported check_73344a18beca_74 x :=
  supported_iff check_73344a18beca_74 x
example : tests check_73344a18beca_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_73344a18beca_75 : Rule := ⟨"73344a18beca_75", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_73344a18beca_75 (x : Evidence) :
    review check_73344a18beca_75 x = .follow ↔ supported check_73344a18beca_75 x :=
  supported_iff check_73344a18beca_75 x
example : tests check_73344a18beca_75 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b5ad3b45515_29 : Rule := ⟨"9b5ad3b45515_29", .criminal, "构成犯罪的"⟩
theorem rule_9b5ad3b45515_29 (x : Evidence) :
    review check_9b5ad3b45515_29 x = .criminal ↔ supported check_9b5ad3b45515_29 x :=
  supported_iff check_9b5ad3b45515_29 x
example : tests check_9b5ad3b45515_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b472300564e1_48 : Rule := ⟨"b472300564e1_48", .criminal, "构成犯罪的"⟩
theorem rule_b472300564e1_48 (x : Evidence) :
    review check_b472300564e1_48 x = .criminal ↔ supported check_b472300564e1_48 x :=
  supported_iff check_b472300564e1_48 x
example : tests check_b472300564e1_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b472300564e1_52 : Rule := ⟨"b472300564e1_52", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b472300564e1_52 (x : Evidence) :
    review check_b472300564e1_52 x = .follow ↔ supported check_b472300564e1_52 x :=
  supported_iff check_b472300564e1_52 x
example : tests check_b472300564e1_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0495550ab552_43 : Rule := ⟨"0495550ab552_43", .criminal, "构成犯罪的"⟩
theorem rule_0495550ab552_43 (x : Evidence) :
    review check_0495550ab552_43 x = .criminal ↔ supported check_0495550ab552_43 x :=
  supported_iff check_0495550ab552_43 x
example : tests check_0495550ab552_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0495550ab552_56 : Rule := ⟨"0495550ab552_56", .criminal, "构成犯罪的"⟩
theorem rule_0495550ab552_56 (x : Evidence) :
    review check_0495550ab552_56 x = .criminal ↔ supported check_0495550ab552_56 x :=
  supported_iff check_0495550ab552_56 x
example : tests check_0495550ab552_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a63e96a1814e_23 : Rule := ⟨"a63e96a1814e_23", .criminal, "构成犯罪的"⟩
theorem rule_a63e96a1814e_23 (x : Evidence) :
    review check_a63e96a1814e_23 x = .criminal ↔ supported check_a63e96a1814e_23 x :=
  supported_iff check_a63e96a1814e_23 x
example : tests check_a63e96a1814e_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d2efe5c1d31_43 : Rule := ⟨"2d2efe5c1d31_43", .criminal, "构成犯罪的"⟩
theorem rule_2d2efe5c1d31_43 (x : Evidence) :
    review check_2d2efe5c1d31_43 x = .criminal ↔ supported check_2d2efe5c1d31_43 x :=
  supported_iff check_2d2efe5c1d31_43 x
example : tests check_2d2efe5c1d31_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bef07a7c59a9_42 : Rule := ⟨"bef07a7c59a9_42", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_bef07a7c59a9_42 (x : Evidence) :
    review check_bef07a7c59a9_42 x = .follow ↔ supported check_bef07a7c59a9_42 x :=
  supported_iff check_bef07a7c59a9_42 x
example : tests check_bef07a7c59a9_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_d6c95ee6fdca_2 : Rule := ⟨"d6c95ee6fdca_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_d6c95ee6fdca_2 (x : Evidence) :
    review check_d6c95ee6fdca_2 x = .follow ↔ supported check_d6c95ee6fdca_2 x :=
  supported_iff check_d6c95ee6fdca_2 x
example : tests check_d6c95ee6fdca_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6c95ee6fdca_83 : Rule := ⟨"d6c95ee6fdca_83", .criminal, "构成犯罪的"⟩
theorem rule_d6c95ee6fdca_83 (x : Evidence) :
    review check_d6c95ee6fdca_83 x = .criminal ↔ supported check_d6c95ee6fdca_83 x :=
  supported_iff check_d6c95ee6fdca_83 x
example : tests check_d6c95ee6fdca_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3783eef4937_28 : Rule := ⟨"f3783eef4937_28", .criminal, "构成犯罪的"⟩
theorem rule_f3783eef4937_28 (x : Evidence) :
    review check_f3783eef4937_28 x = .criminal ↔ supported check_f3783eef4937_28 x :=
  supported_iff check_f3783eef4937_28 x
example : tests check_f3783eef4937_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_945afbc0a546_56 : Rule := ⟨"945afbc0a546_56", .criminal, "构成犯罪的"⟩
theorem rule_945afbc0a546_56 (x : Evidence) :
    review check_945afbc0a546_56 x = .criminal ↔ supported check_945afbc0a546_56 x :=
  supported_iff check_945afbc0a546_56 x
example : tests check_945afbc0a546_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2acda9c27ecf_43 : Rule := ⟨"2acda9c27ecf_43", .criminal, "构成犯罪的"⟩
theorem rule_2acda9c27ecf_43 (x : Evidence) :
    review check_2acda9c27ecf_43 x = .criminal ↔ supported check_2acda9c27ecf_43 x :=
  supported_iff check_2acda9c27ecf_43 x
example : tests check_2acda9c27ecf_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f346e22ed29_18 : Rule := ⟨"6f346e22ed29_18", .criminal, "构成犯罪的"⟩
theorem rule_6f346e22ed29_18 (x : Evidence) :
    review check_6f346e22ed29_18 x = .criminal ↔ supported check_6f346e22ed29_18 x :=
  supported_iff check_6f346e22ed29_18 x
example : tests check_6f346e22ed29_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8c89f888c171_30 : Rule := ⟨"8c89f888c171_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_8c89f888c171_30 (x : Evidence) :
    review check_8c89f888c171_30 x = .follow ↔ supported check_8c89f888c171_30 x :=
  supported_iff check_8c89f888c171_30 x
example : tests check_8c89f888c171_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c89f888c171_33 : Rule := ⟨"8c89f888c171_33", .criminal, "构成犯罪的"⟩
theorem rule_8c89f888c171_33 (x : Evidence) :
    review check_8c89f888c171_33 x = .criminal ↔ supported check_8c89f888c171_33 x :=
  supported_iff check_8c89f888c171_33 x
example : tests check_8c89f888c171_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f9021159113_44 : Rule := ⟨"6f9021159113_44", .criminal, "构成犯罪的"⟩
theorem rule_6f9021159113_44 (x : Evidence) :
    review check_6f9021159113_44 x = .criminal ↔ supported check_6f9021159113_44 x :=
  supported_iff check_6f9021159113_44 x
example : tests check_6f9021159113_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_646339c1cae0_61 : Rule := ⟨"646339c1cae0_61", .criminal, "构成犯罪的"⟩
theorem rule_646339c1cae0_61 (x : Evidence) :
    review check_646339c1cae0_61 x = .criminal ↔ supported check_646339c1cae0_61 x :=
  supported_iff check_646339c1cae0_61 x
example : tests check_646339c1cae0_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_646339c1cae0_62 : Rule := ⟨"646339c1cae0_62", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_646339c1cae0_62 (x : Evidence) :
    review check_646339c1cae0_62 x = .follow ↔ supported check_646339c1cae0_62 x :=
  supported_iff check_646339c1cae0_62 x
example : tests check_646339c1cae0_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7782c8f83ee5_29 : Rule := ⟨"7782c8f83ee5_29", .criminal, "构成犯罪的"⟩
theorem rule_7782c8f83ee5_29 (x : Evidence) :
    review check_7782c8f83ee5_29 x = .criminal ↔ supported check_7782c8f83ee5_29 x :=
  supported_iff check_7782c8f83ee5_29 x
example : tests check_7782c8f83ee5_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60ebaf5d7016_35 : Rule := ⟨"60ebaf5d7016_35", .criminal, "构成犯罪的"⟩
theorem rule_60ebaf5d7016_35 (x : Evidence) :
    review check_60ebaf5d7016_35 x = .criminal ↔ supported check_60ebaf5d7016_35 x :=
  supported_iff check_60ebaf5d7016_35 x
example : tests check_60ebaf5d7016_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60ebaf5d7016_36 : Rule := ⟨"60ebaf5d7016_36", .criminal, "构成犯罪的"⟩
theorem rule_60ebaf5d7016_36 (x : Evidence) :
    review check_60ebaf5d7016_36 x = .criminal ↔ supported check_60ebaf5d7016_36 x :=
  supported_iff check_60ebaf5d7016_36 x
example : tests check_60ebaf5d7016_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60ebaf5d7016_38 : Rule := ⟨"60ebaf5d7016_38", .criminal, "构成犯罪的"⟩
theorem rule_60ebaf5d7016_38 (x : Evidence) :
    review check_60ebaf5d7016_38 x = .criminal ↔ supported check_60ebaf5d7016_38 x :=
  supported_iff check_60ebaf5d7016_38 x
example : tests check_60ebaf5d7016_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_0b7bf317dc4a_58 : Rule := ⟨"0b7bf317dc4a_58", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_0b7bf317dc4a_58 (x : Evidence) :
    review check_0b7bf317dc4a_58 x = .follow ↔ supported check_0b7bf317dc4a_58 x :=
  supported_iff check_0b7bf317dc4a_58 x
example : tests check_0b7bf317dc4a_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38bcbcf0f3e8_22 : Rule := ⟨"38bcbcf0f3e8_22", .criminal, "构成犯罪的"⟩
theorem rule_38bcbcf0f3e8_22 (x : Evidence) :
    review check_38bcbcf0f3e8_22 x = .criminal ↔ supported check_38bcbcf0f3e8_22 x :=
  supported_iff check_38bcbcf0f3e8_22 x
example : tests check_38bcbcf0f3e8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_aa0082819e1f_2 : Rule := ⟨"aa0082819e1f_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_aa0082819e1f_2 (x : Evidence) :
    review check_aa0082819e1f_2 x = .follow ↔ supported check_aa0082819e1f_2 x :=
  supported_iff check_aa0082819e1f_2 x
example : tests check_aa0082819e1f_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa0082819e1f_68 : Rule := ⟨"aa0082819e1f_68", .criminal, "构成犯罪的"⟩
theorem rule_aa0082819e1f_68 (x : Evidence) :
    review check_aa0082819e1f_68 x = .criminal ↔ supported check_aa0082819e1f_68 x :=
  supported_iff check_aa0082819e1f_68 x
example : tests check_aa0082819e1f_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa0082819e1f_69 : Rule := ⟨"aa0082819e1f_69", .criminal, "构成犯罪的"⟩
theorem rule_aa0082819e1f_69 (x : Evidence) :
    review check_aa0082819e1f_69 x = .criminal ↔ supported check_aa0082819e1f_69 x :=
  supported_iff check_aa0082819e1f_69 x
example : tests check_aa0082819e1f_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_aa0082819e1f_70 : Rule := ⟨"aa0082819e1f_70", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_aa0082819e1f_70 (x : Evidence) :
    review check_aa0082819e1f_70 x = .follow ↔ supported check_aa0082819e1f_70 x :=
  supported_iff check_aa0082819e1f_70 x
example : tests check_aa0082819e1f_70 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第四十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_52075afc5d6d_40 : Rule := ⟨"52075afc5d6d_40", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_52075afc5d6d_40 (x : Evidence) :
    review check_52075afc5d6d_40 x = .criminal ↔ supported check_52075afc5d6d_40 x :=
  supported_iff check_52075afc5d6d_40 x
example : tests check_52075afc5d6d_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73c3d006b287_44 : Rule := ⟨"73c3d006b287_44", .criminal, "构成犯罪的"⟩
theorem rule_73c3d006b287_44 (x : Evidence) :
    review check_73c3d006b287_44 x = .criminal ↔ supported check_73c3d006b287_44 x :=
  supported_iff check_73c3d006b287_44 x
example : tests check_73c3d006b287_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db7f0d5d78cf_18 : Rule := ⟨"db7f0d5d78cf_18", .criminal, "构成犯罪的"⟩
theorem rule_db7f0d5d78cf_18 (x : Evidence) :
    review check_db7f0d5d78cf_18 x = .criminal ↔ supported check_db7f0d5d78cf_18 x :=
  supported_iff check_db7f0d5d78cf_18 x
example : tests check_db7f0d5d78cf_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db7f0d5d78cf_23 : Rule := ⟨"db7f0d5d78cf_23", .criminal, "构成犯罪的"⟩
theorem rule_db7f0d5d78cf_23 (x : Evidence) :
    review check_db7f0d5d78cf_23 x = .criminal ↔ supported check_db7f0d5d78cf_23 x :=
  supported_iff check_db7f0d5d78cf_23 x
example : tests check_db7f0d5d78cf_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b28f62dd237_26 : Rule := ⟨"7b28f62dd237_26", .criminal, "构成犯罪的"⟩
theorem rule_7b28f62dd237_26 (x : Evidence) :
    review check_7b28f62dd237_26 x = .criminal ↔ supported check_7b28f62dd237_26 x :=
  supported_iff check_7b28f62dd237_26 x
example : tests check_7b28f62dd237_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b28f62dd237_27 : Rule := ⟨"7b28f62dd237_27", .criminal, "构成犯罪的"⟩
theorem rule_7b28f62dd237_27 (x : Evidence) :
    review check_7b28f62dd237_27 x = .criminal ↔ supported check_7b28f62dd237_27 x :=
  supported_iff check_7b28f62dd237_27 x
example : tests check_7b28f62dd237_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f478852bd49_53 : Rule := ⟨"7f478852bd49_53", .criminal, "构成犯罪的"⟩
theorem rule_7f478852bd49_53 (x : Evidence) :
    review check_7f478852bd49_53 x = .criminal ↔ supported check_7f478852bd49_53 x :=
  supported_iff check_7f478852bd49_53 x
example : tests check_7f478852bd49_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f478852bd49_55 : Rule := ⟨"7f478852bd49_55", .criminal, "构成犯罪的"⟩
theorem rule_7f478852bd49_55 (x : Evidence) :
    review check_7f478852bd49_55 x = .criminal ↔ supported check_7f478852bd49_55 x :=
  supported_iff check_7f478852bd49_55 x
example : tests check_7f478852bd49_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64f566872831_46 : Rule := ⟨"64f566872831_46", .criminal, "构成犯罪的"⟩
theorem rule_64f566872831_46 (x : Evidence) :
    review check_64f566872831_46 x = .criminal ↔ supported check_64f566872831_46 x :=
  supported_iff check_64f566872831_46 x
example : tests check_64f566872831_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64f566872831_47 : Rule := ⟨"64f566872831_47", .criminal, "构成犯罪的"⟩
theorem rule_64f566872831_47 (x : Evidence) :
    review check_64f566872831_47 x = .criminal ↔ supported check_64f566872831_47 x :=
  supported_iff check_64f566872831_47 x
example : tests check_64f566872831_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9a3280ebba_22 : Rule := ⟨"8c9a3280ebba_22", .criminal, "构成犯罪的"⟩
theorem rule_8c9a3280ebba_22 (x : Evidence) :
    review check_8c9a3280ebba_22 x = .criminal ↔ supported check_8c9a3280ebba_22 x :=
  supported_iff check_8c9a3280ebba_22 x
example : tests check_8c9a3280ebba_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9a3280ebba_24 : Rule := ⟨"8c9a3280ebba_24", .criminal, "构成犯罪的"⟩
theorem rule_8c9a3280ebba_24 (x : Evidence) :
    review check_8c9a3280ebba_24 x = .criminal ↔ supported check_8c9a3280ebba_24 x :=
  supported_iff check_8c9a3280ebba_24 x
example : tests check_8c9a3280ebba_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e18947a3f914_54 : Rule := ⟨"e18947a3f914_54", .criminal, "构成犯罪的"⟩
theorem rule_e18947a3f914_54 (x : Evidence) :
    review check_e18947a3f914_54 x = .criminal ↔ supported check_e18947a3f914_54 x :=
  supported_iff check_e18947a3f914_54 x
example : tests check_e18947a3f914_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e18947a3f914_55 : Rule := ⟨"e18947a3f914_55", .criminal, "构成犯罪的"⟩
theorem rule_e18947a3f914_55 (x : Evidence) :
    review check_e18947a3f914_55 x = .criminal ↔ supported check_e18947a3f914_55 x :=
  supported_iff check_e18947a3f914_55 x
example : tests check_e18947a3f914_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd5dce7ffe4d_22 : Rule := ⟨"cd5dce7ffe4d_22", .criminal, "构成犯罪的"⟩
theorem rule_cd5dce7ffe4d_22 (x : Evidence) :
    review check_cd5dce7ffe4d_22 x = .criminal ↔ supported check_cd5dce7ffe4d_22 x :=
  supported_iff check_cd5dce7ffe4d_22 x
example : tests check_cd5dce7ffe4d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_517a249f2352_57 : Rule := ⟨"517a249f2352_57", .criminal, "构成犯罪的"⟩
theorem rule_517a249f2352_57 (x : Evidence) :
    review check_517a249f2352_57 x = .criminal ↔ supported check_517a249f2352_57 x :=
  supported_iff check_517a249f2352_57 x
example : tests check_517a249f2352_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_517a249f2352_59 : Rule := ⟨"517a249f2352_59", .criminal, "构成犯罪的"⟩
theorem rule_517a249f2352_59 (x : Evidence) :
    review check_517a249f2352_59 x = .criminal ↔ supported check_517a249f2352_59 x :=
  supported_iff check_517a249f2352_59 x
example : tests check_517a249f2352_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a92ef30ec1ab_44 : Rule := ⟨"a92ef30ec1ab_44", .criminal, "构成犯罪的"⟩
theorem rule_a92ef30ec1ab_44 (x : Evidence) :
    review check_a92ef30ec1ab_44 x = .criminal ↔ supported check_a92ef30ec1ab_44 x :=
  supported_iff check_a92ef30ec1ab_44 x
example : tests check_a92ef30ec1ab_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a92ef30ec1ab_45 : Rule := ⟨"a92ef30ec1ab_45", .criminal, "构成犯罪的"⟩
theorem rule_a92ef30ec1ab_45 (x : Evidence) :
    review check_a92ef30ec1ab_45 x = .criminal ↔ supported check_a92ef30ec1ab_45 x :=
  supported_iff check_a92ef30ec1ab_45 x
example : tests check_a92ef30ec1ab_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc47210bdaa4_21 : Rule := ⟨"fc47210bdaa4_21", .criminal, "构成犯罪的"⟩
theorem rule_fc47210bdaa4_21 (x : Evidence) :
    review check_fc47210bdaa4_21 x = .criminal ↔ supported check_fc47210bdaa4_21 x :=
  supported_iff check_fc47210bdaa4_21 x
example : tests check_fc47210bdaa4_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c082dad216e7_2 : Rule := ⟨"c082dad216e7_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_c082dad216e7_2 (x : Evidence) :
    review check_c082dad216e7_2 x = .follow ↔ supported check_c082dad216e7_2 x :=
  supported_iff check_c082dad216e7_2 x
example : tests check_c082dad216e7_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8ffb56a6d1d_60 : Rule := ⟨"b8ffb56a6d1d_60", .criminal, "构成犯罪的"⟩
theorem rule_b8ffb56a6d1d_60 (x : Evidence) :
    review check_b8ffb56a6d1d_60 x = .criminal ↔ supported check_b8ffb56a6d1d_60 x :=
  supported_iff check_b8ffb56a6d1d_60 x
example : tests check_b8ffb56a6d1d_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b8ffb56a6d1d_66 : Rule := ⟨"b8ffb56a6d1d_66", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b8ffb56a6d1d_66 (x : Evidence) :
    review check_b8ffb56a6d1d_66 x = .follow ↔ supported check_b8ffb56a6d1d_66 x :=
  supported_iff check_b8ffb56a6d1d_66 x
example : tests check_b8ffb56a6d1d_66 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c834a18e29e_35 : Rule := ⟨"7c834a18e29e_35", .criminal, "构成犯罪的"⟩
theorem rule_7c834a18e29e_35 (x : Evidence) :
    review check_7c834a18e29e_35 x = .criminal ↔ supported check_7c834a18e29e_35 x :=
  supported_iff check_7c834a18e29e_35 x
example : tests check_7c834a18e29e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ed51133e6c5_31 : Rule := ⟨"4ed51133e6c5_31", .criminal, "构成犯罪的"⟩
theorem rule_4ed51133e6c5_31 (x : Evidence) :
    review check_4ed51133e6c5_31 x = .criminal ↔ supported check_4ed51133e6c5_31 x :=
  supported_iff check_4ed51133e6c5_31 x
example : tests check_4ed51133e6c5_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第七十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_3448b42a8954_71 : Rule := ⟨"3448b42a8954_71", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_3448b42a8954_71 (x : Evidence) :
    review check_3448b42a8954_71 x = .follow ↔ supported check_3448b42a8954_71 x :=
  supported_iff check_3448b42a8954_71 x
example : tests check_3448b42a8954_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5332dcce0624_42 : Rule := ⟨"5332dcce0624_42", .criminal, "构成犯罪的"⟩
theorem rule_5332dcce0624_42 (x : Evidence) :
    review check_5332dcce0624_42 x = .criminal ↔ supported check_5332dcce0624_42 x :=
  supported_iff check_5332dcce0624_42 x
example : tests check_5332dcce0624_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4579c6346962_31 : Rule := ⟨"4579c6346962_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4579c6346962_31 (x : Evidence) :
    review check_4579c6346962_31 x = .follow ↔ supported check_4579c6346962_31 x :=
  supported_iff check_4579c6346962_31 x
example : tests check_4579c6346962_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4579c6346962_32 : Rule := ⟨"4579c6346962_32", .criminal, "构成犯罪的"⟩
theorem rule_4579c6346962_32 (x : Evidence) :
    review check_4579c6346962_32 x = .criminal ↔ supported check_4579c6346962_32 x :=
  supported_iff check_4579c6346962_32 x
example : tests check_4579c6346962_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e51433ff7a1e_23 : Rule := ⟨"e51433ff7a1e_23", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e51433ff7a1e_23 (x : Evidence) :
    review check_e51433ff7a1e_23 x = .follow ↔ supported check_e51433ff7a1e_23 x :=
  supported_iff check_e51433ff7a1e_23 x
example : tests check_e51433ff7a1e_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e51433ff7a1e_24 : Rule := ⟨"e51433ff7a1e_24", .criminal, "构成犯罪的"⟩
theorem rule_e51433ff7a1e_24 (x : Evidence) :
    review check_e51433ff7a1e_24 x = .criminal ↔ supported check_e51433ff7a1e_24 x :=
  supported_iff check_e51433ff7a1e_24 x
example : tests check_e51433ff7a1e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e51433ff7a1e_26 : Rule := ⟨"e51433ff7a1e_26", .criminal, "构成犯罪的"⟩
theorem rule_e51433ff7a1e_26 (x : Evidence) :
    review check_e51433ff7a1e_26 x = .criminal ↔ supported check_e51433ff7a1e_26 x :=
  supported_iff check_e51433ff7a1e_26 x
example : tests check_e51433ff7a1e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_89d26a5e34bd_40 : Rule := ⟨"89d26a5e34bd_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_89d26a5e34bd_40 (x : Evidence) :
    review check_89d26a5e34bd_40 x = .follow ↔ supported check_89d26a5e34bd_40 x :=
  supported_iff check_89d26a5e34bd_40 x
example : tests check_89d26a5e34bd_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89d26a5e34bd_44 : Rule := ⟨"89d26a5e34bd_44", .criminal, "构成犯罪的"⟩
theorem rule_89d26a5e34bd_44 (x : Evidence) :
    review check_89d26a5e34bd_44 x = .criminal ↔ supported check_89d26a5e34bd_44 x :=
  supported_iff check_89d26a5e34bd_44 x
example : tests check_89d26a5e34bd_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十一条（节选）　法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_2ad8874db37a_11 : Rule := ⟨"2ad8874db37a_11", .regulations, "法律、法规已有规定的"⟩
theorem rule_2ad8874db37a_11 (x : Evidence) :
    review check_2ad8874db37a_11 x = .follow ↔ supported check_2ad8874db37a_11 x :=
  supported_iff check_2ad8874db37a_11 x
example : tests check_2ad8874db37a_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ad8874db37a_28 : Rule := ⟨"2ad8874db37a_28", .criminal, "构成犯罪的"⟩
theorem rule_2ad8874db37a_28 (x : Evidence) :
    review check_2ad8874db37a_28 x = .criminal ↔ supported check_2ad8874db37a_28 x :=
  supported_iff check_2ad8874db37a_28 x
example : tests check_2ad8874db37a_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第二条（节选）　法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_a6c1c93fcfac_2 : Rule := ⟨"a6c1c93fcfac_2", .administrative, "法律、行政法规已有规定的"⟩
theorem rule_a6c1c93fcfac_2 (x : Evidence) :
    review check_a6c1c93fcfac_2 x = .follow ↔ supported check_a6c1c93fcfac_2 x :=
  supported_iff check_a6c1c93fcfac_2 x
example : tests check_a6c1c93fcfac_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6c1c93fcfac_73 : Rule := ⟨"a6c1c93fcfac_73", .criminal, "构成犯罪的"⟩
theorem rule_a6c1c93fcfac_73 (x : Evidence) :
    review check_a6c1c93fcfac_73 x = .criminal ↔ supported check_a6c1c93fcfac_73 x :=
  supported_iff check_a6c1c93fcfac_73 x
example : tests check_a6c1c93fcfac_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70c04c95a4c5_26 : Rule := ⟨"70c04c95a4c5_26", .criminal, "构成犯罪的"⟩
theorem rule_70c04c95a4c5_26 (x : Evidence) :
    review check_70c04c95a4c5_26 x = .criminal ↔ supported check_70c04c95a4c5_26 x :=
  supported_iff check_70c04c95a4c5_26 x
example : tests check_70c04c95a4c5_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_70c04c95a4c5_28 : Rule := ⟨"70c04c95a4c5_28", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_70c04c95a4c5_28 (x : Evidence) :
    review check_70c04c95a4c5_28 x = .follow ↔ supported check_70c04c95a4c5_28 x :=
  supported_iff check_70c04c95a4c5_28 x
example : tests check_70c04c95a4c5_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5ea3bef7e3b_39 : Rule := ⟨"f5ea3bef7e3b_39", .criminal, "构成犯罪的"⟩
theorem rule_f5ea3bef7e3b_39 (x : Evidence) :
    review check_f5ea3bef7e3b_39 x = .criminal ↔ supported check_f5ea3bef7e3b_39 x :=
  supported_iff check_f5ea3bef7e3b_39 x
example : tests check_f5ea3bef7e3b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5ea3bef7e3b_40 : Rule := ⟨"f5ea3bef7e3b_40", .criminal, "构成犯罪的"⟩
theorem rule_f5ea3bef7e3b_40 (x : Evidence) :
    review check_f5ea3bef7e3b_40 x = .criminal ↔ supported check_f5ea3bef7e3b_40 x :=
  supported_iff check_f5ea3bef7e3b_40 x
example : tests check_f5ea3bef7e3b_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5ea3bef7e3b_41 : Rule := ⟨"f5ea3bef7e3b_41", .criminal, "构成犯罪的"⟩
theorem rule_f5ea3bef7e3b_41 (x : Evidence) :
    review check_f5ea3bef7e3b_41 x = .criminal ↔ supported check_f5ea3bef7e3b_41 x :=
  supported_iff check_f5ea3bef7e3b_41 x
example : tests check_f5ea3bef7e3b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_177328e32259_35 : Rule := ⟨"177328e32259_35", .criminal, "构成犯罪的"⟩
theorem rule_177328e32259_35 (x : Evidence) :
    review check_177328e32259_35 x = .criminal ↔ supported check_177328e32259_35 x :=
  supported_iff check_177328e32259_35 x
example : tests check_177328e32259_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第三十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_177328e32259_38 : Rule := ⟨"177328e32259_38", .regulations, "法律、法规另有规定的"⟩
theorem rule_177328e32259_38 (x : Evidence) :
    review check_177328e32259_38 x = .follow ↔ supported check_177328e32259_38 x :=
  supported_iff check_177328e32259_38 x
example : tests check_177328e32259_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7cdf2e70fbc_50 : Rule := ⟨"e7cdf2e70fbc_50", .criminal, "构成犯罪的"⟩
theorem rule_e7cdf2e70fbc_50 (x : Evidence) :
    review check_e7cdf2e70fbc_50 x = .criminal ↔ supported check_e7cdf2e70fbc_50 x :=
  supported_iff check_e7cdf2e70fbc_50 x
example : tests check_e7cdf2e70fbc_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、行政法规有规定的，从其规定。
法律行政法规转致
-/
def check_e7cdf2e70fbc_51 : Rule := ⟨"e7cdf2e70fbc_51", .administrative, "违反本条例规定的其他行为，法律、行政法规有规定的"⟩
theorem rule_e7cdf2e70fbc_51 (x : Evidence) :
    review check_e7cdf2e70fbc_51 x = .follow ↔ supported check_e7cdf2e70fbc_51 x :=
  supported_iff check_e7cdf2e70fbc_51 x
example : tests check_e7cdf2e70fbc_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abaa2ad4b8a0_18 : Rule := ⟨"abaa2ad4b8a0_18", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_abaa2ad4b8a0_18 (x : Evidence) :
    review check_abaa2ad4b8a0_18 x = .criminal ↔ supported check_abaa2ad4b8a0_18 x :=
  supported_iff check_abaa2ad4b8a0_18 x
example : tests check_abaa2ad4b8a0_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
