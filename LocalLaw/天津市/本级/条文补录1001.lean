import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33d26e8efb13_73 : Rule := ⟨"33d26e8efb13_73", .criminal, "构成犯罪的"⟩
theorem rule_33d26e8efb13_73 (x : Evidence) :
    review check_33d26e8efb13_73 x = .criminal ↔ supported check_33d26e8efb13_73 x :=
  supported_iff check_33d26e8efb13_73 x
example : tests check_33d26e8efb13_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33d26e8efb13_74 : Rule := ⟨"33d26e8efb13_74", .criminal, "构成犯罪的"⟩
theorem rule_33d26e8efb13_74 (x : Evidence) :
    review check_33d26e8efb13_74 x = .criminal ↔ supported check_33d26e8efb13_74 x :=
  supported_iff check_33d26e8efb13_74 x
example : tests check_33d26e8efb13_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_fe8bfe3d2452_30 : Rule := ⟨"fe8bfe3d2452_30", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_fe8bfe3d2452_30 (x : Evidence) :
    review check_fe8bfe3d2452_30 x = .follow ↔ supported check_fe8bfe3d2452_30 x :=
  supported_iff check_fe8bfe3d2452_30 x
example : tests check_fe8bfe3d2452_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe8bfe3d2452_58 : Rule := ⟨"fe8bfe3d2452_58", .criminal, "构成犯罪的"⟩
theorem rule_fe8bfe3d2452_58 (x : Evidence) :
    review check_fe8bfe3d2452_58 x = .criminal ↔ supported check_fe8bfe3d2452_58 x :=
  supported_iff check_fe8bfe3d2452_58 x
example : tests check_fe8bfe3d2452_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8975c7c9aa4_68 : Rule := ⟨"a8975c7c9aa4_68", .criminal, "构成犯罪的"⟩
theorem rule_a8975c7c9aa4_68 (x : Evidence) :
    review check_a8975c7c9aa4_68 x = .criminal ↔ supported check_a8975c7c9aa4_68 x :=
  supported_iff check_a8975c7c9aa4_68 x
example : tests check_a8975c7c9aa4_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c412e2e5f2d1_29 : Rule := ⟨"c412e2e5f2d1_29", .criminal, "构成犯罪的"⟩
theorem rule_c412e2e5f2d1_29 (x : Evidence) :
    review check_c412e2e5f2d1_29 x = .criminal ↔ supported check_c412e2e5f2d1_29 x :=
  supported_iff check_c412e2e5f2d1_29 x
example : tests check_c412e2e5f2d1_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78f151ec4977_59 : Rule := ⟨"78f151ec4977_59", .criminal, "构成犯罪的"⟩
theorem rule_78f151ec4977_59 (x : Evidence) :
    review check_78f151ec4977_59 x = .criminal ↔ supported check_78f151ec4977_59 x :=
  supported_iff check_78f151ec4977_59 x
example : tests check_78f151ec4977_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78f151ec4977_60 : Rule := ⟨"78f151ec4977_60", .criminal, "构成犯罪的"⟩
theorem rule_78f151ec4977_60 (x : Evidence) :
    review check_78f151ec4977_60 x = .criminal ↔ supported check_78f151ec4977_60 x :=
  supported_iff check_78f151ec4977_60 x
example : tests check_78f151ec4977_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市企业职工民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b0c3ee2f14
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b0d181c5d4e_22 : Rule := ⟨"4b0d181c5d4e_22", .criminal, "构成犯罪的"⟩
theorem rule_4b0d181c5d4e_22 (x : Evidence) :
    review check_4b0d181c5d4e_22 x = .criminal ↔ supported check_4b0d181c5d4e_22 x :=
  supported_iff check_4b0d181c5d4e_22 x
example : tests check_4b0d181c5d4e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_545467a8a381_51 : Rule := ⟨"545467a8a381_51", .criminal, "构成犯罪的"⟩
theorem rule_545467a8a381_51 (x : Evidence) :
    review check_545467a8a381_51 x = .criminal ↔ supported check_545467a8a381_51 x :=
  supported_iff check_545467a8a381_51 x
example : tests check_545467a8a381_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_545467a8a381_53 : Rule := ⟨"545467a8a381_53", .criminal, "构成犯罪的"⟩
theorem rule_545467a8a381_53 (x : Evidence) :
    review check_545467a8a381_53 x = .criminal ↔ supported check_545467a8a381_53 x :=
  supported_iff check_545467a8a381_53 x
example : tests check_545467a8a381_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ce0f903c0b2_43 : Rule := ⟨"0ce0f903c0b2_43", .criminal, "构成犯罪的"⟩
theorem rule_0ce0f903c0b2_43 (x : Evidence) :
    review check_0ce0f903c0b2_43 x = .criminal ↔ supported check_0ce0f903c0b2_43 x :=
  supported_iff check_0ce0f903c0b2_43 x
example : tests check_0ce0f903c0b2_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1932c9dd51bc_50 : Rule := ⟨"1932c9dd51bc_50", .criminal, "构成犯罪的"⟩
theorem rule_1932c9dd51bc_50 (x : Evidence) :
    review check_1932c9dd51bc_50 x = .criminal ↔ supported check_1932c9dd51bc_50 x :=
  supported_iff check_1932c9dd51bc_50 x
example : tests check_1932c9dd51bc_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd08311c2ccb_52 : Rule := ⟨"fd08311c2ccb_52", .criminal, "构成犯罪的"⟩
theorem rule_fd08311c2ccb_52 (x : Evidence) :
    review check_fd08311c2ccb_52 x = .criminal ↔ supported check_fd08311c2ccb_52 x :=
  supported_iff check_fd08311c2ccb_52 x
example : tests check_fd08311c2ccb_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2523c83fab3b_53 : Rule := ⟨"2523c83fab3b_53", .criminal, "构成犯罪的"⟩
theorem rule_2523c83fab3b_53 (x : Evidence) :
    review check_2523c83fab3b_53 x = .criminal ↔ supported check_2523c83fab3b_53 x :=
  supported_iff check_2523c83fab3b_53 x
example : tests check_2523c83fab3b_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fa23c517bf7_47 : Rule := ⟨"6fa23c517bf7_47", .criminal, "构成犯罪的"⟩
theorem rule_6fa23c517bf7_47 (x : Evidence) :
    review check_6fa23c517bf7_47 x = .criminal ↔ supported check_6fa23c517bf7_47 x :=
  supported_iff check_6fa23c517bf7_47 x
example : tests check_6fa23c517bf7_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11b3d906f18f_51 : Rule := ⟨"11b3d906f18f_51", .criminal, "构成犯罪的"⟩
theorem rule_11b3d906f18f_51 (x : Evidence) :
    review check_11b3d906f18f_51 x = .criminal ↔ supported check_11b3d906f18f_51 x :=
  supported_iff check_11b3d906f18f_51 x
example : tests check_11b3d906f18f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11b3d906f18f_52 : Rule := ⟨"11b3d906f18f_52", .criminal, "构成犯罪的"⟩
theorem rule_11b3d906f18f_52 (x : Evidence) :
    review check_11b3d906f18f_52 x = .criminal ↔ supported check_11b3d906f18f_52 x :=
  supported_iff check_11b3d906f18f_52 x
example : tests check_11b3d906f18f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccea61a72eec_48 : Rule := ⟨"ccea61a72eec_48", .criminal, "构成犯罪的"⟩
theorem rule_ccea61a72eec_48 (x : Evidence) :
    review check_ccea61a72eec_48 x = .criminal ↔ supported check_ccea61a72eec_48 x :=
  supported_iff check_ccea61a72eec_48 x
example : tests check_ccea61a72eec_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccea61a72eec_49 : Rule := ⟨"ccea61a72eec_49", .criminal, "构成犯罪的"⟩
theorem rule_ccea61a72eec_49 (x : Evidence) :
    review check_ccea61a72eec_49 x = .criminal ↔ supported check_ccea61a72eec_49 x :=
  supported_iff check_ccea61a72eec_49 x
example : tests check_ccea61a72eec_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9bfd96fc31c7_30 : Rule := ⟨"9bfd96fc31c7_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9bfd96fc31c7_30 (x : Evidence) :
    review check_9bfd96fc31c7_30 x = .follow ↔ supported check_9bfd96fc31c7_30 x :=
  supported_iff check_9bfd96fc31c7_30 x
example : tests check_9bfd96fc31c7_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bfd96fc31c7_31 : Rule := ⟨"9bfd96fc31c7_31", .criminal, "构成犯罪的"⟩
theorem rule_9bfd96fc31c7_31 (x : Evidence) :
    review check_9bfd96fc31c7_31 x = .criminal ↔ supported check_9bfd96fc31c7_31 x :=
  supported_iff check_9bfd96fc31c7_31 x
example : tests check_9bfd96fc31c7_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e00f0a7cfa9_23 : Rule := ⟨"3e00f0a7cfa9_23", .criminal, "构成犯罪的"⟩
theorem rule_3e00f0a7cfa9_23 (x : Evidence) :
    review check_3e00f0a7cfa9_23 x = .criminal ↔ supported check_3e00f0a7cfa9_23 x :=
  supported_iff check_3e00f0a7cfa9_23 x
example : tests check_3e00f0a7cfa9_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_41fc1e2ce7db_54 : Rule := ⟨"41fc1e2ce7db_54", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_41fc1e2ce7db_54 (x : Evidence) :
    review check_41fc1e2ce7db_54 x = .follow ↔ supported check_41fc1e2ce7db_54 x :=
  supported_iff check_41fc1e2ce7db_54 x
example : tests check_41fc1e2ce7db_54 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41fc1e2ce7db_57 : Rule := ⟨"41fc1e2ce7db_57", .criminal, "构成犯罪的"⟩
theorem rule_41fc1e2ce7db_57 (x : Evidence) :
    review check_41fc1e2ce7db_57 x = .criminal ↔ supported check_41fc1e2ce7db_57 x :=
  supported_iff check_41fc1e2ce7db_57 x
example : tests check_41fc1e2ce7db_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第四十条（节选）　对违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_dfe24e93943f_40 : Rule := ⟨"dfe24e93943f_40", .regulations, "对违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_dfe24e93943f_40 (x : Evidence) :
    review check_dfe24e93943f_40 x = .follow ↔ supported check_dfe24e93943f_40 x :=
  supported_iff check_dfe24e93943f_40 x
example : tests check_dfe24e93943f_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee90328799ee_28 : Rule := ⟨"ee90328799ee_28", .criminal, "构成犯罪的"⟩
theorem rule_ee90328799ee_28 (x : Evidence) :
    review check_ee90328799ee_28 x = .criminal ↔ supported check_ee90328799ee_28 x :=
  supported_iff check_ee90328799ee_28 x
example : tests check_ee90328799ee_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f36e820925ef_36 : Rule := ⟨"f36e820925ef_36", .criminal, "构成犯罪的"⟩
theorem rule_f36e820925ef_36 (x : Evidence) :
    review check_f36e820925ef_36 x = .criminal ↔ supported check_f36e820925ef_36 x :=
  supported_iff check_f36e820925ef_36 x
example : tests check_f36e820925ef_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46b7a8148646_26 : Rule := ⟨"46b7a8148646_26", .criminal, "构成犯罪的"⟩
theorem rule_46b7a8148646_26 (x : Evidence) :
    review check_46b7a8148646_26 x = .criminal ↔ supported check_46b7a8148646_26 x :=
  supported_iff check_46b7a8148646_26 x
example : tests check_46b7a8148646_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47538edad17c_33 : Rule := ⟨"47538edad17c_33", .criminal, "构成犯罪的"⟩
theorem rule_47538edad17c_33 (x : Evidence) :
    review check_47538edad17c_33 x = .criminal ↔ supported check_47538edad17c_33 x :=
  supported_iff check_47538edad17c_33 x
example : tests check_47538edad17c_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1f051990a50_50 : Rule := ⟨"c1f051990a50_50", .criminal, "构成犯罪的"⟩
theorem rule_c1f051990a50_50 (x : Evidence) :
    review check_c1f051990a50_50 x = .criminal ↔ supported check_c1f051990a50_50 x :=
  supported_iff check_c1f051990a50_50 x
example : tests check_c1f051990a50_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1f051990a50_52 : Rule := ⟨"c1f051990a50_52", .criminal, "构成犯罪的"⟩
theorem rule_c1f051990a50_52 (x : Evidence) :
    review check_c1f051990a50_52 x = .criminal ↔ supported check_c1f051990a50_52 x :=
  supported_iff check_c1f051990a50_52 x
example : tests check_c1f051990a50_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d55b85f46_46 : Rule := ⟨"140d55b85f46_46", .criminal, "构成犯罪的"⟩
theorem rule_140d55b85f46_46 (x : Evidence) :
    review check_140d55b85f46_46 x = .criminal ↔ supported check_140d55b85f46_46 x :=
  supported_iff check_140d55b85f46_46 x
example : tests check_140d55b85f46_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d55b85f46_47 : Rule := ⟨"140d55b85f46_47", .criminal, "构成犯罪的"⟩
theorem rule_140d55b85f46_47 (x : Evidence) :
    review check_140d55b85f46_47 x = .criminal ↔ supported check_140d55b85f46_47 x :=
  supported_iff check_140d55b85f46_47 x
example : tests check_140d55b85f46_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_140d55b85f46_53 : Rule := ⟨"140d55b85f46_53", .criminal, "构成犯罪的"⟩
theorem rule_140d55b85f46_53 (x : Evidence) :
    review check_140d55b85f46_53 x = .criminal ↔ supported check_140d55b85f46_53 x :=
  supported_iff check_140d55b85f46_53 x
example : tests check_140d55b85f46_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3983896a840e_22 : Rule := ⟨"3983896a840e_22", .criminal, "构成犯罪的"⟩
theorem rule_3983896a840e_22 (x : Evidence) :
    review check_3983896a840e_22 x = .criminal ↔ supported check_3983896a840e_22 x :=
  supported_iff check_3983896a840e_22 x
example : tests check_3983896a840e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3983896a840e_26 : Rule := ⟨"3983896a840e_26", .criminal, "构成犯罪的"⟩
theorem rule_3983896a840e_26 (x : Evidence) :
    review check_3983896a840e_26 x = .criminal ↔ supported check_3983896a840e_26 x :=
  supported_iff check_3983896a840e_26 x
example : tests check_3983896a840e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3983896a840e_27 : Rule := ⟨"3983896a840e_27", .criminal, "构成犯罪的"⟩
theorem rule_3983896a840e_27 (x : Evidence) :
    review check_3983896a840e_27 x = .criminal ↔ supported check_3983896a840e_27 x :=
  supported_iff check_3983896a840e_27 x
example : tests check_3983896a840e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adb92337add6_49 : Rule := ⟨"adb92337add6_49", .criminal, "构成犯罪的"⟩
theorem rule_adb92337add6_49 (x : Evidence) :
    review check_adb92337add6_49 x = .criminal ↔ supported check_adb92337add6_49 x :=
  supported_iff check_adb92337add6_49 x
example : tests check_adb92337add6_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d66391822e46_33 : Rule := ⟨"d66391822e46_33", .criminal, "构成犯罪的"⟩
theorem rule_d66391822e46_33 (x : Evidence) :
    review check_d66391822e46_33 x = .criminal ↔ supported check_d66391822e46_33 x :=
  supported_iff check_d66391822e46_33 x
example : tests check_d66391822e46_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2fec6f709158_24 : Rule := ⟨"2fec6f709158_24", .criminal, "构成犯罪的"⟩
theorem rule_2fec6f709158_24 (x : Evidence) :
    review check_2fec6f709158_24 x = .criminal ↔ supported check_2fec6f709158_24 x :=
  supported_iff check_2fec6f709158_24 x
example : tests check_2fec6f709158_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2fec6f709158_26 : Rule := ⟨"2fec6f709158_26", .criminal, "构成犯罪的"⟩
theorem rule_2fec6f709158_26 (x : Evidence) :
    review check_2fec6f709158_26 x = .criminal ↔ supported check_2fec6f709158_26 x :=
  supported_iff check_2fec6f709158_26 x
example : tests check_2fec6f709158_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb0a147a2168_48 : Rule := ⟨"cb0a147a2168_48", .criminal, "构成犯罪的"⟩
theorem rule_cb0a147a2168_48 (x : Evidence) :
    review check_cb0a147a2168_48 x = .criminal ↔ supported check_cb0a147a2168_48 x :=
  supported_iff check_cb0a147a2168_48 x
example : tests check_cb0a147a2168_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69180cb24895_47 : Rule := ⟨"69180cb24895_47", .criminal, "构成犯罪的"⟩
theorem rule_69180cb24895_47 (x : Evidence) :
    review check_69180cb24895_47 x = .criminal ↔ supported check_69180cb24895_47 x :=
  supported_iff check_69180cb24895_47 x
example : tests check_69180cb24895_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e9379235293_39 : Rule := ⟨"9e9379235293_39", .criminal, "构成犯罪的"⟩
theorem rule_9e9379235293_39 (x : Evidence) :
    review check_9e9379235293_39 x = .criminal ↔ supported check_9e9379235293_39 x :=
  supported_iff check_9e9379235293_39 x
example : tests check_9e9379235293_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e9379235293_43 : Rule := ⟨"9e9379235293_43", .criminal, "构成犯罪的"⟩
theorem rule_9e9379235293_43 (x : Evidence) :
    review check_9e9379235293_43 x = .criminal ↔ supported check_9e9379235293_43 x :=
  supported_iff check_9e9379235293_43 x
example : tests check_9e9379235293_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b45572ad6059_34 : Rule := ⟨"b45572ad6059_34", .criminal, "构成犯罪的"⟩
theorem rule_b45572ad6059_34 (x : Evidence) :
    review check_b45572ad6059_34 x = .criminal ↔ supported check_b45572ad6059_34 x :=
  supported_iff check_b45572ad6059_34 x
example : tests check_b45572ad6059_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b45572ad6059_36 : Rule := ⟨"b45572ad6059_36", .judicial, "构成犯罪的"⟩
theorem rule_b45572ad6059_36 (x : Evidence) :
    review check_b45572ad6059_36 x = .judicial ↔ supported check_b45572ad6059_36 x :=
  supported_iff check_b45572ad6059_36 x
example : tests check_b45572ad6059_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4b35057b5bb_69 : Rule := ⟨"a4b35057b5bb_69", .criminal, "构成犯罪的"⟩
theorem rule_a4b35057b5bb_69 (x : Evidence) :
    review check_a4b35057b5bb_69 x = .criminal ↔ supported check_a4b35057b5bb_69 x :=
  supported_iff check_a4b35057b5bb_69 x
example : tests check_a4b35057b5bb_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4b35057b5bb_70 : Rule := ⟨"a4b35057b5bb_70", .criminal, "构成犯罪的"⟩
theorem rule_a4b35057b5bb_70 (x : Evidence) :
    review check_a4b35057b5bb_70 x = .criminal ↔ supported check_a4b35057b5bb_70 x :=
  supported_iff check_a4b35057b5bb_70 x
example : tests check_a4b35057b5bb_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4b35057b5bb_80 : Rule := ⟨"a4b35057b5bb_80", .criminal, "构成犯罪的"⟩
theorem rule_a4b35057b5bb_80 (x : Evidence) :
    review check_a4b35057b5bb_80 x = .criminal ↔ supported check_a4b35057b5bb_80 x :=
  supported_iff check_a4b35057b5bb_80 x
example : tests check_a4b35057b5bb_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3edf90c2581f_55 : Rule := ⟨"3edf90c2581f_55", .criminal, "构成犯罪的"⟩
theorem rule_3edf90c2581f_55 (x : Evidence) :
    review check_3edf90c2581f_55 x = .criminal ↔ supported check_3edf90c2581f_55 x :=
  supported_iff check_3edf90c2581f_55 x
example : tests check_3edf90c2581f_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3edf90c2581f_58 : Rule := ⟨"3edf90c2581f_58", .criminal, "构成犯罪的"⟩
theorem rule_3edf90c2581f_58 (x : Evidence) :
    review check_3edf90c2581f_58 x = .criminal ↔ supported check_3edf90c2581f_58 x :=
  supported_iff check_3edf90c2581f_58 x
example : tests check_3edf90c2581f_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d03b7849f840_49 : Rule := ⟨"d03b7849f840_49", .criminal, "构成犯罪的"⟩
theorem rule_d03b7849f840_49 (x : Evidence) :
    review check_d03b7849f840_49 x = .criminal ↔ supported check_d03b7849f840_49 x :=
  supported_iff check_d03b7849f840_49 x
example : tests check_d03b7849f840_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1deeda4d6617_29 : Rule := ⟨"1deeda4d6617_29", .criminal, "构成犯罪的"⟩
theorem rule_1deeda4d6617_29 (x : Evidence) :
    review check_1deeda4d6617_29 x = .criminal ↔ supported check_1deeda4d6617_29 x :=
  supported_iff check_1deeda4d6617_29 x
example : tests check_1deeda4d6617_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1deeda4d6617_31 : Rule := ⟨"1deeda4d6617_31", .criminal, "构成犯罪的"⟩
theorem rule_1deeda4d6617_31 (x : Evidence) :
    review check_1deeda4d6617_31 x = .criminal ↔ supported check_1deeda4d6617_31 x :=
  supported_iff check_1deeda4d6617_31 x
example : tests check_1deeda4d6617_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6df7d35eabf_41 : Rule := ⟨"c6df7d35eabf_41", .criminal, "构成犯罪的"⟩
theorem rule_c6df7d35eabf_41 (x : Evidence) :
    review check_c6df7d35eabf_41 x = .criminal ↔ supported check_c6df7d35eabf_41 x :=
  supported_iff check_c6df7d35eabf_41 x
example : tests check_c6df7d35eabf_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6df7d35eabf_42 : Rule := ⟨"c6df7d35eabf_42", .criminal, "构成犯罪的"⟩
theorem rule_c6df7d35eabf_42 (x : Evidence) :
    review check_c6df7d35eabf_42 x = .criminal ↔ supported check_c6df7d35eabf_42 x :=
  supported_iff check_c6df7d35eabf_42 x
example : tests check_c6df7d35eabf_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2f1437f4504_86 : Rule := ⟨"c2f1437f4504_86", .criminal, "构成犯罪的"⟩
theorem rule_c2f1437f4504_86 (x : Evidence) :
    review check_c2f1437f4504_86 x = .criminal ↔ supported check_c2f1437f4504_86 x :=
  supported_iff check_c2f1437f4504_86 x
example : tests check_c2f1437f4504_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第八十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2f1437f4504_87 : Rule := ⟨"c2f1437f4504_87", .criminal, "构成犯罪的"⟩
theorem rule_c2f1437f4504_87 (x : Evidence) :
    review check_c2f1437f4504_87 x = .criminal ↔ supported check_c2f1437f4504_87 x :=
  supported_iff check_c2f1437f4504_87 x
example : tests check_c2f1437f4504_87 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbd99c4fbf77_59 : Rule := ⟨"bbd99c4fbf77_59", .criminal, "构成犯罪的"⟩
theorem rule_bbd99c4fbf77_59 (x : Evidence) :
    review check_bbd99c4fbf77_59 x = .criminal ↔ supported check_bbd99c4fbf77_59 x :=
  supported_iff check_bbd99c4fbf77_59 x
example : tests check_bbd99c4fbf77_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbd99c4fbf77_60 : Rule := ⟨"bbd99c4fbf77_60", .criminal, "构成犯罪的"⟩
theorem rule_bbd99c4fbf77_60 (x : Evidence) :
    review check_bbd99c4fbf77_60 x = .criminal ↔ supported check_bbd99c4fbf77_60 x :=
  supported_iff check_bbd99c4fbf77_60 x
example : tests check_bbd99c4fbf77_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8083ba54a43_42 : Rule := ⟨"b8083ba54a43_42", .criminal, "构成犯罪的"⟩
theorem rule_b8083ba54a43_42 (x : Evidence) :
    review check_b8083ba54a43_42 x = .criminal ↔ supported check_b8083ba54a43_42 x :=
  supported_iff check_b8083ba54a43_42 x
example : tests check_b8083ba54a43_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b8083ba54a43_43 : Rule := ⟨"b8083ba54a43_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b8083ba54a43_43 (x : Evidence) :
    review check_b8083ba54a43_43 x = .follow ↔ supported check_b8083ba54a43_43 x :=
  supported_iff check_b8083ba54a43_43 x
example : tests check_b8083ba54a43_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bb03f697d33_48 : Rule := ⟨"8bb03f697d33_48", .criminal, "构成犯罪的"⟩
theorem rule_8bb03f697d33_48 (x : Evidence) :
    review check_8bb03f697d33_48 x = .criminal ↔ supported check_8bb03f697d33_48 x :=
  supported_iff check_8bb03f697d33_48 x
example : tests check_8bb03f697d33_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bb03f697d33_49 : Rule := ⟨"8bb03f697d33_49", .criminal, "构成犯罪的"⟩
theorem rule_8bb03f697d33_49 (x : Evidence) :
    review check_8bb03f697d33_49 x = .criminal ↔ supported check_8bb03f697d33_49 x :=
  supported_iff check_8bb03f697d33_49 x
example : tests check_8bb03f697d33_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f06f2d45a09_34 : Rule := ⟨"8f06f2d45a09_34", .criminal, "构成犯罪的"⟩
theorem rule_8f06f2d45a09_34 (x : Evidence) :
    review check_8f06f2d45a09_34 x = .criminal ↔ supported check_8f06f2d45a09_34 x :=
  supported_iff check_8f06f2d45a09_34 x
example : tests check_8f06f2d45a09_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f06f2d45a09_35 : Rule := ⟨"8f06f2d45a09_35", .criminal, "构成犯罪的"⟩
theorem rule_8f06f2d45a09_35 (x : Evidence) :
    review check_8f06f2d45a09_35 x = .criminal ↔ supported check_8f06f2d45a09_35 x :=
  supported_iff check_8f06f2d45a09_35 x
example : tests check_8f06f2d45a09_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f06f2d45a09_37 : Rule := ⟨"8f06f2d45a09_37", .criminal, "构成犯罪的"⟩
theorem rule_8f06f2d45a09_37 (x : Evidence) :
    review check_8f06f2d45a09_37 x = .criminal ↔ supported check_8f06f2d45a09_37 x :=
  supported_iff check_8f06f2d45a09_37 x
example : tests check_8f06f2d45a09_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4973dc53ebc4_56 : Rule := ⟨"4973dc53ebc4_56", .criminal, "构成犯罪的"⟩
theorem rule_4973dc53ebc4_56 (x : Evidence) :
    review check_4973dc53ebc4_56 x = .criminal ↔ supported check_4973dc53ebc4_56 x :=
  supported_iff check_4973dc53ebc4_56 x
example : tests check_4973dc53ebc4_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_4973dc53ebc4_70 : Rule := ⟨"4973dc53ebc4_70", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_4973dc53ebc4_70 (x : Evidence) :
    review check_4973dc53ebc4_70 x = .follow ↔ supported check_4973dc53ebc4_70 x :=
  supported_iff check_4973dc53ebc4_70 x
example : tests check_4973dc53ebc4_70 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_1b004e01d568_62 : Rule := ⟨"1b004e01d568_62", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_1b004e01d568_62 (x : Evidence) :
    review check_1b004e01d568_62 x = .follow ↔ supported check_1b004e01d568_62 x :=
  supported_iff check_1b004e01d568_62 x
example : tests check_1b004e01d568_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b05ff8383ac8_30 : Rule := ⟨"b05ff8383ac8_30", .criminal, "构成犯罪的"⟩
theorem rule_b05ff8383ac8_30 (x : Evidence) :
    review check_b05ff8383ac8_30 x = .criminal ↔ supported check_b05ff8383ac8_30 x :=
  supported_iff check_b05ff8383ac8_30 x
example : tests check_b05ff8383ac8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83ad3ddb4c04_47 : Rule := ⟨"83ad3ddb4c04_47", .criminal, "构成犯罪的"⟩
theorem rule_83ad3ddb4c04_47 (x : Evidence) :
    review check_83ad3ddb4c04_47 x = .criminal ↔ supported check_83ad3ddb4c04_47 x :=
  supported_iff check_83ad3ddb4c04_47 x
example : tests check_83ad3ddb4c04_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83ad3ddb4c04_51 : Rule := ⟨"83ad3ddb4c04_51", .criminal, "构成犯罪的"⟩
theorem rule_83ad3ddb4c04_51 (x : Evidence) :
    review check_83ad3ddb4c04_51 x = .criminal ↔ supported check_83ad3ddb4c04_51 x :=
  supported_iff check_83ad3ddb4c04_51 x
example : tests check_83ad3ddb4c04_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3456a7933764_49 : Rule := ⟨"3456a7933764_49", .criminal, "构成犯罪的"⟩
theorem rule_3456a7933764_49 (x : Evidence) :
    review check_3456a7933764_49 x = .criminal ↔ supported check_3456a7933764_49 x :=
  supported_iff check_3456a7933764_49 x
example : tests check_3456a7933764_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14e681cbdce0_44 : Rule := ⟨"14e681cbdce0_44", .criminal, "构成犯罪的"⟩
theorem rule_14e681cbdce0_44 (x : Evidence) :
    review check_14e681cbdce0_44 x = .criminal ↔ supported check_14e681cbdce0_44 x :=
  supported_iff check_14e681cbdce0_44 x
example : tests check_14e681cbdce0_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14e681cbdce0_45 : Rule := ⟨"14e681cbdce0_45", .criminal, "构成犯罪的"⟩
theorem rule_14e681cbdce0_45 (x : Evidence) :
    review check_14e681cbdce0_45 x = .criminal ↔ supported check_14e681cbdce0_45 x :=
  supported_iff check_14e681cbdce0_45 x
example : tests check_14e681cbdce0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_972744e0dccb_21 : Rule := ⟨"972744e0dccb_21", .criminal, "构成犯罪的"⟩
theorem rule_972744e0dccb_21 (x : Evidence) :
    review check_972744e0dccb_21 x = .criminal ↔ supported check_972744e0dccb_21 x :=
  supported_iff check_972744e0dccb_21 x
example : tests check_972744e0dccb_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b3b780d39d7_63 : Rule := ⟨"8b3b780d39d7_63", .criminal, "构成犯罪的"⟩
theorem rule_8b3b780d39d7_63 (x : Evidence) :
    review check_8b3b780d39d7_63 x = .criminal ↔ supported check_8b3b780d39d7_63 x :=
  supported_iff check_8b3b780d39d7_63 x
example : tests check_8b3b780d39d7_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dbe5e9489fa4_39 : Rule := ⟨"dbe5e9489fa4_39", .criminal, "构成犯罪的"⟩
theorem rule_dbe5e9489fa4_39 (x : Evidence) :
    review check_dbe5e9489fa4_39 x = .criminal ↔ supported check_dbe5e9489fa4_39 x :=
  supported_iff check_dbe5e9489fa4_39 x
example : tests check_dbe5e9489fa4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0eb69eaf61a_33 : Rule := ⟨"c0eb69eaf61a_33", .criminal, "构成犯罪的"⟩
theorem rule_c0eb69eaf61a_33 (x : Evidence) :
    review check_c0eb69eaf61a_33 x = .criminal ↔ supported check_c0eb69eaf61a_33 x :=
  supported_iff check_c0eb69eaf61a_33 x
example : tests check_c0eb69eaf61a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0eb69eaf61a_35 : Rule := ⟨"c0eb69eaf61a_35", .criminal, "构成犯罪的"⟩
theorem rule_c0eb69eaf61a_35 (x : Evidence) :
    review check_c0eb69eaf61a_35 x = .criminal ↔ supported check_c0eb69eaf61a_35 x :=
  supported_iff check_c0eb69eaf61a_35 x
example : tests check_c0eb69eaf61a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第二十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4b8fd15e81d3_20 : Rule := ⟨"4b8fd15e81d3_20", .judicial, "构成犯罪的"⟩
theorem rule_4b8fd15e81d3_20 (x : Evidence) :
    review check_4b8fd15e81d3_20 x = .judicial ↔ supported check_4b8fd15e81d3_20 x :=
  supported_iff check_4b8fd15e81d3_20 x
example : tests check_4b8fd15e81d3_20 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a0d0d1d67c3_45 : Rule := ⟨"3a0d0d1d67c3_45", .criminal, "构成犯罪的"⟩
theorem rule_3a0d0d1d67c3_45 (x : Evidence) :
    review check_3a0d0d1d67c3_45 x = .criminal ↔ supported check_3a0d0d1d67c3_45 x :=
  supported_iff check_3a0d0d1d67c3_45 x
example : tests check_3a0d0d1d67c3_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c74f1b2cd4e7_22 : Rule := ⟨"c74f1b2cd4e7_22", .criminal, "构成犯罪的"⟩
theorem rule_c74f1b2cd4e7_22 (x : Evidence) :
    review check_c74f1b2cd4e7_22 x = .criminal ↔ supported check_c74f1b2cd4e7_22 x :=
  supported_iff check_c74f1b2cd4e7_22 x
example : tests check_c74f1b2cd4e7_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c74f1b2cd4e7_24 : Rule := ⟨"c74f1b2cd4e7_24", .criminal, "构成犯罪的"⟩
theorem rule_c74f1b2cd4e7_24 (x : Evidence) :
    review check_c74f1b2cd4e7_24 x = .criminal ↔ supported check_c74f1b2cd4e7_24 x :=
  supported_iff check_c74f1b2cd4e7_24 x
example : tests check_c74f1b2cd4e7_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e2c415bb730_45 : Rule := ⟨"2e2c415bb730_45", .criminal, "构成犯罪的"⟩
theorem rule_2e2c415bb730_45 (x : Evidence) :
    review check_2e2c415bb730_45 x = .criminal ↔ supported check_2e2c415bb730_45 x :=
  supported_iff check_2e2c415bb730_45 x
example : tests check_2e2c415bb730_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e2c415bb730_48 : Rule := ⟨"2e2c415bb730_48", .criminal, "构成犯罪的"⟩
theorem rule_2e2c415bb730_48 (x : Evidence) :
    review check_2e2c415bb730_48 x = .criminal ↔ supported check_2e2c415bb730_48 x :=
  supported_iff check_2e2c415bb730_48 x
example : tests check_2e2c415bb730_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f6c88a4c174_39 : Rule := ⟨"2f6c88a4c174_39", .criminal, "构成犯罪的"⟩
theorem rule_2f6c88a4c174_39 (x : Evidence) :
    review check_2f6c88a4c174_39 x = .criminal ↔ supported check_2f6c88a4c174_39 x :=
  supported_iff check_2f6c88a4c174_39 x
example : tests check_2f6c88a4c174_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47bcc89184c6_45 : Rule := ⟨"47bcc89184c6_45", .criminal, "构成犯罪的"⟩
theorem rule_47bcc89184c6_45 (x : Evidence) :
    review check_47bcc89184c6_45 x = .criminal ↔ supported check_47bcc89184c6_45 x :=
  supported_iff check_47bcc89184c6_45 x
example : tests check_47bcc89184c6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a4c89ac941f_33 : Rule := ⟨"6a4c89ac941f_33", .criminal, "构成犯罪的"⟩
theorem rule_6a4c89ac941f_33 (x : Evidence) :
    review check_6a4c89ac941f_33 x = .criminal ↔ supported check_6a4c89ac941f_33 x :=
  supported_iff check_6a4c89ac941f_33 x
example : tests check_6a4c89ac941f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c2db3962bd1_44 : Rule := ⟨"1c2db3962bd1_44", .criminal, "构成犯罪的"⟩
theorem rule_1c2db3962bd1_44 (x : Evidence) :
    review check_1c2db3962bd1_44 x = .criminal ↔ supported check_1c2db3962bd1_44 x :=
  supported_iff check_1c2db3962bd1_44 x
example : tests check_1c2db3962bd1_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c2db3962bd1_45 : Rule := ⟨"1c2db3962bd1_45", .criminal, "构成犯罪的"⟩
theorem rule_1c2db3962bd1_45 (x : Evidence) :
    review check_1c2db3962bd1_45 x = .criminal ↔ supported check_1c2db3962bd1_45 x :=
  supported_iff check_1c2db3962bd1_45 x
example : tests check_1c2db3962bd1_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_1dfc1a041c05_36 : Rule := ⟨"1dfc1a041c05_36", .criminal, "构成犯罪的"⟩
theorem rule_1dfc1a041c05_36 (x : Evidence) :
    review check_1dfc1a041c05_36 x = .criminal ↔ supported check_1dfc1a041c05_36 x :=
  supported_iff check_1dfc1a041c05_36 x
example : tests check_1dfc1a041c05_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c3fd5a83cc88_44 : Rule := ⟨"c3fd5a83cc88_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c3fd5a83cc88_44 (x : Evidence) :
    review check_c3fd5a83cc88_44 x = .follow ↔ supported check_c3fd5a83cc88_44 x :=
  supported_iff check_c3fd5a83cc88_44 x
example : tests check_c3fd5a83cc88_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff8bfe264e50_28 : Rule := ⟨"ff8bfe264e50_28", .criminal, "构成犯罪的"⟩
theorem rule_ff8bfe264e50_28 (x : Evidence) :
    review check_ff8bfe264e50_28 x = .criminal ↔ supported check_ff8bfe264e50_28 x :=
  supported_iff check_ff8bfe264e50_28 x
example : tests check_ff8bfe264e50_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6583d99f1c45_30 : Rule := ⟨"6583d99f1c45_30", .criminal, "构成犯罪的"⟩
theorem rule_6583d99f1c45_30 (x : Evidence) :
    review check_6583d99f1c45_30 x = .criminal ↔ supported check_6583d99f1c45_30 x :=
  supported_iff check_6583d99f1c45_30 x
example : tests check_6583d99f1c45_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28bde0b0a6f8_64 : Rule := ⟨"28bde0b0a6f8_64", .criminal, "构成犯罪的"⟩
theorem rule_28bde0b0a6f8_64 (x : Evidence) :
    review check_28bde0b0a6f8_64 x = .criminal ↔ supported check_28bde0b0a6f8_64 x :=
  supported_iff check_28bde0b0a6f8_64 x
example : tests check_28bde0b0a6f8_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28bde0b0a6f8_65 : Rule := ⟨"28bde0b0a6f8_65", .criminal, "构成犯罪的"⟩
theorem rule_28bde0b0a6f8_65 (x : Evidence) :
    review check_28bde0b0a6f8_65 x = .criminal ↔ supported check_28bde0b0a6f8_65 x :=
  supported_iff check_28bde0b0a6f8_65 x
example : tests check_28bde0b0a6f8_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11269947277d_50 : Rule := ⟨"11269947277d_50", .criminal, "构成犯罪的"⟩
theorem rule_11269947277d_50 (x : Evidence) :
    review check_11269947277d_50 x = .criminal ↔ supported check_11269947277d_50 x :=
  supported_iff check_11269947277d_50 x
example : tests check_11269947277d_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11269947277d_53 : Rule := ⟨"11269947277d_53", .criminal, "构成犯罪的"⟩
theorem rule_11269947277d_53 (x : Evidence) :
    review check_11269947277d_53 x = .criminal ↔ supported check_11269947277d_53 x :=
  supported_iff check_11269947277d_53 x
example : tests check_11269947277d_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_733c1a1fa6bb_57 : Rule := ⟨"733c1a1fa6bb_57", .criminal, "构成犯罪的"⟩
theorem rule_733c1a1fa6bb_57 (x : Evidence) :
    review check_733c1a1fa6bb_57 x = .criminal ↔ supported check_733c1a1fa6bb_57 x :=
  supported_iff check_733c1a1fa6bb_57 x
example : tests check_733c1a1fa6bb_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_944667664713_34 : Rule := ⟨"944667664713_34", .criminal, "构成犯罪的"⟩
theorem rule_944667664713_34 (x : Evidence) :
    review check_944667664713_34 x = .criminal ↔ supported check_944667664713_34 x :=
  supported_iff check_944667664713_34 x
example : tests check_944667664713_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd2c5a07b0f7_42 : Rule := ⟨"fd2c5a07b0f7_42", .criminal, "构成犯罪的"⟩
theorem rule_fd2c5a07b0f7_42 (x : Evidence) :
    review check_fd2c5a07b0f7_42 x = .criminal ↔ supported check_fd2c5a07b0f7_42 x :=
  supported_iff check_fd2c5a07b0f7_42 x
example : tests check_fd2c5a07b0f7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e762b438bbcc_36 : Rule := ⟨"e762b438bbcc_36", .criminal, "构成犯罪的"⟩
theorem rule_e762b438bbcc_36 (x : Evidence) :
    review check_e762b438bbcc_36 x = .criminal ↔ supported check_e762b438bbcc_36 x :=
  supported_iff check_e762b438bbcc_36 x
example : tests check_e762b438bbcc_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ace1addfd1ec_47 : Rule := ⟨"ace1addfd1ec_47", .criminal, "构成犯罪的"⟩
theorem rule_ace1addfd1ec_47 (x : Evidence) :
    review check_ace1addfd1ec_47 x = .criminal ↔ supported check_ace1addfd1ec_47 x :=
  supported_iff check_ace1addfd1ec_47 x
example : tests check_ace1addfd1ec_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa359b6e4a3e_34 : Rule := ⟨"aa359b6e4a3e_34", .criminal, "构成犯罪的"⟩
theorem rule_aa359b6e4a3e_34 (x : Evidence) :
    review check_aa359b6e4a3e_34 x = .criminal ↔ supported check_aa359b6e4a3e_34 x :=
  supported_iff check_aa359b6e4a3e_34 x
example : tests check_aa359b6e4a3e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1a2fea0e82d_54 : Rule := ⟨"b1a2fea0e82d_54", .criminal, "构成犯罪的"⟩
theorem rule_b1a2fea0e82d_54 (x : Evidence) :
    review check_b1a2fea0e82d_54 x = .criminal ↔ supported check_b1a2fea0e82d_54 x :=
  supported_iff check_b1a2fea0e82d_54 x
example : tests check_b1a2fea0e82d_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3335d2aa1361_20 : Rule := ⟨"3335d2aa1361_20", .criminal, "构成犯罪的"⟩
theorem rule_3335d2aa1361_20 (x : Evidence) :
    review check_3335d2aa1361_20 x = .criminal ↔ supported check_3335d2aa1361_20 x :=
  supported_iff check_3335d2aa1361_20 x
example : tests check_3335d2aa1361_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1168d93fa383_39 : Rule := ⟨"1168d93fa383_39", .criminal, "构成犯罪的"⟩
theorem rule_1168d93fa383_39 (x : Evidence) :
    review check_1168d93fa383_39 x = .criminal ↔ supported check_1168d93fa383_39 x :=
  supported_iff check_1168d93fa383_39 x
example : tests check_1168d93fa383_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5945dc7423fb_53 : Rule := ⟨"5945dc7423fb_53", .criminal, "构成犯罪的"⟩
theorem rule_5945dc7423fb_53 (x : Evidence) :
    review check_5945dc7423fb_53 x = .criminal ↔ supported check_5945dc7423fb_53 x :=
  supported_iff check_5945dc7423fb_53 x
example : tests check_5945dc7423fb_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9f4e770646b_32 : Rule := ⟨"a9f4e770646b_32", .criminal, "构成犯罪的"⟩
theorem rule_a9f4e770646b_32 (x : Evidence) :
    review check_a9f4e770646b_32 x = .criminal ↔ supported check_a9f4e770646b_32 x :=
  supported_iff check_a9f4e770646b_32 x
example : tests check_a9f4e770646b_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9f4e770646b_35 : Rule := ⟨"a9f4e770646b_35", .criminal, "构成犯罪的"⟩
theorem rule_a9f4e770646b_35 (x : Evidence) :
    review check_a9f4e770646b_35 x = .criminal ↔ supported check_a9f4e770646b_35 x :=
  supported_iff check_a9f4e770646b_35 x
example : tests check_a9f4e770646b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3984df81cb9_75 : Rule := ⟨"e3984df81cb9_75", .criminal, "构成犯罪的"⟩
theorem rule_e3984df81cb9_75 (x : Evidence) :
    review check_e3984df81cb9_75 x = .criminal ↔ supported check_e3984df81cb9_75 x :=
  supported_iff check_e3984df81cb9_75 x
example : tests check_e3984df81cb9_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f951d25b636_40 : Rule := ⟨"2f951d25b636_40", .criminal, "构成犯罪的"⟩
theorem rule_2f951d25b636_40 (x : Evidence) :
    review check_2f951d25b636_40 x = .criminal ↔ supported check_2f951d25b636_40 x :=
  supported_iff check_2f951d25b636_40 x
example : tests check_2f951d25b636_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f951d25b636_52 : Rule := ⟨"2f951d25b636_52", .criminal, "构成犯罪的"⟩
theorem rule_2f951d25b636_52 (x : Evidence) :
    review check_2f951d25b636_52 x = .criminal ↔ supported check_2f951d25b636_52 x :=
  supported_iff check_2f951d25b636_52 x
example : tests check_2f951d25b636_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59b6e4cc1dc8_36 : Rule := ⟨"59b6e4cc1dc8_36", .criminal, "构成犯罪的"⟩
theorem rule_59b6e4cc1dc8_36 (x : Evidence) :
    review check_59b6e4cc1dc8_36 x = .criminal ↔ supported check_59b6e4cc1dc8_36 x :=
  supported_iff check_59b6e4cc1dc8_36 x
example : tests check_59b6e4cc1dc8_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a01d2347a516_51 : Rule := ⟨"a01d2347a516_51", .criminal, "构成犯罪的"⟩
theorem rule_a01d2347a516_51 (x : Evidence) :
    review check_a01d2347a516_51 x = .criminal ↔ supported check_a01d2347a516_51 x :=
  supported_iff check_a01d2347a516_51 x
example : tests check_a01d2347a516_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a01d2347a516_53 : Rule := ⟨"a01d2347a516_53", .criminal, "构成犯罪的"⟩
theorem rule_a01d2347a516_53 (x : Evidence) :
    review check_a01d2347a516_53 x = .criminal ↔ supported check_a01d2347a516_53 x :=
  supported_iff check_a01d2347a516_53 x
example : tests check_a01d2347a516_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ecb1b01eda90_33 : Rule := ⟨"ecb1b01eda90_33", .criminal, "构成犯罪的"⟩
theorem rule_ecb1b01eda90_33 (x : Evidence) :
    review check_ecb1b01eda90_33 x = .criminal ↔ supported check_ecb1b01eda90_33 x :=
  supported_iff check_ecb1b01eda90_33 x
example : tests check_ecb1b01eda90_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64835e543afa_39 : Rule := ⟨"64835e543afa_39", .criminal, "构成犯罪的"⟩
theorem rule_64835e543afa_39 (x : Evidence) :
    review check_64835e543afa_39 x = .criminal ↔ supported check_64835e543afa_39 x :=
  supported_iff check_64835e543afa_39 x
example : tests check_64835e543afa_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_64835e543afa_42 : Rule := ⟨"64835e543afa_42", .criminal, "构成犯罪的"⟩
theorem rule_64835e543afa_42 (x : Evidence) :
    review check_64835e543afa_42 x = .criminal ↔ supported check_64835e543afa_42 x :=
  supported_iff check_64835e543afa_42 x
example : tests check_64835e543afa_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第五十条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_34d0618c519f_50 : Rule := ⟨"34d0618c519f_50", .criminal, "构成犯罪的"⟩
theorem rule_34d0618c519f_50 (x : Evidence) :
    review check_34d0618c519f_50 x = .criminal ↔ supported check_34d0618c519f_50 x :=
  supported_iff check_34d0618c519f_50 x
example : tests check_34d0618c519f_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_faf73ea8e947_80 : Rule := ⟨"faf73ea8e947_80", .criminal, "构成犯罪的"⟩
theorem rule_faf73ea8e947_80 (x : Evidence) :
    review check_faf73ea8e947_80 x = .criminal ↔ supported check_faf73ea8e947_80 x :=
  supported_iff check_faf73ea8e947_80 x
example : tests check_faf73ea8e947_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_faf73ea8e947_81 : Rule := ⟨"faf73ea8e947_81", .criminal, "构成犯罪的"⟩
theorem rule_faf73ea8e947_81 (x : Evidence) :
    review check_faf73ea8e947_81 x = .criminal ↔ supported check_faf73ea8e947_81 x :=
  supported_iff check_faf73ea8e947_81 x
example : tests check_faf73ea8e947_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_791c271d9640_23 : Rule := ⟨"791c271d9640_23", .criminal, "构成犯罪的"⟩
theorem rule_791c271d9640_23 (x : Evidence) :
    review check_791c271d9640_23 x = .criminal ↔ supported check_791c271d9640_23 x :=
  supported_iff check_791c271d9640_23 x
example : tests check_791c271d9640_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_791c271d9640_24 : Rule := ⟨"791c271d9640_24", .criminal, "构成犯罪的"⟩
theorem rule_791c271d9640_24 (x : Evidence) :
    review check_791c271d9640_24 x = .criminal ↔ supported check_791c271d9640_24 x :=
  supported_iff check_791c271d9640_24 x
example : tests check_791c271d9640_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1565e1b7abde_60 : Rule := ⟨"1565e1b7abde_60", .criminal, "构成犯罪的"⟩
theorem rule_1565e1b7abde_60 (x : Evidence) :
    review check_1565e1b7abde_60 x = .criminal ↔ supported check_1565e1b7abde_60 x :=
  supported_iff check_1565e1b7abde_60 x
example : tests check_1565e1b7abde_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1565e1b7abde_61 : Rule := ⟨"1565e1b7abde_61", .criminal, "构成犯罪的"⟩
theorem rule_1565e1b7abde_61 (x : Evidence) :
    review check_1565e1b7abde_61 x = .criminal ↔ supported check_1565e1b7abde_61 x :=
  supported_iff check_1565e1b7abde_61 x
example : tests check_1565e1b7abde_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3f9cd133403_49 : Rule := ⟨"f3f9cd133403_49", .criminal, "构成犯罪的"⟩
theorem rule_f3f9cd133403_49 (x : Evidence) :
    review check_f3f9cd133403_49 x = .criminal ↔ supported check_f3f9cd133403_49 x :=
  supported_iff check_f3f9cd133403_49 x
example : tests check_f3f9cd133403_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_93b9635b56c0_29 : Rule := ⟨"93b9635b56c0_29", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_93b9635b56c0_29 (x : Evidence) :
    review check_93b9635b56c0_29 x = .follow ↔ supported check_93b9635b56c0_29 x :=
  supported_iff check_93b9635b56c0_29 x
example : tests check_93b9635b56c0_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93b9635b56c0_31 : Rule := ⟨"93b9635b56c0_31", .criminal, "构成犯罪的"⟩
theorem rule_93b9635b56c0_31 (x : Evidence) :
    review check_93b9635b56c0_31 x = .criminal ↔ supported check_93b9635b56c0_31 x :=
  supported_iff check_93b9635b56c0_31 x
example : tests check_93b9635b56c0_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d1b01266d62_39 : Rule := ⟨"8d1b01266d62_39", .criminal, "构成犯罪的"⟩
theorem rule_8d1b01266d62_39 (x : Evidence) :
    review check_8d1b01266d62_39 x = .criminal ↔ supported check_8d1b01266d62_39 x :=
  supported_iff check_8d1b01266d62_39 x
example : tests check_8d1b01266d62_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25aa9dd86caf_50 : Rule := ⟨"25aa9dd86caf_50", .criminal, "构成犯罪的"⟩
theorem rule_25aa9dd86caf_50 (x : Evidence) :
    review check_25aa9dd86caf_50 x = .criminal ↔ supported check_25aa9dd86caf_50 x :=
  supported_iff check_25aa9dd86caf_50 x
example : tests check_25aa9dd86caf_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25aa9dd86caf_59 : Rule := ⟨"25aa9dd86caf_59", .criminal, "构成犯罪的"⟩
theorem rule_25aa9dd86caf_59 (x : Evidence) :
    review check_25aa9dd86caf_59 x = .criminal ↔ supported check_25aa9dd86caf_59 x :=
  supported_iff check_25aa9dd86caf_59 x
example : tests check_25aa9dd86caf_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d30e0f7c973c_39 : Rule := ⟨"d30e0f7c973c_39", .criminal, "构成犯罪的"⟩
theorem rule_d30e0f7c973c_39 (x : Evidence) :
    review check_d30e0f7c973c_39 x = .criminal ↔ supported check_d30e0f7c973c_39 x :=
  supported_iff check_d30e0f7c973c_39 x
example : tests check_d30e0f7c973c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d30e0f7c973c_50 : Rule := ⟨"d30e0f7c973c_50", .criminal, "构成犯罪的"⟩
theorem rule_d30e0f7c973c_50 (x : Evidence) :
    review check_d30e0f7c973c_50 x = .criminal ↔ supported check_d30e0f7c973c_50 x :=
  supported_iff check_d30e0f7c973c_50 x
example : tests check_d30e0f7c973c_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39ebd596ca3b_49 : Rule := ⟨"39ebd596ca3b_49", .criminal, "构成犯罪的"⟩
theorem rule_39ebd596ca3b_49 (x : Evidence) :
    review check_39ebd596ca3b_49 x = .criminal ↔ supported check_39ebd596ca3b_49 x :=
  supported_iff check_39ebd596ca3b_49 x
example : tests check_39ebd596ca3b_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df29656f29ec_58 : Rule := ⟨"df29656f29ec_58", .criminal, "构成犯罪的"⟩
theorem rule_df29656f29ec_58 (x : Evidence) :
    review check_df29656f29ec_58 x = .criminal ↔ supported check_df29656f29ec_58 x :=
  supported_iff check_df29656f29ec_58 x
example : tests check_df29656f29ec_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
