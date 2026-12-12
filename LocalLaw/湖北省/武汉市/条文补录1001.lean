import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e181b4e11718_43 : Rule := ⟨"e181b4e11718_43", .criminal, "构成犯罪的"⟩
theorem rule_e181b4e11718_43 (x : Evidence) :
    review check_e181b4e11718_43 x = .criminal ↔ supported check_e181b4e11718_43 x :=
  supported_iff check_e181b4e11718_43 x
example : tests check_e181b4e11718_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e181b4e11718_48 : Rule := ⟨"e181b4e11718_48", .criminal, "构成犯罪的"⟩
theorem rule_e181b4e11718_48 (x : Evidence) :
    review check_e181b4e11718_48 x = .criminal ↔ supported check_e181b4e11718_48 x :=
  supported_iff check_e181b4e11718_48 x
example : tests check_e181b4e11718_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdfd0380d46d_25 : Rule := ⟨"fdfd0380d46d_25", .criminal, "构成犯罪的"⟩
theorem rule_fdfd0380d46d_25 (x : Evidence) :
    review check_fdfd0380d46d_25 x = .criminal ↔ supported check_fdfd0380d46d_25 x :=
  supported_iff check_fdfd0380d46d_25 x
example : tests check_fdfd0380d46d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdfd0380d46d_26 : Rule := ⟨"fdfd0380d46d_26", .criminal, "构成犯罪的"⟩
theorem rule_fdfd0380d46d_26 (x : Evidence) :
    review check_fdfd0380d46d_26 x = .criminal ↔ supported check_fdfd0380d46d_26 x :=
  supported_iff check_fdfd0380d46d_26 x
example : tests check_fdfd0380d46d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7833e3d77cd0_47 : Rule := ⟨"7833e3d77cd0_47", .criminal, "构成犯罪的"⟩
theorem rule_7833e3d77cd0_47 (x : Evidence) :
    review check_7833e3d77cd0_47 x = .criminal ↔ supported check_7833e3d77cd0_47 x :=
  supported_iff check_7833e3d77cd0_47 x
example : tests check_7833e3d77cd0_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7833e3d77cd0_49 : Rule := ⟨"7833e3d77cd0_49", .criminal, "构成犯罪的"⟩
theorem rule_7833e3d77cd0_49 (x : Evidence) :
    review check_7833e3d77cd0_49 x = .criminal ↔ supported check_7833e3d77cd0_49 x :=
  supported_iff check_7833e3d77cd0_49 x
example : tests check_7833e3d77cd0_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_48547aa4c076_36 : Rule := ⟨"48547aa4c076_36", .judicial, "构成犯罪的"⟩
theorem rule_48547aa4c076_36 (x : Evidence) :
    review check_48547aa4c076_36 x = .judicial ↔ supported check_48547aa4c076_36 x :=
  supported_iff check_48547aa4c076_36 x
example : tests check_48547aa4c076_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_48547aa4c076_37 : Rule := ⟨"48547aa4c076_37", .judicial, "构成犯罪的"⟩
theorem rule_48547aa4c076_37 (x : Evidence) :
    review check_48547aa4c076_37 x = .judicial ↔ supported check_48547aa4c076_37 x :=
  supported_iff check_48547aa4c076_37 x
example : tests check_48547aa4c076_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d3113ccfabc_55 : Rule := ⟨"6d3113ccfabc_55", .criminal, "构成犯罪的"⟩
theorem rule_6d3113ccfabc_55 (x : Evidence) :
    review check_6d3113ccfabc_55 x = .criminal ↔ supported check_6d3113ccfabc_55 x :=
  supported_iff check_6d3113ccfabc_55 x
example : tests check_6d3113ccfabc_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3fad2fc045b_26 : Rule := ⟨"c3fad2fc045b_26", .criminal, "构成犯罪的"⟩
theorem rule_c3fad2fc045b_26 (x : Evidence) :
    review check_c3fad2fc045b_26 x = .criminal ↔ supported check_c3fad2fc045b_26 x :=
  supported_iff check_c3fad2fc045b_26 x
example : tests check_c3fad2fc045b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_bb68b8c52b37_33 : Rule := ⟨"bb68b8c52b37_33", .criminal, "构成犯罪的"⟩
theorem rule_bb68b8c52b37_33 (x : Evidence) :
    review check_bb68b8c52b37_33 x = .criminal ↔ supported check_bb68b8c52b37_33 x :=
  supported_iff check_bb68b8c52b37_33 x
example : tests check_bb68b8c52b37_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文节选
第十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b4bce7cf6378_18 : Rule := ⟨"b4bce7cf6378_18", .judicial, "构成犯罪的"⟩
theorem rule_b4bce7cf6378_18 (x : Evidence) :
    review check_b4bce7cf6378_18 x = .judicial ↔ supported check_b4bce7cf6378_18 x :=
  supported_iff check_b4bce7cf6378_18 x
example : tests check_b4bce7cf6378_18 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文节选
第十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_b4bce7cf6378_19 : Rule := ⟨"b4bce7cf6378_19", .judicial, "构成犯罪的"⟩
theorem rule_b4bce7cf6378_19 (x : Evidence) :
    review check_b4bce7cf6378_19 x = .judicial ↔ supported check_b4bce7cf6378_19 x :=
  supported_iff check_b4bce7cf6378_19 x
example : tests check_b4bce7cf6378_19 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4bce7cf6378_21 : Rule := ⟨"b4bce7cf6378_21", .criminal, "构成犯罪的"⟩
theorem rule_b4bce7cf6378_21 (x : Evidence) :
    review check_b4bce7cf6378_21 x = .criminal ↔ supported check_b4bce7cf6378_21 x :=
  supported_iff check_b4bce7cf6378_21 x
example : tests check_b4bce7cf6378_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44df46b30abd_78 : Rule := ⟨"44df46b30abd_78", .criminal, "构成犯罪的"⟩
theorem rule_44df46b30abd_78 (x : Evidence) :
    review check_44df46b30abd_78 x = .criminal ↔ supported check_44df46b30abd_78 x :=
  supported_iff check_44df46b30abd_78 x
example : tests check_44df46b30abd_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44df46b30abd_79 : Rule := ⟨"44df46b30abd_79", .criminal, "构成犯罪的"⟩
theorem rule_44df46b30abd_79 (x : Evidence) :
    review check_44df46b30abd_79 x = .criminal ↔ supported check_44df46b30abd_79 x :=
  supported_iff check_44df46b30abd_79 x
example : tests check_44df46b30abd_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_365204189779_29 : Rule := ⟨"365204189779_29", .criminal, "构成犯罪的"⟩
theorem rule_365204189779_29 (x : Evidence) :
    review check_365204189779_29 x = .criminal ↔ supported check_365204189779_29 x :=
  supported_iff check_365204189779_29 x
example : tests check_365204189779_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_365204189779_30 : Rule := ⟨"365204189779_30", .criminal, "构成犯罪的"⟩
theorem rule_365204189779_30 (x : Evidence) :
    review check_365204189779_30 x = .criminal ↔ supported check_365204189779_30 x :=
  supported_iff check_365204189779_30 x
example : tests check_365204189779_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8199ea501d2_55 : Rule := ⟨"a8199ea501d2_55", .criminal, "构成犯罪的"⟩
theorem rule_a8199ea501d2_55 (x : Evidence) :
    review check_a8199ea501d2_55 x = .criminal ↔ supported check_a8199ea501d2_55 x :=
  supported_iff check_a8199ea501d2_55 x
example : tests check_a8199ea501d2_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c600f3dcce7b_26 : Rule := ⟨"c600f3dcce7b_26", .criminal, "构成犯罪的"⟩
theorem rule_c600f3dcce7b_26 (x : Evidence) :
    review check_c600f3dcce7b_26 x = .criminal ↔ supported check_c600f3dcce7b_26 x :=
  supported_iff check_c600f3dcce7b_26 x
example : tests check_c600f3dcce7b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c600f3dcce7b_27 : Rule := ⟨"c600f3dcce7b_27", .criminal, "构成犯罪的"⟩
theorem rule_c600f3dcce7b_27 (x : Evidence) :
    review check_c600f3dcce7b_27 x = .criminal ↔ supported check_c600f3dcce7b_27 x :=
  supported_iff check_c600f3dcce7b_27 x
example : tests check_c600f3dcce7b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1a445aef35f_51 : Rule := ⟨"e1a445aef35f_51", .criminal, "构成犯罪的"⟩
theorem rule_e1a445aef35f_51 (x : Evidence) :
    review check_e1a445aef35f_51 x = .criminal ↔ supported check_e1a445aef35f_51 x :=
  supported_iff check_e1a445aef35f_51 x
example : tests check_e1a445aef35f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1a445aef35f_52 : Rule := ⟨"e1a445aef35f_52", .criminal, "构成犯罪的"⟩
theorem rule_e1a445aef35f_52 (x : Evidence) :
    review check_e1a445aef35f_52 x = .criminal ↔ supported check_e1a445aef35f_52 x :=
  supported_iff check_e1a445aef35f_52 x
example : tests check_e1a445aef35f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_052e8e0f0cf3_66 : Rule := ⟨"052e8e0f0cf3_66", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_052e8e0f0cf3_66 (x : Evidence) :
    review check_052e8e0f0cf3_66 x = .follow ↔ supported check_052e8e0f0cf3_66 x :=
  supported_iff check_052e8e0f0cf3_66 x
example : tests check_052e8e0f0cf3_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2312fd1bb6b7_42 : Rule := ⟨"2312fd1bb6b7_42", .criminal, "构成犯罪的"⟩
theorem rule_2312fd1bb6b7_42 (x : Evidence) :
    review check_2312fd1bb6b7_42 x = .criminal ↔ supported check_2312fd1bb6b7_42 x :=
  supported_iff check_2312fd1bb6b7_42 x
example : tests check_2312fd1bb6b7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88e8154fb0b1_54 : Rule := ⟨"88e8154fb0b1_54", .criminal, "构成犯罪的"⟩
theorem rule_88e8154fb0b1_54 (x : Evidence) :
    review check_88e8154fb0b1_54 x = .criminal ↔ supported check_88e8154fb0b1_54 x :=
  supported_iff check_88e8154fb0b1_54 x
example : tests check_88e8154fb0b1_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三十二条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3bfa5491c2b0_32 : Rule := ⟨"3bfa5491c2b0_32", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_3bfa5491c2b0_32 (x : Evidence) :
    review check_3bfa5491c2b0_32 x = .follow ↔ supported check_3bfa5491c2b0_32 x :=
  supported_iff check_3bfa5491c2b0_32 x
example : tests check_3bfa5491c2b0_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_3bfa5491c2b0_37 : Rule := ⟨"3bfa5491c2b0_37", .criminal, "构成犯罪的"⟩
theorem rule_3bfa5491c2b0_37 (x : Evidence) :
    review check_3bfa5491c2b0_37 x = .criminal ↔ supported check_3bfa5491c2b0_37 x :=
  supported_iff check_3bfa5491c2b0_37 x
example : tests check_3bfa5491c2b0_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三十八条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_3bfa5491c2b0_38 : Rule := ⟨"3bfa5491c2b0_38", .criminal, "构成犯罪的"⟩
theorem rule_3bfa5491c2b0_38 (x : Evidence) :
    review check_3bfa5491c2b0_38 x = .criminal ↔ supported check_3bfa5491c2b0_38 x :=
  supported_iff check_3bfa5491c2b0_38 x
example : tests check_3bfa5491c2b0_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6282b8a740fe_35 : Rule := ⟨"6282b8a740fe_35", .criminal, "构成犯罪的"⟩
theorem rule_6282b8a740fe_35 (x : Evidence) :
    review check_6282b8a740fe_35 x = .criminal ↔ supported check_6282b8a740fe_35 x :=
  supported_iff check_6282b8a740fe_35 x
example : tests check_6282b8a740fe_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d0221cc7fc0_45 : Rule := ⟨"2d0221cc7fc0_45", .criminal, "构成犯罪的"⟩
theorem rule_2d0221cc7fc0_45 (x : Evidence) :
    review check_2d0221cc7fc0_45 x = .criminal ↔ supported check_2d0221cc7fc0_45 x :=
  supported_iff check_2d0221cc7fc0_45 x
example : tests check_2d0221cc7fc0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d0221cc7fc0_46 : Rule := ⟨"2d0221cc7fc0_46", .criminal, "构成犯罪的"⟩
theorem rule_2d0221cc7fc0_46 (x : Evidence) :
    review check_2d0221cc7fc0_46 x = .criminal ↔ supported check_2d0221cc7fc0_46 x :=
  supported_iff check_2d0221cc7fc0_46 x
example : tests check_2d0221cc7fc0_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95f689ff31a6_38 : Rule := ⟨"95f689ff31a6_38", .criminal, "构成犯罪的"⟩
theorem rule_95f689ff31a6_38 (x : Evidence) :
    review check_95f689ff31a6_38 x = .criminal ↔ supported check_95f689ff31a6_38 x :=
  supported_iff check_95f689ff31a6_38 x
example : tests check_95f689ff31a6_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95f689ff31a6_39 : Rule := ⟨"95f689ff31a6_39", .criminal, "构成犯罪的"⟩
theorem rule_95f689ff31a6_39 (x : Evidence) :
    review check_95f689ff31a6_39 x = .criminal ↔ supported check_95f689ff31a6_39 x :=
  supported_iff check_95f689ff31a6_39 x
example : tests check_95f689ff31a6_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c73a0e131120_27 : Rule := ⟨"c73a0e131120_27", .criminal, "构成犯罪的"⟩
theorem rule_c73a0e131120_27 (x : Evidence) :
    review check_c73a0e131120_27 x = .criminal ↔ supported check_c73a0e131120_27 x :=
  supported_iff check_c73a0e131120_27 x
example : tests check_c73a0e131120_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0d85bf6baa2_76 : Rule := ⟨"d0d85bf6baa2_76", .criminal, "构成犯罪的"⟩
theorem rule_d0d85bf6baa2_76 (x : Evidence) :
    review check_d0d85bf6baa2_76 x = .criminal ↔ supported check_d0d85bf6baa2_76 x :=
  supported_iff check_d0d85bf6baa2_76 x
example : tests check_d0d85bf6baa2_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定；
法律法规转致
-/
def check_4def67cc9945_48 : Rule := ⟨"4def67cc9945_48", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_4def67cc9945_48 (x : Evidence) :
    review check_4def67cc9945_48 x = .follow ↔ supported check_4def67cc9945_48 x :=
  supported_iff check_4def67cc9945_48 x
example : tests check_4def67cc9945_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_99f506cd5744_33 : Rule := ⟨"99f506cd5744_33", .judicial, "构成犯罪的"⟩
theorem rule_99f506cd5744_33 (x : Evidence) :
    review check_99f506cd5744_33 x = .judicial ↔ supported check_99f506cd5744_33 x :=
  supported_iff check_99f506cd5744_33 x
example : tests check_99f506cd5744_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ac0f760eb03_52 : Rule := ⟨"9ac0f760eb03_52", .criminal, "构成犯罪的"⟩
theorem rule_9ac0f760eb03_52 (x : Evidence) :
    review check_9ac0f760eb03_52 x = .criminal ↔ supported check_9ac0f760eb03_52 x :=
  supported_iff check_9ac0f760eb03_52 x
example : tests check_9ac0f760eb03_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adeab8e113c9_50 : Rule := ⟨"adeab8e113c9_50", .criminal, "构成犯罪的"⟩
theorem rule_adeab8e113c9_50 (x : Evidence) :
    review check_adeab8e113c9_50 x = .criminal ↔ supported check_adeab8e113c9_50 x :=
  supported_iff check_adeab8e113c9_50 x
example : tests check_adeab8e113c9_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_72b048b017f6_37 : Rule := ⟨"72b048b017f6_37", .judicial, "构成犯罪的"⟩
theorem rule_72b048b017f6_37 (x : Evidence) :
    review check_72b048b017f6_37 x = .judicial ↔ supported check_72b048b017f6_37 x :=
  supported_iff check_72b048b017f6_37 x
example : tests check_72b048b017f6_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_365b5dc7a592_46 : Rule := ⟨"365b5dc7a592_46", .criminal, "构成犯罪的"⟩
theorem rule_365b5dc7a592_46 (x : Evidence) :
    review check_365b5dc7a592_46 x = .criminal ↔ supported check_365b5dc7a592_46 x :=
  supported_iff check_365b5dc7a592_46 x
example : tests check_365b5dc7a592_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_365b5dc7a592_47 : Rule := ⟨"365b5dc7a592_47", .criminal, "构成犯罪的"⟩
theorem rule_365b5dc7a592_47 (x : Evidence) :
    review check_365b5dc7a592_47 x = .criminal ↔ supported check_365b5dc7a592_47 x :=
  supported_iff check_365b5dc7a592_47 x
example : tests check_365b5dc7a592_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de65460be91e_57 : Rule := ⟨"de65460be91e_57", .criminal, "构成犯罪的"⟩
theorem rule_de65460be91e_57 (x : Evidence) :
    review check_de65460be91e_57 x = .criminal ↔ supported check_de65460be91e_57 x :=
  supported_iff check_de65460be91e_57 x
example : tests check_de65460be91e_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de65460be91e_58 : Rule := ⟨"de65460be91e_58", .criminal, "构成犯罪的"⟩
theorem rule_de65460be91e_58 (x : Evidence) :
    review check_de65460be91e_58 x = .criminal ↔ supported check_de65460be91e_58 x :=
  supported_iff check_de65460be91e_58 x
example : tests check_de65460be91e_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a361da0f0272_45 : Rule := ⟨"a361da0f0272_45", .criminal, "构成犯罪的"⟩
theorem rule_a361da0f0272_45 (x : Evidence) :
    review check_a361da0f0272_45 x = .criminal ↔ supported check_a361da0f0272_45 x :=
  supported_iff check_a361da0f0272_45 x
example : tests check_a361da0f0272_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95c40482375e_32 : Rule := ⟨"95c40482375e_32", .criminal, "构成犯罪的"⟩
theorem rule_95c40482375e_32 (x : Evidence) :
    review check_95c40482375e_32 x = .criminal ↔ supported check_95c40482375e_32 x :=
  supported_iff check_95c40482375e_32 x
example : tests check_95c40482375e_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_382b34c31b66_32 : Rule := ⟨"382b34c31b66_32", .criminal, "构成犯罪的"⟩
theorem rule_382b34c31b66_32 (x : Evidence) :
    review check_382b34c31b66_32 x = .criminal ↔ supported check_382b34c31b66_32 x :=
  supported_iff check_382b34c31b66_32 x
example : tests check_382b34c31b66_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6ecd238b10b_22 : Rule := ⟨"d6ecd238b10b_22", .criminal, "构成犯罪的"⟩
theorem rule_d6ecd238b10b_22 (x : Evidence) :
    review check_d6ecd238b10b_22 x = .criminal ↔ supported check_d6ecd238b10b_22 x :=
  supported_iff check_d6ecd238b10b_22 x
example : tests check_d6ecd238b10b_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6ecd238b10b_24 : Rule := ⟨"d6ecd238b10b_24", .criminal, "构成犯罪的"⟩
theorem rule_d6ecd238b10b_24 (x : Evidence) :
    review check_d6ecd238b10b_24 x = .criminal ↔ supported check_d6ecd238b10b_24 x :=
  supported_iff check_d6ecd238b10b_24 x
example : tests check_d6ecd238b10b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1ec5836c191b_27 : Rule := ⟨"1ec5836c191b_27", .judicial, "构成犯罪的"⟩
theorem rule_1ec5836c191b_27 (x : Evidence) :
    review check_1ec5836c191b_27 x = .judicial ↔ supported check_1ec5836c191b_27 x :=
  supported_iff check_1ec5836c191b_27 x
example : tests check_1ec5836c191b_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11341d9b6433_21 : Rule := ⟨"11341d9b6433_21", .criminal, "构成犯罪的"⟩
theorem rule_11341d9b6433_21 (x : Evidence) :
    review check_11341d9b6433_21 x = .criminal ↔ supported check_11341d9b6433_21 x :=
  supported_iff check_11341d9b6433_21 x
example : tests check_11341d9b6433_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ae7d6606ffe_57 : Rule := ⟨"8ae7d6606ffe_57", .criminal, "构成犯罪的"⟩
theorem rule_8ae7d6606ffe_57 (x : Evidence) :
    review check_8ae7d6606ffe_57 x = .criminal ↔ supported check_8ae7d6606ffe_57 x :=
  supported_iff check_8ae7d6606ffe_57 x
example : tests check_8ae7d6606ffe_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_486b456528a5_64 : Rule := ⟨"486b456528a5_64", .criminal, "构成犯罪的"⟩
theorem rule_486b456528a5_64 (x : Evidence) :
    review check_486b456528a5_64 x = .criminal ↔ supported check_486b456528a5_64 x :=
  supported_iff check_486b456528a5_64 x
example : tests check_486b456528a5_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0afc697cd86_19 : Rule := ⟨"b0afc697cd86_19", .criminal, "构成犯罪的"⟩
theorem rule_b0afc697cd86_19 (x : Evidence) :
    review check_b0afc697cd86_19 x = .criminal ↔ supported check_b0afc697cd86_19 x :=
  supported_iff check_b0afc697cd86_19 x
example : tests check_b0afc697cd86_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0afc697cd86_21 : Rule := ⟨"b0afc697cd86_21", .criminal, "构成犯罪的"⟩
theorem rule_b0afc697cd86_21 (x : Evidence) :
    review check_b0afc697cd86_21 x = .criminal ↔ supported check_b0afc697cd86_21 x :=
  supported_iff check_b0afc697cd86_21 x
example : tests check_b0afc697cd86_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_5119c85ef7da_38 : Rule := ⟨"5119c85ef7da_38", .judicial, "构成犯罪的"⟩
theorem rule_5119c85ef7da_38 (x : Evidence) :
    review check_5119c85ef7da_38 x = .judicial ↔ supported check_5119c85ef7da_38 x :=
  supported_iff check_5119c85ef7da_38 x
example : tests check_5119c85ef7da_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_5119c85ef7da_39 : Rule := ⟨"5119c85ef7da_39", .judicial, "构成犯罪的"⟩
theorem rule_5119c85ef7da_39 (x : Evidence) :
    review check_5119c85ef7da_39 x = .judicial ↔ supported check_5119c85ef7da_39 x :=
  supported_iff check_5119c85ef7da_39 x
example : tests check_5119c85ef7da_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第四十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_5119c85ef7da_41 : Rule := ⟨"5119c85ef7da_41", .judicial, "构成犯罪的"⟩
theorem rule_5119c85ef7da_41 (x : Evidence) :
    review check_5119c85ef7da_41 x = .judicial ↔ supported check_5119c85ef7da_41 x :=
  supported_iff check_5119c85ef7da_41 x
example : tests check_5119c85ef7da_41 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cc97f50a3f3_23 : Rule := ⟨"8cc97f50a3f3_23", .criminal, "构成犯罪的"⟩
theorem rule_8cc97f50a3f3_23 (x : Evidence) :
    review check_8cc97f50a3f3_23 x = .criminal ↔ supported check_8cc97f50a3f3_23 x :=
  supported_iff check_8cc97f50a3f3_23 x
example : tests check_8cc97f50a3f3_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cc97f50a3f3_25 : Rule := ⟨"8cc97f50a3f3_25", .criminal, "构成犯罪的"⟩
theorem rule_8cc97f50a3f3_25 (x : Evidence) :
    review check_8cc97f50a3f3_25 x = .criminal ↔ supported check_8cc97f50a3f3_25 x :=
  supported_iff check_8cc97f50a3f3_25 x
example : tests check_8cc97f50a3f3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2113465f2545_35 : Rule := ⟨"2113465f2545_35", .criminal, "构成犯罪的"⟩
theorem rule_2113465f2545_35 (x : Evidence) :
    review check_2113465f2545_35 x = .criminal ↔ supported check_2113465f2545_35 x :=
  supported_iff check_2113465f2545_35 x
example : tests check_2113465f2545_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b34aa2023799_50 : Rule := ⟨"b34aa2023799_50", .criminal, "构成犯罪的"⟩
theorem rule_b34aa2023799_50 (x : Evidence) :
    review check_b34aa2023799_50 x = .criminal ↔ supported check_b34aa2023799_50 x :=
  supported_iff check_b34aa2023799_50 x
example : tests check_b34aa2023799_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市燃放烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ab125293b
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_26b473cc0db1_10 : Rule := ⟨"26b473cc0db1_10", .criminal, "构成犯罪的"⟩
theorem rule_26b473cc0db1_10 (x : Evidence) :
    review check_26b473cc0db1_10 x = .criminal ↔ supported check_26b473cc0db1_10 x :=
  supported_iff check_26b473cc0db1_10 x
example : tests check_26b473cc0db1_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d4f35d209c5_49 : Rule := ⟨"6d4f35d209c5_49", .criminal, "构成犯罪的"⟩
theorem rule_6d4f35d209c5_49 (x : Evidence) :
    review check_6d4f35d209c5_49 x = .criminal ↔ supported check_6d4f35d209c5_49 x :=
  supported_iff check_6d4f35d209c5_49 x
example : tests check_6d4f35d209c5_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e3473c9354e_34 : Rule := ⟨"6e3473c9354e_34", .criminal, "构成犯罪的"⟩
theorem rule_6e3473c9354e_34 (x : Evidence) :
    review check_6e3473c9354e_34 x = .criminal ↔ supported check_6e3473c9354e_34 x :=
  supported_iff check_6e3473c9354e_34 x
example : tests check_6e3473c9354e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e3473c9354e_35 : Rule := ⟨"6e3473c9354e_35", .criminal, "构成犯罪的"⟩
theorem rule_6e3473c9354e_35 (x : Evidence) :
    review check_6e3473c9354e_35 x = .criminal ↔ supported check_6e3473c9354e_35 x :=
  supported_iff check_6e3473c9354e_35 x
example : tests check_6e3473c9354e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第三十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_be4e22bd5afe_39 : Rule := ⟨"be4e22bd5afe_39", .regulations, "法律、法规另有规定的"⟩
theorem rule_be4e22bd5afe_39 (x : Evidence) :
    review check_be4e22bd5afe_39 x = .follow ↔ supported check_be4e22bd5afe_39 x :=
  supported_iff check_be4e22bd5afe_39 x
example : tests check_be4e22bd5afe_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7255433f243b_52 : Rule := ⟨"7255433f243b_52", .criminal, "构成犯罪的"⟩
theorem rule_7255433f243b_52 (x : Evidence) :
    review check_7255433f243b_52 x = .criminal ↔ supported check_7255433f243b_52 x :=
  supported_iff check_7255433f243b_52 x
example : tests check_7255433f243b_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61745e5b11f8_49 : Rule := ⟨"61745e5b11f8_49", .criminal, "构成犯罪的"⟩
theorem rule_61745e5b11f8_49 (x : Evidence) :
    review check_61745e5b11f8_49 x = .criminal ↔ supported check_61745e5b11f8_49 x :=
  supported_iff check_61745e5b11f8_49 x
example : tests check_61745e5b11f8_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_640f15fe7b1d_20 : Rule := ⟨"640f15fe7b1d_20", .criminal, "构成犯罪的"⟩
theorem rule_640f15fe7b1d_20 (x : Evidence) :
    review check_640f15fe7b1d_20 x = .criminal ↔ supported check_640f15fe7b1d_20 x :=
  supported_iff check_640f15fe7b1d_20 x
example : tests check_640f15fe7b1d_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1de8a7f27c28_36 : Rule := ⟨"1de8a7f27c28_36", .criminal, "构成犯罪的"⟩
theorem rule_1de8a7f27c28_36 (x : Evidence) :
    review check_1de8a7f27c28_36 x = .criminal ↔ supported check_1de8a7f27c28_36 x :=
  supported_iff check_1de8a7f27c28_36 x
example : tests check_1de8a7f27c28_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1de8a7f27c28_38 : Rule := ⟨"1de8a7f27c28_38", .criminal, "构成犯罪的"⟩
theorem rule_1de8a7f27c28_38 (x : Evidence) :
    review check_1de8a7f27c28_38 x = .criminal ↔ supported check_1de8a7f27c28_38 x :=
  supported_iff check_1de8a7f27c28_38 x
example : tests check_1de8a7f27c28_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_172e9ad8f38b_69 : Rule := ⟨"172e9ad8f38b_69", .criminal, "构成犯罪的"⟩
theorem rule_172e9ad8f38b_69 (x : Evidence) :
    review check_172e9ad8f38b_69 x = .criminal ↔ supported check_172e9ad8f38b_69 x :=
  supported_iff check_172e9ad8f38b_69 x
example : tests check_172e9ad8f38b_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_172e9ad8f38b_70 : Rule := ⟨"172e9ad8f38b_70", .criminal, "构成犯罪的"⟩
theorem rule_172e9ad8f38b_70 (x : Evidence) :
    review check_172e9ad8f38b_70 x = .criminal ↔ supported check_172e9ad8f38b_70 x :=
  supported_iff check_172e9ad8f38b_70 x
example : tests check_172e9ad8f38b_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40e4c52f193b_21 : Rule := ⟨"40e4c52f193b_21", .criminal, "构成犯罪的"⟩
theorem rule_40e4c52f193b_21 (x : Evidence) :
    review check_40e4c52f193b_21 x = .criminal ↔ supported check_40e4c52f193b_21 x :=
  supported_iff check_40e4c52f193b_21 x
example : tests check_40e4c52f193b_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c2158b685c1_23 : Rule := ⟨"2c2158b685c1_23", .criminal, "构成犯罪的"⟩
theorem rule_2c2158b685c1_23 (x : Evidence) :
    review check_2c2158b685c1_23 x = .criminal ↔ supported check_2c2158b685c1_23 x :=
  supported_iff check_2c2158b685c1_23 x
example : tests check_2c2158b685c1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十八条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_be3d90d59304_38 : Rule := ⟨"be3d90d59304_38", .criminal, "构成犯罪的"⟩
theorem rule_be3d90d59304_38 (x : Evidence) :
    review check_be3d90d59304_38 x = .criminal ↔ supported check_be3d90d59304_38 x :=
  supported_iff check_be3d90d59304_38 x
example : tests check_be3d90d59304_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_335eeeeaddca_53 : Rule := ⟨"335eeeeaddca_53", .criminal, "构成犯罪的"⟩
theorem rule_335eeeeaddca_53 (x : Evidence) :
    review check_335eeeeaddca_53 x = .criminal ↔ supported check_335eeeeaddca_53 x :=
  supported_iff check_335eeeeaddca_53 x
example : tests check_335eeeeaddca_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2017ff9a155f_21 : Rule := ⟨"2017ff9a155f_21", .criminal, "构成犯罪的"⟩
theorem rule_2017ff9a155f_21 (x : Evidence) :
    review check_2017ff9a155f_21 x = .criminal ↔ supported check_2017ff9a155f_21 x :=
  supported_iff check_2017ff9a155f_21 x
example : tests check_2017ff9a155f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
