import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6de1e1ec983d_67 : Rule := ⟨"6de1e1ec983d_67", .criminal, "构成犯罪的"⟩
theorem rule_6de1e1ec983d_67 (x : Evidence) :
    review check_6de1e1ec983d_67 x = .criminal ↔ supported check_6de1e1ec983d_67 x :=
  supported_iff check_6de1e1ec983d_67 x
example : tests check_6de1e1ec983d_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07d966e92372_33 : Rule := ⟨"07d966e92372_33", .criminal, "构成犯罪的"⟩
theorem rule_07d966e92372_33 (x : Evidence) :
    review check_07d966e92372_33 x = .criminal ↔ supported check_07d966e92372_33 x :=
  supported_iff check_07d966e92372_33 x
example : tests check_07d966e92372_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07d966e92372_34 : Rule := ⟨"07d966e92372_34", .criminal, "构成犯罪的"⟩
theorem rule_07d966e92372_34 (x : Evidence) :
    review check_07d966e92372_34 x = .criminal ↔ supported check_07d966e92372_34 x :=
  supported_iff check_07d966e92372_34 x
example : tests check_07d966e92372_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9996afb87eda_36 : Rule := ⟨"9996afb87eda_36", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_9996afb87eda_36 (x : Evidence) :
    review check_9996afb87eda_36 x = .follow ↔ supported check_9996afb87eda_36 x :=
  supported_iff check_9996afb87eda_36 x
example : tests check_9996afb87eda_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2e27e3878e01_31 : Rule := ⟨"2e27e3878e01_31", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2e27e3878e01_31 (x : Evidence) :
    review check_2e27e3878e01_31 x = .follow ↔ supported check_2e27e3878e01_31 x :=
  supported_iff check_2e27e3878e01_31 x
example : tests check_2e27e3878e01_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81acc089d611_49 : Rule := ⟨"81acc089d611_49", .criminal, "构成犯罪的"⟩
theorem rule_81acc089d611_49 (x : Evidence) :
    review check_81acc089d611_49 x = .criminal ↔ supported check_81acc089d611_49 x :=
  supported_iff check_81acc089d611_49 x
example : tests check_81acc089d611_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8ec04bb8721f_46 : Rule := ⟨"8ec04bb8721f_46", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8ec04bb8721f_46 (x : Evidence) :
    review check_8ec04bb8721f_46 x = .follow ↔ supported check_8ec04bb8721f_46 x :=
  supported_iff check_8ec04bb8721f_46 x
example : tests check_8ec04bb8721f_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6481f2fc140_65 : Rule := ⟨"a6481f2fc140_65", .criminal, "构成犯罪的"⟩
theorem rule_a6481f2fc140_65 (x : Evidence) :
    review check_a6481f2fc140_65 x = .criminal ↔ supported check_a6481f2fc140_65 x :=
  supported_iff check_a6481f2fc140_65 x
example : tests check_a6481f2fc140_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c4abc0ad9c84_40 : Rule := ⟨"c4abc0ad9c84_40", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_c4abc0ad9c84_40 (x : Evidence) :
    review check_c4abc0ad9c84_40 x = .follow ↔ supported check_c4abc0ad9c84_40 x :=
  supported_iff check_c4abc0ad9c84_40 x
example : tests check_c4abc0ad9c84_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c5e40ec8ca9_54 : Rule := ⟨"1c5e40ec8ca9_54", .criminal, "构成犯罪的"⟩
theorem rule_1c5e40ec8ca9_54 (x : Evidence) :
    review check_1c5e40ec8ca9_54 x = .criminal ↔ supported check_1c5e40ec8ca9_54 x :=
  supported_iff check_1c5e40ec8ca9_54 x
example : tests check_1c5e40ec8ca9_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c5e40ec8ca9_55 : Rule := ⟨"1c5e40ec8ca9_55", .criminal, "构成犯罪的"⟩
theorem rule_1c5e40ec8ca9_55 (x : Evidence) :
    review check_1c5e40ec8ca9_55 x = .criminal ↔ supported check_1c5e40ec8ca9_55 x :=
  supported_iff check_1c5e40ec8ca9_55 x
example : tests check_1c5e40ec8ca9_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c565314c7ae0_61 : Rule := ⟨"c565314c7ae0_61", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c565314c7ae0_61 (x : Evidence) :
    review check_c565314c7ae0_61 x = .follow ↔ supported check_c565314c7ae0_61 x :=
  supported_iff check_c565314c7ae0_61 x
example : tests check_c565314c7ae0_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72b689561d53_72 : Rule := ⟨"72b689561d53_72", .criminal, "构成犯罪的"⟩
theorem rule_72b689561d53_72 (x : Evidence) :
    review check_72b689561d53_72 x = .criminal ↔ supported check_72b689561d53_72 x :=
  supported_iff check_72b689561d53_72 x
example : tests check_72b689561d53_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十九条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e48b5233847f_49 : Rule := ⟨"e48b5233847f_49", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e48b5233847f_49 (x : Evidence) :
    review check_e48b5233847f_49 x = .follow ↔ supported check_e48b5233847f_49 x :=
  supported_iff check_e48b5233847f_49 x
example : tests check_e48b5233847f_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e236ca883642_52 : Rule := ⟨"e236ca883642_52", .criminal, "构成犯罪的"⟩
theorem rule_e236ca883642_52 (x : Evidence) :
    review check_e236ca883642_52 x = .criminal ↔ supported check_e236ca883642_52 x :=
  supported_iff check_e236ca883642_52 x
example : tests check_e236ca883642_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第四十九条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2a384ddce6c1_49 : Rule := ⟨"2a384ddce6c1_49", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2a384ddce6c1_49 (x : Evidence) :
    review check_2a384ddce6c1_49 x = .follow ↔ supported check_2a384ddce6c1_49 x :=
  supported_iff check_2a384ddce6c1_49 x
example : tests check_2a384ddce6c1_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa2f8c3a4e9c_38 : Rule := ⟨"aa2f8c3a4e9c_38", .criminal, "构成犯罪的"⟩
theorem rule_aa2f8c3a4e9c_38 (x : Evidence) :
    review check_aa2f8c3a4e9c_38 x = .criminal ↔ supported check_aa2f8c3a4e9c_38 x :=
  supported_iff check_aa2f8c3a4e9c_38 x
example : tests check_aa2f8c3a4e9c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第四十六条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_ff32757226c4_46 : Rule := ⟨"ff32757226c4_46", .administrative, "违反本办法规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_ff32757226c4_46 (x : Evidence) :
    review check_ff32757226c4_46 x = .follow ↔ supported check_ff32757226c4_46 x :=
  supported_iff check_ff32757226c4_46 x
example : tests check_ff32757226c4_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2d48b415f45_31 : Rule := ⟨"e2d48b415f45_31", .criminal, "构成犯罪的"⟩
theorem rule_e2d48b415f45_31 (x : Evidence) :
    review check_e2d48b415f45_31 x = .criminal ↔ supported check_e2d48b415f45_31 x :=
  supported_iff check_e2d48b415f45_31 x
example : tests check_e2d48b415f45_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2d48b415f45_32 : Rule := ⟨"e2d48b415f45_32", .criminal, "构成犯罪的"⟩
theorem rule_e2d48b415f45_32 (x : Evidence) :
    review check_e2d48b415f45_32 x = .criminal ↔ supported check_e2d48b415f45_32 x :=
  supported_iff check_e2d48b415f45_32 x
example : tests check_e2d48b415f45_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2d48b415f45_33 : Rule := ⟨"e2d48b415f45_33", .criminal, "构成犯罪的"⟩
theorem rule_e2d48b415f45_33 (x : Evidence) :
    review check_e2d48b415f45_33 x = .criminal ↔ supported check_e2d48b415f45_33 x :=
  supported_iff check_e2d48b415f45_33 x
example : tests check_e2d48b415f45_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十七条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_54079843570b_57 : Rule := ⟨"54079843570b_57", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_54079843570b_57 (x : Evidence) :
    review check_54079843570b_57 x = .follow ↔ supported check_54079843570b_57 x :=
  supported_iff check_54079843570b_57 x
example : tests check_54079843570b_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d526e8aaf9ea_25 : Rule := ⟨"d526e8aaf9ea_25", .criminal, "构成犯罪的"⟩
theorem rule_d526e8aaf9ea_25 (x : Evidence) :
    review check_d526e8aaf9ea_25 x = .criminal ↔ supported check_d526e8aaf9ea_25 x :=
  supported_iff check_d526e8aaf9ea_25 x
example : tests check_d526e8aaf9ea_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d526e8aaf9ea_27 : Rule := ⟨"d526e8aaf9ea_27", .criminal, "构成犯罪的"⟩
theorem rule_d526e8aaf9ea_27 (x : Evidence) :
    review check_d526e8aaf9ea_27 x = .criminal ↔ supported check_d526e8aaf9ea_27 x :=
  supported_iff check_d526e8aaf9ea_27 x
example : tests check_d526e8aaf9ea_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d526e8aaf9ea_28 : Rule := ⟨"d526e8aaf9ea_28", .criminal, "构成犯罪的"⟩
theorem rule_d526e8aaf9ea_28 (x : Evidence) :
    review check_d526e8aaf9ea_28 x = .criminal ↔ supported check_d526e8aaf9ea_28 x :=
  supported_iff check_d526e8aaf9ea_28 x
example : tests check_d526e8aaf9ea_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d22e6f31869_47 : Rule := ⟨"8d22e6f31869_47", .criminal, "构成犯罪的"⟩
theorem rule_8d22e6f31869_47 (x : Evidence) :
    review check_8d22e6f31869_47 x = .criminal ↔ supported check_8d22e6f31869_47 x :=
  supported_iff check_8d22e6f31869_47 x
example : tests check_8d22e6f31869_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d22e6f31869_54 : Rule := ⟨"8d22e6f31869_54", .criminal, "构成犯罪的"⟩
theorem rule_8d22e6f31869_54 (x : Evidence) :
    review check_8d22e6f31869_54 x = .criminal ↔ supported check_8d22e6f31869_54 x :=
  supported_iff check_8d22e6f31869_54 x
example : tests check_8d22e6f31869_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ccf0a55f88fc_33 : Rule := ⟨"ccf0a55f88fc_33", .criminal, "构成犯罪的"⟩
theorem rule_ccf0a55f88fc_33 (x : Evidence) :
    review check_ccf0a55f88fc_33 x = .criminal ↔ supported check_ccf0a55f88fc_33 x :=
  supported_iff check_ccf0a55f88fc_33 x
example : tests check_ccf0a55f88fc_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第七十五条（节选）　违反本办法规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c8a4fd7ea7a5_75 : Rule := ⟨"c8a4fd7ea7a5_75", .regulations, "违反本办法规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c8a4fd7ea7a5_75 (x : Evidence) :
    review check_c8a4fd7ea7a5_75 x = .follow ↔ supported check_c8a4fd7ea7a5_75 x :=
  supported_iff check_c8a4fd7ea7a5_75 x
example : tests check_c8a4fd7ea7a5_75 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ded72bf6e466_47 : Rule := ⟨"ded72bf6e466_47", .criminal, "构成犯罪的"⟩
theorem rule_ded72bf6e466_47 (x : Evidence) :
    review check_ded72bf6e466_47 x = .criminal ↔ supported check_ded72bf6e466_47 x :=
  supported_iff check_ded72bf6e466_47 x
example : tests check_ded72bf6e466_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十九条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b7d1c1323c52_39 : Rule := ⟨"b7d1c1323c52_39", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b7d1c1323c52_39 (x : Evidence) :
    review check_b7d1c1323c52_39 x = .follow ↔ supported check_b7d1c1323c52_39 x :=
  supported_iff check_b7d1c1323c52_39 x
example : tests check_b7d1c1323c52_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80f33d97f99c_75 : Rule := ⟨"80f33d97f99c_75", .criminal, "构成犯罪的"⟩
theorem rule_80f33d97f99c_75 (x : Evidence) :
    review check_80f33d97f99c_75 x = .criminal ↔ supported check_80f33d97f99c_75 x :=
  supported_iff check_80f33d97f99c_75 x
example : tests check_80f33d97f99c_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_06ac4c5cfcec_41 : Rule := ⟨"06ac4c5cfcec_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_06ac4c5cfcec_41 (x : Evidence) :
    review check_06ac4c5cfcec_41 x = .follow ↔ supported check_06ac4c5cfcec_41 x :=
  supported_iff check_06ac4c5cfcec_41 x
example : tests check_06ac4c5cfcec_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06ac4c5cfcec_48 : Rule := ⟨"06ac4c5cfcec_48", .criminal, "构成犯罪的"⟩
theorem rule_06ac4c5cfcec_48 (x : Evidence) :
    review check_06ac4c5cfcec_48 x = .criminal ↔ supported check_06ac4c5cfcec_48 x :=
  supported_iff check_06ac4c5cfcec_48 x
example : tests check_06ac4c5cfcec_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0fc350cb0dbe_56 : Rule := ⟨"0fc350cb0dbe_56", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_0fc350cb0dbe_56 (x : Evidence) :
    review check_0fc350cb0dbe_56 x = .follow ↔ supported check_0fc350cb0dbe_56 x :=
  supported_iff check_0fc350cb0dbe_56 x
example : tests check_0fc350cb0dbe_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4981980315b6_35 : Rule := ⟨"4981980315b6_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4981980315b6_35 (x : Evidence) :
    review check_4981980315b6_35 x = .follow ↔ supported check_4981980315b6_35 x :=
  supported_iff check_4981980315b6_35 x
example : tests check_4981980315b6_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23ef6a56e9fa_32 : Rule := ⟨"23ef6a56e9fa_32", .criminal, "构成犯罪的"⟩
theorem rule_23ef6a56e9fa_32 (x : Evidence) :
    review check_23ef6a56e9fa_32 x = .criminal ↔ supported check_23ef6a56e9fa_32 x :=
  supported_iff check_23ef6a56e9fa_32 x
example : tests check_23ef6a56e9fa_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_51bd77633b37_55 : Rule := ⟨"51bd77633b37_55", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_51bd77633b37_55 (x : Evidence) :
    review check_51bd77633b37_55 x = .follow ↔ supported check_51bd77633b37_55 x :=
  supported_iff check_51bd77633b37_55 x
example : tests check_51bd77633b37_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bb85db506d1_56 : Rule := ⟨"0bb85db506d1_56", .criminal, "构成犯罪的"⟩
theorem rule_0bb85db506d1_56 (x : Evidence) :
    review check_0bb85db506d1_56 x = .criminal ↔ supported check_0bb85db506d1_56 x :=
  supported_iff check_0bb85db506d1_56 x
example : tests check_0bb85db506d1_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bb85db506d1_57 : Rule := ⟨"0bb85db506d1_57", .criminal, "构成犯罪的"⟩
theorem rule_0bb85db506d1_57 (x : Evidence) :
    review check_0bb85db506d1_57 x = .criminal ↔ supported check_0bb85db506d1_57 x :=
  supported_iff check_0bb85db506d1_57 x
example : tests check_0bb85db506d1_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第五十八条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0bb85db506d1_58 : Rule := ⟨"0bb85db506d1_58", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_0bb85db506d1_58 (x : Evidence) :
    review check_0bb85db506d1_58 x = .follow ↔ supported check_0bb85db506d1_58 x :=
  supported_iff check_0bb85db506d1_58 x
example : tests check_0bb85db506d1_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第四十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_86caae73d734_40 : Rule := ⟨"86caae73d734_40", .judicial, "构成犯罪的"⟩
theorem rule_86caae73d734_40 (x : Evidence) :
    review check_86caae73d734_40 x = .judicial ↔ supported check_86caae73d734_40 x :=
  supported_iff check_86caae73d734_40 x
example : tests check_86caae73d734_40 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第四十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_86caae73d734_41 : Rule := ⟨"86caae73d734_41", .judicial, "构成犯罪的"⟩
theorem rule_86caae73d734_41 (x : Evidence) :
    review check_86caae73d734_41 x = .judicial ↔ supported check_86caae73d734_41 x :=
  supported_iff check_86caae73d734_41 x
example : tests check_86caae73d734_41 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第四十九条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94a51d5fa0e1_49 : Rule := ⟨"94a51d5fa0e1_49", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_94a51d5fa0e1_49 (x : Evidence) :
    review check_94a51d5fa0e1_49 x = .criminal ↔ supported check_94a51d5fa0e1_49 x :=
  supported_iff check_94a51d5fa0e1_49 x
example : tests check_94a51d5fa0e1_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f40b13485c62_34 : Rule := ⟨"f40b13485c62_34", .criminal, "构成犯罪的"⟩
theorem rule_f40b13485c62_34 (x : Evidence) :
    review check_f40b13485c62_34 x = .criminal ↔ supported check_f40b13485c62_34 x :=
  supported_iff check_f40b13485c62_34 x
example : tests check_f40b13485c62_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f40b13485c62_35 : Rule := ⟨"f40b13485c62_35", .criminal, "构成犯罪的"⟩
theorem rule_f40b13485c62_35 (x : Evidence) :
    review check_f40b13485c62_35 x = .criminal ↔ supported check_f40b13485c62_35 x :=
  supported_iff check_f40b13485c62_35 x
example : tests check_f40b13485c62_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f40b13485c62_36 : Rule := ⟨"f40b13485c62_36", .criminal, "构成犯罪的"⟩
theorem rule_f40b13485c62_36 (x : Evidence) :
    review check_f40b13485c62_36 x = .criminal ↔ supported check_f40b13485c62_36 x :=
  supported_iff check_f40b13485c62_36 x
example : tests check_f40b13485c62_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a62c00e7ea04_67 : Rule := ⟨"a62c00e7ea04_67", .criminal, "构成犯罪的"⟩
theorem rule_a62c00e7ea04_67 (x : Evidence) :
    review check_a62c00e7ea04_67 x = .criminal ↔ supported check_a62c00e7ea04_67 x :=
  supported_iff check_a62c00e7ea04_67 x
example : tests check_a62c00e7ea04_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a62c00e7ea04_68 : Rule := ⟨"a62c00e7ea04_68", .criminal, "构成犯罪的"⟩
theorem rule_a62c00e7ea04_68 (x : Evidence) :
    review check_a62c00e7ea04_68 x = .criminal ↔ supported check_a62c00e7ea04_68 x :=
  supported_iff check_a62c00e7ea04_68 x
example : tests check_a62c00e7ea04_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a62c00e7ea04_69 : Rule := ⟨"a62c00e7ea04_69", .criminal, "构成犯罪的"⟩
theorem rule_a62c00e7ea04_69 (x : Evidence) :
    review check_a62c00e7ea04_69 x = .criminal ↔ supported check_a62c00e7ea04_69 x :=
  supported_iff check_a62c00e7ea04_69 x
example : tests check_a62c00e7ea04_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7f4c34d8333_33 : Rule := ⟨"d7f4c34d8333_33", .criminal, "构成犯罪的"⟩
theorem rule_d7f4c34d8333_33 (x : Evidence) :
    review check_d7f4c34d8333_33 x = .criminal ↔ supported check_d7f4c34d8333_33 x :=
  supported_iff check_d7f4c34d8333_33 x
example : tests check_d7f4c34d8333_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f134837770a5_30 : Rule := ⟨"f134837770a5_30", .criminal, "构成犯罪的"⟩
theorem rule_f134837770a5_30 (x : Evidence) :
    review check_f134837770a5_30 x = .criminal ↔ supported check_f134837770a5_30 x :=
  supported_iff check_f134837770a5_30 x
example : tests check_f134837770a5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第六十九条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_94352a7cabee_69 : Rule := ⟨"94352a7cabee_69", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_94352a7cabee_69 (x : Evidence) :
    review check_94352a7cabee_69 x = .judicial ↔ supported check_94352a7cabee_69 x :=
  supported_iff check_94352a7cabee_69 x
example : tests check_94352a7cabee_69 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_573444d651a1_40 : Rule := ⟨"573444d651a1_40", .criminal, "构成犯罪的"⟩
theorem rule_573444d651a1_40 (x : Evidence) :
    review check_573444d651a1_40 x = .criminal ↔ supported check_573444d651a1_40 x :=
  supported_iff check_573444d651a1_40 x
example : tests check_573444d651a1_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bcd8c72adc58_52 : Rule := ⟨"bcd8c72adc58_52", .criminal, "构成犯罪的"⟩
theorem rule_bcd8c72adc58_52 (x : Evidence) :
    review check_bcd8c72adc58_52 x = .criminal ↔ supported check_bcd8c72adc58_52 x :=
  supported_iff check_bcd8c72adc58_52 x
example : tests check_bcd8c72adc58_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d6e4d08b4c84_11 : Rule := ⟨"d6e4d08b4c84_11", .regulations, "法律、法规另有规定的"⟩
theorem rule_d6e4d08b4c84_11 (x : Evidence) :
    review check_d6e4d08b4c84_11 x = .follow ↔ supported check_d6e4d08b4c84_11 x :=
  supported_iff check_d6e4d08b4c84_11 x
example : tests check_d6e4d08b4c84_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d6e4d08b4c84_48 : Rule := ⟨"d6e4d08b4c84_48", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d6e4d08b4c84_48 (x : Evidence) :
    review check_d6e4d08b4c84_48 x = .follow ↔ supported check_d6e4d08b4c84_48 x :=
  supported_iff check_d6e4d08b4c84_48 x
example : tests check_d6e4d08b4c84_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6c815ebee569_37 : Rule := ⟨"6c815ebee569_37", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6c815ebee569_37 (x : Evidence) :
    review check_6c815ebee569_37 x = .follow ↔ supported check_6c815ebee569_37 x :=
  supported_iff check_6c815ebee569_37 x
example : tests check_6c815ebee569_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第九十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd73cbb174f5_92 : Rule := ⟨"cd73cbb174f5_92", .criminal, "构成犯罪的"⟩
theorem rule_cd73cbb174f5_92 (x : Evidence) :
    review check_cd73cbb174f5_92 x = .criminal ↔ supported check_cd73cbb174f5_92 x :=
  supported_iff check_cd73cbb174f5_92 x
example : tests check_cd73cbb174f5_92 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_67c3ed3cee5e_28 : Rule := ⟨"67c3ed3cee5e_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_67c3ed3cee5e_28 (x : Evidence) :
    review check_67c3ed3cee5e_28 x = .follow ↔ supported check_67c3ed3cee5e_28 x :=
  supported_iff check_67c3ed3cee5e_28 x
example : tests check_67c3ed3cee5e_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fff913ea8e78_48 : Rule := ⟨"fff913ea8e78_48", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fff913ea8e78_48 (x : Evidence) :
    review check_fff913ea8e78_48 x = .follow ↔ supported check_fff913ea8e78_48 x :=
  supported_iff check_fff913ea8e78_48 x
example : tests check_fff913ea8e78_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
