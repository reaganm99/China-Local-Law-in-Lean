import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5516b293877e_53 : Rule := ⟨"5516b293877e_53", .criminal, "构成犯罪的"⟩
theorem rule_5516b293877e_53 (x : Evidence) :
    review check_5516b293877e_53 x = .criminal ↔ supported check_5516b293877e_53 x :=
  supported_iff check_5516b293877e_53 x
example : tests check_5516b293877e_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ff0a24b463c4_61 : Rule := ⟨"ff0a24b463c4_61", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_ff0a24b463c4_61 (x : Evidence) :
    review check_ff0a24b463c4_61 x = .follow ↔ supported check_ff0a24b463c4_61 x :=
  supported_iff check_ff0a24b463c4_61 x
example : tests check_ff0a24b463c4_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e980e999d395_76 : Rule := ⟨"e980e999d395_76", .criminal, "构成犯罪的"⟩
theorem rule_e980e999d395_76 (x : Evidence) :
    review check_e980e999d395_76 x = .criminal ↔ supported check_e980e999d395_76 x :=
  supported_iff check_e980e999d395_76 x
example : tests check_e980e999d395_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23f9fa0dddb8_22 : Rule := ⟨"23f9fa0dddb8_22", .criminal, "构成犯罪的"⟩
theorem rule_23f9fa0dddb8_22 (x : Evidence) :
    review check_23f9fa0dddb8_22 x = .criminal ↔ supported check_23f9fa0dddb8_22 x :=
  supported_iff check_23f9fa0dddb8_22 x
example : tests check_23f9fa0dddb8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23f9fa0dddb8_23 : Rule := ⟨"23f9fa0dddb8_23", .criminal, "构成犯罪的"⟩
theorem rule_23f9fa0dddb8_23 (x : Evidence) :
    review check_23f9fa0dddb8_23 x = .criminal ↔ supported check_23f9fa0dddb8_23 x :=
  supported_iff check_23f9fa0dddb8_23 x
example : tests check_23f9fa0dddb8_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f66958f37e39_32 : Rule := ⟨"f66958f37e39_32", .criminal, "构成犯罪的"⟩
theorem rule_f66958f37e39_32 (x : Evidence) :
    review check_f66958f37e39_32 x = .criminal ↔ supported check_f66958f37e39_32 x :=
  supported_iff check_f66958f37e39_32 x
example : tests check_f66958f37e39_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第三十九条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_6de1381e0511_39 : Rule := ⟨"6de1381e0511_39", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_6de1381e0511_39 (x : Evidence) :
    review check_6de1381e0511_39 x = .follow ↔ supported check_6de1381e0511_39 x :=
  supported_iff check_6de1381e0511_39 x
example : tests check_6de1381e0511_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_1607f82761db_53 : Rule := ⟨"1607f82761db_53", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_1607f82761db_53 (x : Evidence) :
    review check_1607f82761db_53 x = .follow ↔ supported check_1607f82761db_53 x :=
  supported_iff check_1607f82761db_53 x
example : tests check_1607f82761db_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1607f82761db_54 : Rule := ⟨"1607f82761db_54", .criminal, "构成犯罪的"⟩
theorem rule_1607f82761db_54 (x : Evidence) :
    review check_1607f82761db_54 x = .criminal ↔ supported check_1607f82761db_54 x :=
  supported_iff check_1607f82761db_54 x
example : tests check_1607f82761db_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5e0560f81e7_45 : Rule := ⟨"a5e0560f81e7_45", .criminal, "构成犯罪的"⟩
theorem rule_a5e0560f81e7_45 (x : Evidence) :
    review check_a5e0560f81e7_45 x = .criminal ↔ supported check_a5e0560f81e7_45 x :=
  supported_iff check_a5e0560f81e7_45 x
example : tests check_a5e0560f81e7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9e68fa0a43b_31 : Rule := ⟨"b9e68fa0a43b_31", .criminal, "构成犯罪的"⟩
theorem rule_b9e68fa0a43b_31 (x : Evidence) :
    review check_b9e68fa0a43b_31 x = .criminal ↔ supported check_b9e68fa0a43b_31 x :=
  supported_iff check_b9e68fa0a43b_31 x
example : tests check_b9e68fa0a43b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9e68fa0a43b_32 : Rule := ⟨"b9e68fa0a43b_32", .criminal, "构成犯罪的"⟩
theorem rule_b9e68fa0a43b_32 (x : Evidence) :
    review check_b9e68fa0a43b_32 x = .criminal ↔ supported check_b9e68fa0a43b_32 x :=
  supported_iff check_b9e68fa0a43b_32 x
example : tests check_b9e68fa0a43b_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9e68fa0a43b_33 : Rule := ⟨"b9e68fa0a43b_33", .criminal, "构成犯罪的"⟩
theorem rule_b9e68fa0a43b_33 (x : Evidence) :
    review check_b9e68fa0a43b_33 x = .criminal ↔ supported check_b9e68fa0a43b_33 x :=
  supported_iff check_b9e68fa0a43b_33 x
example : tests check_b9e68fa0a43b_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26ab622a738a_24 : Rule := ⟨"26ab622a738a_24", .criminal, "构成犯罪的"⟩
theorem rule_26ab622a738a_24 (x : Evidence) :
    review check_26ab622a738a_24 x = .criminal ↔ supported check_26ab622a738a_24 x :=
  supported_iff check_26ab622a738a_24 x
example : tests check_26ab622a738a_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26ab622a738a_25 : Rule := ⟨"26ab622a738a_25", .criminal, "构成犯罪的"⟩
theorem rule_26ab622a738a_25 (x : Evidence) :
    review check_26ab622a738a_25 x = .criminal ↔ supported check_26ab622a738a_25 x :=
  supported_iff check_26ab622a738a_25 x
example : tests check_26ab622a738a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26ab622a738a_27 : Rule := ⟨"26ab622a738a_27", .criminal, "构成犯罪的"⟩
theorem rule_26ab622a738a_27 (x : Evidence) :
    review check_26ab622a738a_27 x = .criminal ↔ supported check_26ab622a738a_27 x :=
  supported_iff check_26ab622a738a_27 x
example : tests check_26ab622a738a_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_77bfe32ea24e_47 : Rule := ⟨"77bfe32ea24e_47", .criminal, "构成犯罪的"⟩
theorem rule_77bfe32ea24e_47 (x : Evidence) :
    review check_77bfe32ea24e_47 x = .criminal ↔ supported check_77bfe32ea24e_47 x :=
  supported_iff check_77bfe32ea24e_47 x
example : tests check_77bfe32ea24e_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c07c8100ec8d_34 : Rule := ⟨"c07c8100ec8d_34", .criminal, "构成犯罪的"⟩
theorem rule_c07c8100ec8d_34 (x : Evidence) :
    review check_c07c8100ec8d_34 x = .criminal ↔ supported check_c07c8100ec8d_34 x :=
  supported_iff check_c07c8100ec8d_34 x
example : tests check_c07c8100ec8d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_fc111b2819ed_38 : Rule := ⟨"fc111b2819ed_38", .administrative, "违反本条例规定，法律、行政法规有行政处罚规定的"⟩
theorem rule_fc111b2819ed_38 (x : Evidence) :
    review check_fc111b2819ed_38 x = .follow ↔ supported check_fc111b2819ed_38 x :=
  supported_iff check_fc111b2819ed_38 x
example : tests check_fc111b2819ed_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第四十二条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_6b7b02789fb2_42 : Rule := ⟨"6b7b02789fb2_42", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_6b7b02789fb2_42 (x : Evidence) :
    review check_6b7b02789fb2_42 x = .follow ↔ supported check_6b7b02789fb2_42 x :=
  supported_iff check_6b7b02789fb2_42 x
example : tests check_6b7b02789fb2_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b7b02789fb2_43 : Rule := ⟨"6b7b02789fb2_43", .criminal, "构成犯罪的"⟩
theorem rule_6b7b02789fb2_43 (x : Evidence) :
    review check_6b7b02789fb2_43 x = .criminal ↔ supported check_6b7b02789fb2_43 x :=
  supported_iff check_6b7b02789fb2_43 x
example : tests check_6b7b02789fb2_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50741d75a530_48 : Rule := ⟨"50741d75a530_48", .criminal, "构成犯罪的"⟩
theorem rule_50741d75a530_48 (x : Evidence) :
    review check_50741d75a530_48 x = .criminal ↔ supported check_50741d75a530_48 x :=
  supported_iff check_50741d75a530_48 x
example : tests check_50741d75a530_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd33d7233293_44 : Rule := ⟨"bd33d7233293_44", .criminal, "构成犯罪的"⟩
theorem rule_bd33d7233293_44 (x : Evidence) :
    review check_bd33d7233293_44 x = .criminal ↔ supported check_bd33d7233293_44 x :=
  supported_iff check_bd33d7233293_44 x
example : tests check_bd33d7233293_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f89ec83c9176_39 : Rule := ⟨"f89ec83c9176_39", .criminal, "构成犯罪的"⟩
theorem rule_f89ec83c9176_39 (x : Evidence) :
    review check_f89ec83c9176_39 x = .criminal ↔ supported check_f89ec83c9176_39 x :=
  supported_iff check_f89ec83c9176_39 x
example : tests check_f89ec83c9176_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f89ec83c9176_40 : Rule := ⟨"f89ec83c9176_40", .criminal, "构成犯罪的"⟩
theorem rule_f89ec83c9176_40 (x : Evidence) :
    review check_f89ec83c9176_40 x = .criminal ↔ supported check_f89ec83c9176_40 x :=
  supported_iff check_f89ec83c9176_40 x
example : tests check_f89ec83c9176_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f89ec83c9176_41 : Rule := ⟨"f89ec83c9176_41", .criminal, "构成犯罪的"⟩
theorem rule_f89ec83c9176_41 (x : Evidence) :
    review check_f89ec83c9176_41 x = .criminal ↔ supported check_f89ec83c9176_41 x :=
  supported_iff check_f89ec83c9176_41 x
example : tests check_f89ec83c9176_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fe3565e0c3c_82 : Rule := ⟨"1fe3565e0c3c_82", .criminal, "构成犯罪的"⟩
theorem rule_1fe3565e0c3c_82 (x : Evidence) :
    review check_1fe3565e0c3c_82 x = .criminal ↔ supported check_1fe3565e0c3c_82 x :=
  supported_iff check_1fe3565e0c3c_82 x
example : tests check_1fe3565e0c3c_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2db6416b9e89_42 : Rule := ⟨"2db6416b9e89_42", .criminal, "构成犯罪的"⟩
theorem rule_2db6416b9e89_42 (x : Evidence) :
    review check_2db6416b9e89_42 x = .criminal ↔ supported check_2db6416b9e89_42 x :=
  supported_iff check_2db6416b9e89_42 x
example : tests check_2db6416b9e89_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第三十二条（节选）　违反本条例的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_8b7b746f2e6a_32 : Rule := ⟨"8b7b746f2e6a_32", .administrative, "违反本条例的行为，法律、行政法规有处罚规定的"⟩
theorem rule_8b7b746f2e6a_32 (x : Evidence) :
    review check_8b7b746f2e6a_32 x = .follow ↔ supported check_8b7b746f2e6a_32 x :=
  supported_iff check_8b7b746f2e6a_32 x
example : tests check_8b7b746f2e6a_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aefc36a52986_30 : Rule := ⟨"aefc36a52986_30", .criminal, "构成犯罪的"⟩
theorem rule_aefc36a52986_30 (x : Evidence) :
    review check_aefc36a52986_30 x = .criminal ↔ supported check_aefc36a52986_30 x :=
  supported_iff check_aefc36a52986_30 x
example : tests check_aefc36a52986_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c543ab12af9d_64 : Rule := ⟨"c543ab12af9d_64", .criminal, "构成犯罪的"⟩
theorem rule_c543ab12af9d_64 (x : Evidence) :
    review check_c543ab12af9d_64 x = .criminal ↔ supported check_c543ab12af9d_64 x :=
  supported_iff check_c543ab12af9d_64 x
example : tests check_c543ab12af9d_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1ef06c1e5ea_47 : Rule := ⟨"d1ef06c1e5ea_47", .criminal, "构成犯罪的"⟩
theorem rule_d1ef06c1e5ea_47 (x : Evidence) :
    review check_d1ef06c1e5ea_47 x = .criminal ↔ supported check_d1ef06c1e5ea_47 x :=
  supported_iff check_d1ef06c1e5ea_47 x
example : tests check_d1ef06c1e5ea_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_d1ff492bedb4_33 : Rule := ⟨"d1ff492bedb4_33", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_d1ff492bedb4_33 (x : Evidence) :
    review check_d1ff492bedb4_33 x = .follow ↔ supported check_d1ff492bedb4_33 x :=
  supported_iff check_d1ff492bedb4_33 x
example : tests check_d1ff492bedb4_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_93db01053232_30 : Rule := ⟨"93db01053232_30", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_93db01053232_30 (x : Evidence) :
    review check_93db01053232_30 x = .follow ↔ supported check_93db01053232_30 x :=
  supported_iff check_93db01053232_30 x
example : tests check_93db01053232_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93db01053232_33 : Rule := ⟨"93db01053232_33", .criminal, "构成犯罪的"⟩
theorem rule_93db01053232_33 (x : Evidence) :
    review check_93db01053232_33 x = .criminal ↔ supported check_93db01053232_33 x :=
  supported_iff check_93db01053232_33 x
example : tests check_93db01053232_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第五十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5f82e110aae9_58 : Rule := ⟨"5f82e110aae9_58", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_5f82e110aae9_58 (x : Evidence) :
    review check_5f82e110aae9_58 x = .follow ↔ supported check_5f82e110aae9_58 x :=
  supported_iff check_5f82e110aae9_58 x
example : tests check_5f82e110aae9_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26c40f5c1c83_49 : Rule := ⟨"26c40f5c1c83_49", .criminal, "构成犯罪的"⟩
theorem rule_26c40f5c1c83_49 (x : Evidence) :
    review check_26c40f5c1c83_49 x = .criminal ↔ supported check_26c40f5c1c83_49 x :=
  supported_iff check_26c40f5c1c83_49 x
example : tests check_26c40f5c1c83_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26c40f5c1c83_50 : Rule := ⟨"26c40f5c1c83_50", .criminal, "构成犯罪的"⟩
theorem rule_26c40f5c1c83_50 (x : Evidence) :
    review check_26c40f5c1c83_50 x = .criminal ↔ supported check_26c40f5c1c83_50 x :=
  supported_iff check_26c40f5c1c83_50 x
example : tests check_26c40f5c1c83_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9f8042eab38_30 : Rule := ⟨"b9f8042eab38_30", .criminal, "构成犯罪的"⟩
theorem rule_b9f8042eab38_30 (x : Evidence) :
    review check_b9f8042eab38_30 x = .criminal ↔ supported check_b9f8042eab38_30 x :=
  supported_iff check_b9f8042eab38_30 x
example : tests check_b9f8042eab38_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第四十条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_9375f55d4569_40 : Rule := ⟨"9375f55d4569_40", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_9375f55d4569_40 (x : Evidence) :
    review check_9375f55d4569_40 x = .follow ↔ supported check_9375f55d4569_40 x :=
  supported_iff check_9375f55d4569_40 x
example : tests check_9375f55d4569_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a402c77fa88_41 : Rule := ⟨"6a402c77fa88_41", .criminal, "构成犯罪的"⟩
theorem rule_6a402c77fa88_41 (x : Evidence) :
    review check_6a402c77fa88_41 x = .criminal ↔ supported check_6a402c77fa88_41 x :=
  supported_iff check_6a402c77fa88_41 x
example : tests check_6a402c77fa88_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9334f90994ee_23 : Rule := ⟨"9334f90994ee_23", .criminal, "构成犯罪的"⟩
theorem rule_9334f90994ee_23 (x : Evidence) :
    review check_9334f90994ee_23 x = .criminal ↔ supported check_9334f90994ee_23 x :=
  supported_iff check_9334f90994ee_23 x
example : tests check_9334f90994ee_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第十九条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_767fbe7d3fb1_19 : Rule := ⟨"767fbe7d3fb1_19", .criminal, "构成犯罪的"⟩
theorem rule_767fbe7d3fb1_19 (x : Evidence) :
    review check_767fbe7d3fb1_19 x = .criminal ↔ supported check_767fbe7d3fb1_19 x :=
  supported_iff check_767fbe7d3fb1_19 x
example : tests check_767fbe7d3fb1_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4631bcea6ac5_52 : Rule := ⟨"4631bcea6ac5_52", .criminal, "构成犯罪的"⟩
theorem rule_4631bcea6ac5_52 (x : Evidence) :
    review check_4631bcea6ac5_52 x = .criminal ↔ supported check_4631bcea6ac5_52 x :=
  supported_iff check_4631bcea6ac5_52 x
example : tests check_4631bcea6ac5_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第四十七条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_4f44de9d7fdf_47 : Rule := ⟨"4f44de9d7fdf_47", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_4f44de9d7fdf_47 (x : Evidence) :
    review check_4f44de9d7fdf_47 x = .follow ↔ supported check_4f44de9d7fdf_47 x :=
  supported_iff check_4f44de9d7fdf_47 x
example : tests check_4f44de9d7fdf_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c3a3bae48f9_28 : Rule := ⟨"0c3a3bae48f9_28", .criminal, "构成犯罪的"⟩
theorem rule_0c3a3bae48f9_28 (x : Evidence) :
    review check_0c3a3bae48f9_28 x = .criminal ↔ supported check_0c3a3bae48f9_28 x :=
  supported_iff check_0c3a3bae48f9_28 x
example : tests check_0c3a3bae48f9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9b96ddbc9d3_19 : Rule := ⟨"f9b96ddbc9d3_19", .criminal, "构成犯罪的"⟩
theorem rule_f9b96ddbc9d3_19 (x : Evidence) :
    review check_f9b96ddbc9d3_19 x = .criminal ↔ supported check_f9b96ddbc9d3_19 x :=
  supported_iff check_f9b96ddbc9d3_19 x
example : tests check_f9b96ddbc9d3_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第五十二条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_8182a9dcd187_52 : Rule := ⟨"8182a9dcd187_52", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_8182a9dcd187_52 (x : Evidence) :
    review check_8182a9dcd187_52 x = .follow ↔ supported check_8182a9dcd187_52 x :=
  supported_iff check_8182a9dcd187_52 x
example : tests check_8182a9dcd187_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cd7a1ce2d4c_44 : Rule := ⟨"9cd7a1ce2d4c_44", .criminal, "构成犯罪的"⟩
theorem rule_9cd7a1ce2d4c_44 (x : Evidence) :
    review check_9cd7a1ce2d4c_44 x = .criminal ↔ supported check_9cd7a1ce2d4c_44 x :=
  supported_iff check_9cd7a1ce2d4c_44 x
example : tests check_9cd7a1ce2d4c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_9cd7a1ce2d4c_45 : Rule := ⟨"9cd7a1ce2d4c_45", .criminal, "构成犯罪的"⟩
theorem rule_9cd7a1ce2d4c_45 (x : Evidence) :
    review check_9cd7a1ce2d4c_45 x = .criminal ↔ supported check_9cd7a1ce2d4c_45 x :=
  supported_iff check_9cd7a1ce2d4c_45 x
example : tests check_9cd7a1ce2d4c_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d89cff50cae_55 : Rule := ⟨"8d89cff50cae_55", .criminal, "构成犯罪的"⟩
theorem rule_8d89cff50cae_55 (x : Evidence) :
    review check_8d89cff50cae_55 x = .criminal ↔ supported check_8d89cff50cae_55 x :=
  supported_iff check_8d89cff50cae_55 x
example : tests check_8d89cff50cae_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_baff3bd55a11_46 : Rule := ⟨"baff3bd55a11_46", .criminal, "构成犯罪的"⟩
theorem rule_baff3bd55a11_46 (x : Evidence) :
    review check_baff3bd55a11_46 x = .criminal ↔ supported check_baff3bd55a11_46 x :=
  supported_iff check_baff3bd55a11_46 x
example : tests check_baff3bd55a11_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb60720ae008_63 : Rule := ⟨"eb60720ae008_63", .criminal, "构成犯罪的"⟩
theorem rule_eb60720ae008_63 (x : Evidence) :
    review check_eb60720ae008_63 x = .criminal ↔ supported check_eb60720ae008_63 x :=
  supported_iff check_eb60720ae008_63 x
example : tests check_eb60720ae008_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第二十八条（节选）　违反本办法规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_fdfd2162f3a1_28 : Rule := ⟨"fdfd2162f3a1_28", .administrative, "违反本办法规定，法律、行政法规有处罚规定的"⟩
theorem rule_fdfd2162f3a1_28 (x : Evidence) :
    review check_fdfd2162f3a1_28 x = .follow ↔ supported check_fdfd2162f3a1_28 x :=
  supported_iff check_fdfd2162f3a1_28 x
example : tests check_fdfd2162f3a1_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdfd2162f3a1_32 : Rule := ⟨"fdfd2162f3a1_32", .criminal, "构成犯罪的"⟩
theorem rule_fdfd2162f3a1_32 (x : Evidence) :
    review check_fdfd2162f3a1_32 x = .criminal ↔ supported check_fdfd2162f3a1_32 x :=
  supported_iff check_fdfd2162f3a1_32 x
example : tests check_fdfd2162f3a1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdfd2162f3a1_34 : Rule := ⟨"fdfd2162f3a1_34", .criminal, "构成犯罪的"⟩
theorem rule_fdfd2162f3a1_34 (x : Evidence) :
    review check_fdfd2162f3a1_34 x = .criminal ↔ supported check_fdfd2162f3a1_34 x :=
  supported_iff check_fdfd2162f3a1_34 x
example : tests check_fdfd2162f3a1_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2205d435db5_24 : Rule := ⟨"b2205d435db5_24", .criminal, "构成犯罪的"⟩
theorem rule_b2205d435db5_24 (x : Evidence) :
    review check_b2205d435db5_24 x = .criminal ↔ supported check_b2205d435db5_24 x :=
  supported_iff check_b2205d435db5_24 x
example : tests check_b2205d435db5_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第二十三条（节选）　违反本办法规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_3c92c55ac398_23 : Rule := ⟨"3c92c55ac398_23", .regulations, "违反本办法规定，法律、法规已有规定的"⟩
theorem rule_3c92c55ac398_23 (x : Evidence) :
    review check_3c92c55ac398_23 x = .follow ↔ supported check_3c92c55ac398_23 x :=
  supported_iff check_3c92c55ac398_23 x
example : tests check_3c92c55ac398_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c92c55ac398_27 : Rule := ⟨"3c92c55ac398_27", .criminal, "构成犯罪的"⟩
theorem rule_3c92c55ac398_27 (x : Evidence) :
    review check_3c92c55ac398_27 x = .criminal ↔ supported check_3c92c55ac398_27 x :=
  supported_iff check_3c92c55ac398_27 x
example : tests check_3c92c55ac398_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a62a4bae143c_18 : Rule := ⟨"a62a4bae143c_18", .judicial, "构成犯罪的"⟩
theorem rule_a62a4bae143c_18 (x : Evidence) :
    review check_a62a4bae143c_18 x = .judicial ↔ supported check_a62a4bae143c_18 x :=
  supported_iff check_a62a4bae143c_18 x
example : tests check_a62a4bae143c_18 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fad502b8d07c_28 : Rule := ⟨"fad502b8d07c_28", .criminal, "构成犯罪的"⟩
theorem rule_fad502b8d07c_28 (x : Evidence) :
    review check_fad502b8d07c_28 x = .criminal ↔ supported check_fad502b8d07c_28 x :=
  supported_iff check_fad502b8d07c_28 x
example : tests check_fad502b8d07c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第五十五条（节选）　违反本办法规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_34a2ba448c9c_55 : Rule := ⟨"34a2ba448c9c_55", .administrative, "违反本办法规定，法律、行政法规有处罚规定的"⟩
theorem rule_34a2ba448c9c_55 (x : Evidence) :
    review check_34a2ba448c9c_55 x = .follow ↔ supported check_34a2ba448c9c_55 x :=
  supported_iff check_34a2ba448c9c_55 x
example : tests check_34a2ba448c9c_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34a2ba448c9c_59 : Rule := ⟨"34a2ba448c9c_59", .criminal, "构成犯罪的"⟩
theorem rule_34a2ba448c9c_59 (x : Evidence) :
    review check_34a2ba448c9c_59 x = .criminal ↔ supported check_34a2ba448c9c_59 x :=
  supported_iff check_34a2ba448c9c_59 x
example : tests check_34a2ba448c9c_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_404c86af48be_61 : Rule := ⟨"404c86af48be_61", .criminal, "构成犯罪的"⟩
theorem rule_404c86af48be_61 (x : Evidence) :
    review check_404c86af48be_61 x = .criminal ↔ supported check_404c86af48be_61 x :=
  supported_iff check_404c86af48be_61 x
example : tests check_404c86af48be_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_926344260f0c_25 : Rule := ⟨"926344260f0c_25", .criminal, "构成犯罪的"⟩
theorem rule_926344260f0c_25 (x : Evidence) :
    review check_926344260f0c_25 x = .criminal ↔ supported check_926344260f0c_25 x :=
  supported_iff check_926344260f0c_25 x
example : tests check_926344260f0c_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51376753f2ce_37 : Rule := ⟨"51376753f2ce_37", .criminal, "构成犯罪的"⟩
theorem rule_51376753f2ce_37 (x : Evidence) :
    review check_51376753f2ce_37 x = .criminal ↔ supported check_51376753f2ce_37 x :=
  supported_iff check_51376753f2ce_37 x
example : tests check_51376753f2ce_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db3efb96d407_34 : Rule := ⟨"db3efb96d407_34", .criminal, "构成犯罪的"⟩
theorem rule_db3efb96d407_34 (x : Evidence) :
    review check_db3efb96d407_34 x = .criminal ↔ supported check_db3efb96d407_34 x :=
  supported_iff check_db3efb96d407_34 x
example : tests check_db3efb96d407_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e363feb4d1f9_46 : Rule := ⟨"e363feb4d1f9_46", .criminal, "构成犯罪的"⟩
theorem rule_e363feb4d1f9_46 (x : Evidence) :
    review check_e363feb4d1f9_46 x = .criminal ↔ supported check_e363feb4d1f9_46 x :=
  supported_iff check_e363feb4d1f9_46 x
example : tests check_e363feb4d1f9_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e363feb4d1f9_52 : Rule := ⟨"e363feb4d1f9_52", .criminal, "构成犯罪的"⟩
theorem rule_e363feb4d1f9_52 (x : Evidence) :
    review check_e363feb4d1f9_52 x = .criminal ↔ supported check_e363feb4d1f9_52 x :=
  supported_iff check_e363feb4d1f9_52 x
example : tests check_e363feb4d1f9_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d83a689ed2cf_46 : Rule := ⟨"d83a689ed2cf_46", .criminal, "构成犯罪的"⟩
theorem rule_d83a689ed2cf_46 (x : Evidence) :
    review check_d83a689ed2cf_46 x = .criminal ↔ supported check_d83a689ed2cf_46 x :=
  supported_iff check_d83a689ed2cf_46 x
example : tests check_d83a689ed2cf_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55aa4e3a1c75_35 : Rule := ⟨"55aa4e3a1c75_35", .criminal, "构成犯罪的"⟩
theorem rule_55aa4e3a1c75_35 (x : Evidence) :
    review check_55aa4e3a1c75_35 x = .criminal ↔ supported check_55aa4e3a1c75_35 x :=
  supported_iff check_55aa4e3a1c75_35 x
example : tests check_55aa4e3a1c75_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第三十九条（节选）　违反本办法的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_516d8b90dda1_39 : Rule := ⟨"516d8b90dda1_39", .administrative, "违反本办法的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_516d8b90dda1_39 (x : Evidence) :
    review check_516d8b90dda1_39 x = .follow ↔ supported check_516d8b90dda1_39 x :=
  supported_iff check_516d8b90dda1_39 x
example : tests check_516d8b90dda1_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_516d8b90dda1_42 : Rule := ⟨"516d8b90dda1_42", .criminal, "构成犯罪的"⟩
theorem rule_516d8b90dda1_42 (x : Evidence) :
    review check_516d8b90dda1_42 x = .criminal ↔ supported check_516d8b90dda1_42 x :=
  supported_iff check_516d8b90dda1_42 x
example : tests check_516d8b90dda1_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_0cb718d21210_29 : Rule := ⟨"0cb718d21210_29", .judicial, "构成犯罪的"⟩
theorem rule_0cb718d21210_29 (x : Evidence) :
    review check_0cb718d21210_29 x = .judicial ↔ supported check_0cb718d21210_29 x :=
  supported_iff check_0cb718d21210_29 x
example : tests check_0cb718d21210_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cb718d21210_30 : Rule := ⟨"0cb718d21210_30", .criminal, "构成犯罪的"⟩
theorem rule_0cb718d21210_30 (x : Evidence) :
    review check_0cb718d21210_30 x = .criminal ↔ supported check_0cb718d21210_30 x :=
  supported_iff check_0cb718d21210_30 x
example : tests check_0cb718d21210_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_464f23542bda_22 : Rule := ⟨"464f23542bda_22", .criminal, "构成犯罪的"⟩
theorem rule_464f23542bda_22 (x : Evidence) :
    review check_464f23542bda_22 x = .criminal ↔ supported check_464f23542bda_22 x :=
  supported_iff check_464f23542bda_22 x
example : tests check_464f23542bda_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b9e4bea41df_35 : Rule := ⟨"1b9e4bea41df_35", .criminal, "构成犯罪的"⟩
theorem rule_1b9e4bea41df_35 (x : Evidence) :
    review check_1b9e4bea41df_35 x = .criminal ↔ supported check_1b9e4bea41df_35 x :=
  supported_iff check_1b9e4bea41df_35 x
example : tests check_1b9e4bea41df_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b9e4bea41df_36 : Rule := ⟨"1b9e4bea41df_36", .criminal, "构成犯罪的"⟩
theorem rule_1b9e4bea41df_36 (x : Evidence) :
    review check_1b9e4bea41df_36 x = .criminal ↔ supported check_1b9e4bea41df_36 x :=
  supported_iff check_1b9e4bea41df_36 x
example : tests check_1b9e4bea41df_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae7d3f2562ee_45 : Rule := ⟨"ae7d3f2562ee_45", .criminal, "构成犯罪的"⟩
theorem rule_ae7d3f2562ee_45 (x : Evidence) :
    review check_ae7d3f2562ee_45 x = .criminal ↔ supported check_ae7d3f2562ee_45 x :=
  supported_iff check_ae7d3f2562ee_45 x
example : tests check_ae7d3f2562ee_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1126cabf11c_34 : Rule := ⟨"f1126cabf11c_34", .criminal, "构成犯罪的"⟩
theorem rule_f1126cabf11c_34 (x : Evidence) :
    review check_f1126cabf11c_34 x = .criminal ↔ supported check_f1126cabf11c_34 x :=
  supported_iff check_f1126cabf11c_34 x
example : tests check_f1126cabf11c_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1126cabf11c_35 : Rule := ⟨"f1126cabf11c_35", .criminal, "构成犯罪的"⟩
theorem rule_f1126cabf11c_35 (x : Evidence) :
    review check_f1126cabf11c_35 x = .criminal ↔ supported check_f1126cabf11c_35 x :=
  supported_iff check_f1126cabf11c_35 x
example : tests check_f1126cabf11c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第四十二条（节选）　违反本办法规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_60eb3371f326_42 : Rule := ⟨"60eb3371f326_42", .regulations, "违反本办法规定，法律、法规有处罚规定的"⟩
theorem rule_60eb3371f326_42 (x : Evidence) :
    review check_60eb3371f326_42 x = .follow ↔ supported check_60eb3371f326_42 x :=
  supported_iff check_60eb3371f326_42 x
example : tests check_60eb3371f326_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十七条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_ab603a8d45d2_47 : Rule := ⟨"ab603a8d45d2_47", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_ab603a8d45d2_47 (x : Evidence) :
    review check_ab603a8d45d2_47 x = .follow ↔ supported check_ab603a8d45d2_47 x :=
  supported_iff check_ab603a8d45d2_47 x
example : tests check_ab603a8d45d2_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_436973e351c5_56 : Rule := ⟨"436973e351c5_56", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_436973e351c5_56 (x : Evidence) :
    review check_436973e351c5_56 x = .follow ↔ supported check_436973e351c5_56 x :=
  supported_iff check_436973e351c5_56 x
example : tests check_436973e351c5_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a588f2b4c5d3_47 : Rule := ⟨"a588f2b4c5d3_47", .criminal, "构成犯罪的"⟩
theorem rule_a588f2b4c5d3_47 (x : Evidence) :
    review check_a588f2b4c5d3_47 x = .criminal ↔ supported check_a588f2b4c5d3_47 x :=
  supported_iff check_a588f2b4c5d3_47 x
example : tests check_a588f2b4c5d3_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a588f2b4c5d3_48 : Rule := ⟨"a588f2b4c5d3_48", .criminal, "构成犯罪的"⟩
theorem rule_a588f2b4c5d3_48 (x : Evidence) :
    review check_a588f2b4c5d3_48 x = .criminal ↔ supported check_a588f2b4c5d3_48 x :=
  supported_iff check_a588f2b4c5d3_48 x
example : tests check_a588f2b4c5d3_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a588f2b4c5d3_49 : Rule := ⟨"a588f2b4c5d3_49", .criminal, "构成犯罪的"⟩
theorem rule_a588f2b4c5d3_49 (x : Evidence) :
    review check_a588f2b4c5d3_49 x = .criminal ↔ supported check_a588f2b4c5d3_49 x :=
  supported_iff check_a588f2b4c5d3_49 x
example : tests check_a588f2b4c5d3_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72726385ed4a_37 : Rule := ⟨"72726385ed4a_37", .criminal, "构成犯罪的"⟩
theorem rule_72726385ed4a_37 (x : Evidence) :
    review check_72726385ed4a_37 x = .criminal ↔ supported check_72726385ed4a_37 x :=
  supported_iff check_72726385ed4a_37 x
example : tests check_72726385ed4a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f657c3caf6d_52 : Rule := ⟨"1f657c3caf6d_52", .criminal, "构成犯罪的"⟩
theorem rule_1f657c3caf6d_52 (x : Evidence) :
    review check_1f657c3caf6d_52 x = .criminal ↔ supported check_1f657c3caf6d_52 x :=
  supported_iff check_1f657c3caf6d_52 x
example : tests check_1f657c3caf6d_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第五十一条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_6f4ef5f0be3e_51 : Rule := ⟨"6f4ef5f0be3e_51", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_6f4ef5f0be3e_51 (x : Evidence) :
    review check_6f4ef5f0be3e_51 x = .follow ↔ supported check_6f4ef5f0be3e_51 x :=
  supported_iff check_6f4ef5f0be3e_51 x
example : tests check_6f4ef5f0be3e_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bc1d3a5fdd7_45 : Rule := ⟨"6bc1d3a5fdd7_45", .criminal, "构成犯罪的"⟩
theorem rule_6bc1d3a5fdd7_45 (x : Evidence) :
    review check_6bc1d3a5fdd7_45 x = .criminal ↔ supported check_6bc1d3a5fdd7_45 x :=
  supported_iff check_6bc1d3a5fdd7_45 x
example : tests check_6bc1d3a5fdd7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43035e93b678_49 : Rule := ⟨"43035e93b678_49", .criminal, "构成犯罪的"⟩
theorem rule_43035e93b678_49 (x : Evidence) :
    review check_43035e93b678_49 x = .criminal ↔ supported check_43035e93b678_49 x :=
  supported_iff check_43035e93b678_49 x
example : tests check_43035e93b678_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四十三条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_862d13e5b518_43 : Rule := ⟨"862d13e5b518_43", .judicial, "构成犯罪的"⟩
theorem rule_862d13e5b518_43 (x : Evidence) :
    review check_862d13e5b518_43 x = .judicial ↔ supported check_862d13e5b518_43 x :=
  supported_iff check_862d13e5b518_43 x
example : tests check_862d13e5b518_43 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四十六条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_862d13e5b518_46 : Rule := ⟨"862d13e5b518_46", .judicial, "构成犯罪的"⟩
theorem rule_862d13e5b518_46 (x : Evidence) :
    review check_862d13e5b518_46 x = .judicial ↔ supported check_862d13e5b518_46 x :=
  supported_iff check_862d13e5b518_46 x
example : tests check_862d13e5b518_46 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_20f8718c0a5b_16 : Rule := ⟨"20f8718c0a5b_16", .regulations, "法律、法规另有规定的"⟩
theorem rule_20f8718c0a5b_16 (x : Evidence) :
    review check_20f8718c0a5b_16 x = .follow ↔ supported check_20f8718c0a5b_16 x :=
  supported_iff check_20f8718c0a5b_16 x
example : tests check_20f8718c0a5b_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20f8718c0a5b_67 : Rule := ⟨"20f8718c0a5b_67", .criminal, "构成犯罪的"⟩
theorem rule_20f8718c0a5b_67 (x : Evidence) :
    review check_20f8718c0a5b_67 x = .criminal ↔ supported check_20f8718c0a5b_67 x :=
  supported_iff check_20f8718c0a5b_67 x
example : tests check_20f8718c0a5b_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20f8718c0a5b_68 : Rule := ⟨"20f8718c0a5b_68", .criminal, "构成犯罪的"⟩
theorem rule_20f8718c0a5b_68 (x : Evidence) :
    review check_20f8718c0a5b_68 x = .criminal ↔ supported check_20f8718c0a5b_68 x :=
  supported_iff check_20f8718c0a5b_68 x
example : tests check_20f8718c0a5b_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1ee77ccddae_56 : Rule := ⟨"f1ee77ccddae_56", .criminal, "构成犯罪的"⟩
theorem rule_f1ee77ccddae_56 (x : Evidence) :
    review check_f1ee77ccddae_56 x = .criminal ↔ supported check_f1ee77ccddae_56 x :=
  supported_iff check_f1ee77ccddae_56 x
example : tests check_f1ee77ccddae_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1ee77ccddae_57 : Rule := ⟨"f1ee77ccddae_57", .criminal, "构成犯罪的"⟩
theorem rule_f1ee77ccddae_57 (x : Evidence) :
    review check_f1ee77ccddae_57 x = .criminal ↔ supported check_f1ee77ccddae_57 x :=
  supported_iff check_f1ee77ccddae_57 x
example : tests check_f1ee77ccddae_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1ee77ccddae_58 : Rule := ⟨"f1ee77ccddae_58", .criminal, "构成犯罪的"⟩
theorem rule_f1ee77ccddae_58 (x : Evidence) :
    review check_f1ee77ccddae_58 x = .criminal ↔ supported check_f1ee77ccddae_58 x :=
  supported_iff check_f1ee77ccddae_58 x
example : tests check_f1ee77ccddae_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4f7a9a06d81_45 : Rule := ⟨"f4f7a9a06d81_45", .criminal, "构成犯罪的"⟩
theorem rule_f4f7a9a06d81_45 (x : Evidence) :
    review check_f4f7a9a06d81_45 x = .criminal ↔ supported check_f4f7a9a06d81_45 x :=
  supported_iff check_f4f7a9a06d81_45 x
example : tests check_f4f7a9a06d81_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fce0984abe0_44 : Rule := ⟨"1fce0984abe0_44", .criminal, "构成犯罪的"⟩
theorem rule_1fce0984abe0_44 (x : Evidence) :
    review check_1fce0984abe0_44 x = .criminal ↔ supported check_1fce0984abe0_44 x :=
  supported_iff check_1fce0984abe0_44 x
example : tests check_1fce0984abe0_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dbc7d4e2d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b3e925060c1_38 : Rule := ⟨"1b3e925060c1_38", .criminal, "构成犯罪的"⟩
theorem rule_1b3e925060c1_38 (x : Evidence) :
    review check_1b3e925060c1_38 x = .criminal ↔ supported check_1b3e925060c1_38 x :=
  supported_iff check_1b3e925060c1_38 x
example : tests check_1b3e925060c1_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十三条（节选）　违反本条例的行为，法律、行政法规已有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_c5379a1fe1a7_23 : Rule := ⟨"c5379a1fe1a7_23", .administrative, "违反本条例的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_c5379a1fe1a7_23 (x : Evidence) :
    review check_c5379a1fe1a7_23 x = .follow ↔ supported check_c5379a1fe1a7_23 x :=
  supported_iff check_c5379a1fe1a7_23 x
example : tests check_c5379a1fe1a7_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_c5379a1fe1a7_26 : Rule := ⟨"c5379a1fe1a7_26", .judicial, "构成犯罪的"⟩
theorem rule_c5379a1fe1a7_26 (x : Evidence) :
    review check_c5379a1fe1a7_26 x = .judicial ↔ supported check_c5379a1fe1a7_26 x :=
  supported_iff check_c5379a1fe1a7_26 x
example : tests check_c5379a1fe1a7_26 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_c5379a1fe1a7_27 : Rule := ⟨"c5379a1fe1a7_27", .judicial, "构成犯罪的"⟩
theorem rule_c5379a1fe1a7_27 (x : Evidence) :
    review check_c5379a1fe1a7_27 x = .judicial ↔ supported check_c5379a1fe1a7_27 x :=
  supported_iff check_c5379a1fe1a7_27 x
example : tests check_c5379a1fe1a7_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_068a878dedaa_51 : Rule := ⟨"068a878dedaa_51", .criminal, "构成犯罪的"⟩
theorem rule_068a878dedaa_51 (x : Evidence) :
    review check_068a878dedaa_51 x = .criminal ↔ supported check_068a878dedaa_51 x :=
  supported_iff check_068a878dedaa_51 x
example : tests check_068a878dedaa_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2a8a2e390c8_32 : Rule := ⟨"e2a8a2e390c8_32", .criminal, "构成犯罪的"⟩
theorem rule_e2a8a2e390c8_32 (x : Evidence) :
    review check_e2a8a2e390c8_32 x = .criminal ↔ supported check_e2a8a2e390c8_32 x :=
  supported_iff check_e2a8a2e390c8_32 x
example : tests check_e2a8a2e390c8_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2a8a2e390c8_33 : Rule := ⟨"e2a8a2e390c8_33", .criminal, "构成犯罪的"⟩
theorem rule_e2a8a2e390c8_33 (x : Evidence) :
    review check_e2a8a2e390c8_33 x = .criminal ↔ supported check_e2a8a2e390c8_33 x :=
  supported_iff check_e2a8a2e390c8_33 x
example : tests check_e2a8a2e390c8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2a8a2e390c8_34 : Rule := ⟨"e2a8a2e390c8_34", .criminal, "构成犯罪的"⟩
theorem rule_e2a8a2e390c8_34 (x : Evidence) :
    review check_e2a8a2e390c8_34 x = .criminal ↔ supported check_e2a8a2e390c8_34 x :=
  supported_iff check_e2a8a2e390c8_34 x
example : tests check_e2a8a2e390c8_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_eb0208c26ead_34 : Rule := ⟨"eb0208c26ead_34", .administrative, "违反本条例规定，法律、行政法规有行政处罚规定的"⟩
theorem rule_eb0208c26ead_34 (x : Evidence) :
    review check_eb0208c26ead_34 x = .follow ↔ supported check_eb0208c26ead_34 x :=
  supported_iff check_eb0208c26ead_34 x
example : tests check_eb0208c26ead_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4fdb04e05a8_30 : Rule := ⟨"d4fdb04e05a8_30", .criminal, "构成犯罪的"⟩
theorem rule_d4fdb04e05a8_30 (x : Evidence) :
    review check_d4fdb04e05a8_30 x = .criminal ↔ supported check_d4fdb04e05a8_30 x :=
  supported_iff check_d4fdb04e05a8_30 x
example : tests check_d4fdb04e05a8_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定；
法律行政法规转致
-/
def check_8d472559ef07_36 : Rule := ⟨"8d472559ef07_36", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_8d472559ef07_36 (x : Evidence) :
    review check_8d472559ef07_36 x = .follow ↔ supported check_8d472559ef07_36 x :=
  supported_iff check_8d472559ef07_36 x
example : tests check_8d472559ef07_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fea2cc63fca_38 : Rule := ⟨"8fea2cc63fca_38", .criminal, "构成犯罪的"⟩
theorem rule_8fea2cc63fca_38 (x : Evidence) :
    review check_8fea2cc63fca_38 x = .criminal ↔ supported check_8fea2cc63fca_38 x :=
  supported_iff check_8fea2cc63fca_38 x
example : tests check_8fea2cc63fca_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十九条（节选）　违反本条例的行为，法律、行政法规已有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_11584eabb1f8_69 : Rule := ⟨"11584eabb1f8_69", .administrative, "违反本条例的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_11584eabb1f8_69 (x : Evidence) :
    review check_11584eabb1f8_69 x = .follow ↔ supported check_11584eabb1f8_69 x :=
  supported_iff check_11584eabb1f8_69 x
example : tests check_11584eabb1f8_69 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e49b8e8a7f1_72 : Rule := ⟨"9e49b8e8a7f1_72", .criminal, "构成犯罪的"⟩
theorem rule_9e49b8e8a7f1_72 (x : Evidence) :
    review check_9e49b8e8a7f1_72 x = .criminal ↔ supported check_9e49b8e8a7f1_72 x :=
  supported_iff check_9e49b8e8a7f1_72 x
example : tests check_9e49b8e8a7f1_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c678db679fa1_74 : Rule := ⟨"c678db679fa1_74", .criminal, "构成犯罪的"⟩
theorem rule_c678db679fa1_74 (x : Evidence) :
    review check_c678db679fa1_74 x = .criminal ↔ supported check_c678db679fa1_74 x :=
  supported_iff check_c678db679fa1_74 x
example : tests check_c678db679fa1_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第三十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ee0d4604dfa3_34 : Rule := ⟨"ee0d4604dfa3_34", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_ee0d4604dfa3_34 (x : Evidence) :
    review check_ee0d4604dfa3_34 x = .follow ↔ supported check_ee0d4604dfa3_34 x :=
  supported_iff check_ee0d4604dfa3_34 x
example : tests check_ee0d4604dfa3_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee0d4604dfa3_40 : Rule := ⟨"ee0d4604dfa3_40", .criminal, "构成犯罪的"⟩
theorem rule_ee0d4604dfa3_40 (x : Evidence) :
    review check_ee0d4604dfa3_40 x = .criminal ↔ supported check_ee0d4604dfa3_40 x :=
  supported_iff check_ee0d4604dfa3_40 x
example : tests check_ee0d4604dfa3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95bd2cc527c3_53 : Rule := ⟨"95bd2cc527c3_53", .criminal, "构成犯罪的"⟩
theorem rule_95bd2cc527c3_53 (x : Evidence) :
    review check_95bd2cc527c3_53 x = .criminal ↔ supported check_95bd2cc527c3_53 x :=
  supported_iff check_95bd2cc527c3_53 x
example : tests check_95bd2cc527c3_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第五十八条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0292a1a33743_58 : Rule := ⟨"0292a1a33743_58", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_0292a1a33743_58 (x : Evidence) :
    review check_0292a1a33743_58 x = .follow ↔ supported check_0292a1a33743_58 x :=
  supported_iff check_0292a1a33743_58 x
example : tests check_0292a1a33743_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0292a1a33743_59 : Rule := ⟨"0292a1a33743_59", .criminal, "构成犯罪的"⟩
theorem rule_0292a1a33743_59 (x : Evidence) :
    review check_0292a1a33743_59 x = .criminal ↔ supported check_0292a1a33743_59 x :=
  supported_iff check_0292a1a33743_59 x
example : tests check_0292a1a33743_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0292a1a33743_68 : Rule := ⟨"0292a1a33743_68", .criminal, "构成犯罪的"⟩
theorem rule_0292a1a33743_68 (x : Evidence) :
    review check_0292a1a33743_68 x = .criminal ↔ supported check_0292a1a33743_68 x :=
  supported_iff check_0292a1a33743_68 x
example : tests check_0292a1a33743_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5ad06b48b6d_26 : Rule := ⟨"b5ad06b48b6d_26", .criminal, "构成犯罪的"⟩
theorem rule_b5ad06b48b6d_26 (x : Evidence) :
    review check_b5ad06b48b6d_26 x = .criminal ↔ supported check_b5ad06b48b6d_26 x :=
  supported_iff check_b5ad06b48b6d_26 x
example : tests check_b5ad06b48b6d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c29499afb362_62 : Rule := ⟨"c29499afb362_62", .criminal, "构成犯罪的"⟩
theorem rule_c29499afb362_62 (x : Evidence) :
    review check_c29499afb362_62 x = .criminal ↔ supported check_c29499afb362_62 x :=
  supported_iff check_c29499afb362_62 x
example : tests check_c29499afb362_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第五十七条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_a6386d3bf255_57 : Rule := ⟨"a6386d3bf255_57", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_a6386d3bf255_57 (x : Evidence) :
    review check_a6386d3bf255_57 x = .follow ↔ supported check_a6386d3bf255_57 x :=
  supported_iff check_a6386d3bf255_57 x
example : tests check_a6386d3bf255_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b1bd60fbc4c_58 : Rule := ⟨"1b1bd60fbc4c_58", .criminal, "构成犯罪的"⟩
theorem rule_1b1bd60fbc4c_58 (x : Evidence) :
    review check_1b1bd60fbc4c_58 x = .criminal ↔ supported check_1b1bd60fbc4c_58 x :=
  supported_iff check_1b1bd60fbc4c_58 x
example : tests check_1b1bd60fbc4c_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_298c3d502484_66 : Rule := ⟨"298c3d502484_66", .criminal, "构成犯罪的"⟩
theorem rule_298c3d502484_66 (x : Evidence) :
    review check_298c3d502484_66 x = .criminal ↔ supported check_298c3d502484_66 x :=
  supported_iff check_298c3d502484_66 x
example : tests check_298c3d502484_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_1bdfdbe77caf_50 : Rule := ⟨"1bdfdbe77caf_50", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_1bdfdbe77caf_50 (x : Evidence) :
    review check_1bdfdbe77caf_50 x = .follow ↔ supported check_1bdfdbe77caf_50 x :=
  supported_iff check_1bdfdbe77caf_50 x
example : tests check_1bdfdbe77caf_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1bdfdbe77caf_55 : Rule := ⟨"1bdfdbe77caf_55", .criminal, "构成犯罪的"⟩
theorem rule_1bdfdbe77caf_55 (x : Evidence) :
    review check_1bdfdbe77caf_55 x = .criminal ↔ supported check_1bdfdbe77caf_55 x :=
  supported_iff check_1bdfdbe77caf_55 x
example : tests check_1bdfdbe77caf_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12ea15f0c5c4_53 : Rule := ⟨"12ea15f0c5c4_53", .criminal, "构成犯罪的"⟩
theorem rule_12ea15f0c5c4_53 (x : Evidence) :
    review check_12ea15f0c5c4_53 x = .criminal ↔ supported check_12ea15f0c5c4_53 x :=
  supported_iff check_12ea15f0c5c4_53 x
example : tests check_12ea15f0c5c4_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84aaa05e14de_50 : Rule := ⟨"84aaa05e14de_50", .criminal, "构成犯罪的"⟩
theorem rule_84aaa05e14de_50 (x : Evidence) :
    review check_84aaa05e14de_50 x = .criminal ↔ supported check_84aaa05e14de_50 x :=
  supported_iff check_84aaa05e14de_50 x
example : tests check_84aaa05e14de_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_770b46c47394_58 : Rule := ⟨"770b46c47394_58", .criminal, "构成犯罪的"⟩
theorem rule_770b46c47394_58 (x : Evidence) :
    review check_770b46c47394_58 x = .criminal ↔ supported check_770b46c47394_58 x :=
  supported_iff check_770b46c47394_58 x
example : tests check_770b46c47394_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a11a0060db5d_39 : Rule := ⟨"a11a0060db5d_39", .criminal, "构成犯罪的"⟩
theorem rule_a11a0060db5d_39 (x : Evidence) :
    review check_a11a0060db5d_39 x = .criminal ↔ supported check_a11a0060db5d_39 x :=
  supported_iff check_a11a0060db5d_39 x
example : tests check_a11a0060db5d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5816917c217b_29 : Rule := ⟨"5816917c217b_29", .criminal, "构成犯罪的"⟩
theorem rule_5816917c217b_29 (x : Evidence) :
    review check_5816917c217b_29 x = .criminal ↔ supported check_5816917c217b_29 x :=
  supported_iff check_5816917c217b_29 x
example : tests check_5816917c217b_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_218f6b4eadcd_23 : Rule := ⟨"218f6b4eadcd_23", .criminal, "构成犯罪的"⟩
theorem rule_218f6b4eadcd_23 (x : Evidence) :
    review check_218f6b4eadcd_23 x = .criminal ↔ supported check_218f6b4eadcd_23 x :=
  supported_iff check_218f6b4eadcd_23 x
example : tests check_218f6b4eadcd_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_359a14a5b043_55 : Rule := ⟨"359a14a5b043_55", .criminal, "构成犯罪的"⟩
theorem rule_359a14a5b043_55 (x : Evidence) :
    review check_359a14a5b043_55 x = .criminal ↔ supported check_359a14a5b043_55 x :=
  supported_iff check_359a14a5b043_55 x
example : tests check_359a14a5b043_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdaaecb9f166_26 : Rule := ⟨"bdaaecb9f166_26", .criminal, "构成犯罪的"⟩
theorem rule_bdaaecb9f166_26 (x : Evidence) :
    review check_bdaaecb9f166_26 x = .criminal ↔ supported check_bdaaecb9f166_26 x :=
  supported_iff check_bdaaecb9f166_26 x
example : tests check_bdaaecb9f166_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4ddbfb06af1_23 : Rule := ⟨"b4ddbfb06af1_23", .criminal, "构成犯罪的"⟩
theorem rule_b4ddbfb06af1_23 (x : Evidence) :
    review check_b4ddbfb06af1_23 x = .criminal ↔ supported check_b4ddbfb06af1_23 x :=
  supported_iff check_b4ddbfb06af1_23 x
example : tests check_b4ddbfb06af1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4ddbfb06af1_24 : Rule := ⟨"b4ddbfb06af1_24", .criminal, "构成犯罪的"⟩
theorem rule_b4ddbfb06af1_24 (x : Evidence) :
    review check_b4ddbfb06af1_24 x = .criminal ↔ supported check_b4ddbfb06af1_24 x :=
  supported_iff check_b4ddbfb06af1_24 x
example : tests check_b4ddbfb06af1_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
