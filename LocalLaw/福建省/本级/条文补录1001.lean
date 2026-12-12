import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_2b5ab6ebacc1_12 : Rule := ⟨"2b5ab6ebacc1_12", .judicial, "构成犯罪的"⟩
theorem rule_2b5ab6ebacc1_12 (x : Evidence) :
    review check_2b5ab6ebacc1_12 x = .judicial ↔ supported check_2b5ab6ebacc1_12 x :=
  supported_iff check_2b5ab6ebacc1_12 x
example : tests check_2b5ab6ebacc1_12 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d74f3835b931_42 : Rule := ⟨"d74f3835b931_42", .criminal, "构成犯罪的"⟩
theorem rule_d74f3835b931_42 (x : Evidence) :
    review check_d74f3835b931_42 x = .criminal ↔ supported check_d74f3835b931_42 x :=
  supported_iff check_d74f3835b931_42 x
example : tests check_d74f3835b931_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d74f3835b931_43 : Rule := ⟨"d74f3835b931_43", .criminal, "构成犯罪的"⟩
theorem rule_d74f3835b931_43 (x : Evidence) :
    review check_d74f3835b931_43 x = .criminal ↔ supported check_d74f3835b931_43 x :=
  supported_iff check_d74f3835b931_43 x
example : tests check_d74f3835b931_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a48c0d79d73_29 : Rule := ⟨"1a48c0d79d73_29", .criminal, "构成犯罪的"⟩
theorem rule_1a48c0d79d73_29 (x : Evidence) :
    review check_1a48c0d79d73_29 x = .criminal ↔ supported check_1a48c0d79d73_29 x :=
  supported_iff check_1a48c0d79d73_29 x
example : tests check_1a48c0d79d73_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a48c0d79d73_31 : Rule := ⟨"1a48c0d79d73_31", .criminal, "构成犯罪的"⟩
theorem rule_1a48c0d79d73_31 (x : Evidence) :
    review check_1a48c0d79d73_31 x = .criminal ↔ supported check_1a48c0d79d73_31 x :=
  supported_iff check_1a48c0d79d73_31 x
example : tests check_1a48c0d79d73_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb3d125c8f0f_42 : Rule := ⟨"cb3d125c8f0f_42", .criminal, "构成犯罪的"⟩
theorem rule_cb3d125c8f0f_42 (x : Evidence) :
    review check_cb3d125c8f0f_42 x = .criminal ↔ supported check_cb3d125c8f0f_42 x :=
  supported_iff check_cb3d125c8f0f_42 x
example : tests check_cb3d125c8f0f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08a28d5b3716_68 : Rule := ⟨"08a28d5b3716_68", .criminal, "构成犯罪的"⟩
theorem rule_08a28d5b3716_68 (x : Evidence) :
    review check_08a28d5b3716_68 x = .criminal ↔ supported check_08a28d5b3716_68 x :=
  supported_iff check_08a28d5b3716_68 x
example : tests check_08a28d5b3716_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5182caef76ce_29 : Rule := ⟨"5182caef76ce_29", .criminal, "构成犯罪的"⟩
theorem rule_5182caef76ce_29 (x : Evidence) :
    review check_5182caef76ce_29 x = .criminal ↔ supported check_5182caef76ce_29 x :=
  supported_iff check_5182caef76ce_29 x
example : tests check_5182caef76ce_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88fe87251209_43 : Rule := ⟨"88fe87251209_43", .criminal, "构成犯罪的"⟩
theorem rule_88fe87251209_43 (x : Evidence) :
    review check_88fe87251209_43 x = .criminal ↔ supported check_88fe87251209_43 x :=
  supported_iff check_88fe87251209_43 x
example : tests check_88fe87251209_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_863a85107256_54 : Rule := ⟨"863a85107256_54", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_863a85107256_54 (x : Evidence) :
    review check_863a85107256_54 x = .follow ↔ supported check_863a85107256_54 x :=
  supported_iff check_863a85107256_54 x
example : tests check_863a85107256_54 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a6343aa00a7a_33 : Rule := ⟨"a6343aa00a7a_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a6343aa00a7a_33 (x : Evidence) :
    review check_a6343aa00a7a_33 x = .follow ↔ supported check_a6343aa00a7a_33 x :=
  supported_iff check_a6343aa00a7a_33 x
example : tests check_a6343aa00a7a_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6343aa00a7a_35 : Rule := ⟨"a6343aa00a7a_35", .criminal, "构成犯罪的"⟩
theorem rule_a6343aa00a7a_35 (x : Evidence) :
    review check_a6343aa00a7a_35 x = .criminal ↔ supported check_a6343aa00a7a_35 x :=
  supported_iff check_a6343aa00a7a_35 x
example : tests check_a6343aa00a7a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2dcc2e042df1_39 : Rule := ⟨"2dcc2e042df1_39", .criminal, "构成犯罪的"⟩
theorem rule_2dcc2e042df1_39 (x : Evidence) :
    review check_2dcc2e042df1_39 x = .criminal ↔ supported check_2dcc2e042df1_39 x :=
  supported_iff check_2dcc2e042df1_39 x
example : tests check_2dcc2e042df1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_888be99381b8_26 : Rule := ⟨"888be99381b8_26", .criminal, "构成犯罪的"⟩
theorem rule_888be99381b8_26 (x : Evidence) :
    review check_888be99381b8_26 x = .criminal ↔ supported check_888be99381b8_26 x :=
  supported_iff check_888be99381b8_26 x
example : tests check_888be99381b8_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_cb1dedc137d1_29 : Rule := ⟨"cb1dedc137d1_29", .judicial, "构成犯罪的"⟩
theorem rule_cb1dedc137d1_29 (x : Evidence) :
    review check_cb1dedc137d1_29 x = .judicial ↔ supported check_cb1dedc137d1_29 x :=
  supported_iff check_cb1dedc137d1_29 x
example : tests check_cb1dedc137d1_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第二十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_88be323fca16_22 : Rule := ⟨"88be323fca16_22", .regulations, "法律、法规另有规定的"⟩
theorem rule_88be323fca16_22 (x : Evidence) :
    review check_88be323fca16_22 x = .follow ↔ supported check_88be323fca16_22 x :=
  supported_iff check_88be323fca16_22 x
example : tests check_88be323fca16_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88be323fca16_36 : Rule := ⟨"88be323fca16_36", .criminal, "构成犯罪的"⟩
theorem rule_88be323fca16_36 (x : Evidence) :
    review check_88be323fca16_36 x = .criminal ↔ supported check_88be323fca16_36 x :=
  supported_iff check_88be323fca16_36 x
example : tests check_88be323fca16_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88be323fca16_37 : Rule := ⟨"88be323fca16_37", .criminal, "构成犯罪的"⟩
theorem rule_88be323fca16_37 (x : Evidence) :
    review check_88be323fca16_37 x = .criminal ↔ supported check_88be323fca16_37 x :=
  supported_iff check_88be323fca16_37 x
example : tests check_88be323fca16_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88be323fca16_38 : Rule := ⟨"88be323fca16_38", .criminal, "构成犯罪的"⟩
theorem rule_88be323fca16_38 (x : Evidence) :
    review check_88be323fca16_38 x = .criminal ↔ supported check_88be323fca16_38 x :=
  supported_iff check_88be323fca16_38 x
example : tests check_88be323fca16_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f4d54f4ee91_33 : Rule := ⟨"4f4d54f4ee91_33", .criminal, "构成犯罪的"⟩
theorem rule_4f4d54f4ee91_33 (x : Evidence) :
    review check_4f4d54f4ee91_33 x = .criminal ↔ supported check_4f4d54f4ee91_33 x :=
  supported_iff check_4f4d54f4ee91_33 x
example : tests check_4f4d54f4ee91_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4cd3ec951b68_65 : Rule := ⟨"4cd3ec951b68_65", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4cd3ec951b68_65 (x : Evidence) :
    review check_4cd3ec951b68_65 x = .follow ↔ supported check_4cd3ec951b68_65 x :=
  supported_iff check_4cd3ec951b68_65 x
example : tests check_4cd3ec951b68_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_541ff0189d65_39 : Rule := ⟨"541ff0189d65_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_541ff0189d65_39 (x : Evidence) :
    review check_541ff0189d65_39 x = .follow ↔ supported check_541ff0189d65_39 x :=
  supported_iff check_541ff0189d65_39 x
example : tests check_541ff0189d65_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3a2749317dd_23 : Rule := ⟨"a3a2749317dd_23", .criminal, "构成犯罪的"⟩
theorem rule_a3a2749317dd_23 (x : Evidence) :
    review check_a3a2749317dd_23 x = .criminal ↔ supported check_a3a2749317dd_23 x :=
  supported_iff check_a3a2749317dd_23 x
example : tests check_a3a2749317dd_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_189e56389d61_41 : Rule := ⟨"189e56389d61_41", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_189e56389d61_41 (x : Evidence) :
    review check_189e56389d61_41 x = .follow ↔ supported check_189e56389d61_41 x :=
  supported_iff check_189e56389d61_41 x
example : tests check_189e56389d61_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_189e56389d61_44 : Rule := ⟨"189e56389d61_44", .criminal, "构成犯罪的"⟩
theorem rule_189e56389d61_44 (x : Evidence) :
    review check_189e56389d61_44 x = .criminal ↔ supported check_189e56389d61_44 x :=
  supported_iff check_189e56389d61_44 x
example : tests check_189e56389d61_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3dcf22360fa_35 : Rule := ⟨"f3dcf22360fa_35", .criminal, "构成犯罪的"⟩
theorem rule_f3dcf22360fa_35 (x : Evidence) :
    review check_f3dcf22360fa_35 x = .criminal ↔ supported check_f3dcf22360fa_35 x :=
  supported_iff check_f3dcf22360fa_35 x
example : tests check_f3dcf22360fa_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2f246ebaae2_26 : Rule := ⟨"c2f246ebaae2_26", .criminal, "构成犯罪的"⟩
theorem rule_c2f246ebaae2_26 (x : Evidence) :
    review check_c2f246ebaae2_26 x = .criminal ↔ supported check_c2f246ebaae2_26 x :=
  supported_iff check_c2f246ebaae2_26 x
example : tests check_c2f246ebaae2_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adacbab48a8b_15 : Rule := ⟨"adacbab48a8b_15", .criminal, "构成犯罪的"⟩
theorem rule_adacbab48a8b_15 (x : Evidence) :
    review check_adacbab48a8b_15 x = .criminal ↔ supported check_adacbab48a8b_15 x :=
  supported_iff check_adacbab48a8b_15 x
example : tests check_adacbab48a8b_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5c63d7728e3c_52 : Rule := ⟨"5c63d7728e3c_52", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_5c63d7728e3c_52 (x : Evidence) :
    review check_5c63d7728e3c_52 x = .follow ↔ supported check_5c63d7728e3c_52 x :=
  supported_iff check_5c63d7728e3c_52 x
example : tests check_5c63d7728e3c_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c63d7728e3c_53 : Rule := ⟨"5c63d7728e3c_53", .criminal, "构成犯罪的"⟩
theorem rule_5c63d7728e3c_53 (x : Evidence) :
    review check_5c63d7728e3c_53 x = .criminal ↔ supported check_5c63d7728e3c_53 x :=
  supported_iff check_5c63d7728e3c_53 x
example : tests check_5c63d7728e3c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_21e41f5ac9d3_48 : Rule := ⟨"21e41f5ac9d3_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_21e41f5ac9d3_48 (x : Evidence) :
    review check_21e41f5ac9d3_48 x = .follow ↔ supported check_21e41f5ac9d3_48 x :=
  supported_iff check_21e41f5ac9d3_48 x
example : tests check_21e41f5ac9d3_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21e41f5ac9d3_49 : Rule := ⟨"21e41f5ac9d3_49", .criminal, "构成犯罪的"⟩
theorem rule_21e41f5ac9d3_49 (x : Evidence) :
    review check_21e41f5ac9d3_49 x = .criminal ↔ supported check_21e41f5ac9d3_49 x :=
  supported_iff check_21e41f5ac9d3_49 x
example : tests check_21e41f5ac9d3_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21e41f5ac9d3_50 : Rule := ⟨"21e41f5ac9d3_50", .criminal, "构成犯罪的"⟩
theorem rule_21e41f5ac9d3_50 (x : Evidence) :
    review check_21e41f5ac9d3_50 x = .criminal ↔ supported check_21e41f5ac9d3_50 x :=
  supported_iff check_21e41f5ac9d3_50 x
example : tests check_21e41f5ac9d3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aafcd7199ffd_31 : Rule := ⟨"aafcd7199ffd_31", .criminal, "构成犯罪的"⟩
theorem rule_aafcd7199ffd_31 (x : Evidence) :
    review check_aafcd7199ffd_31 x = .criminal ↔ supported check_aafcd7199ffd_31 x :=
  supported_iff check_aafcd7199ffd_31 x
example : tests check_aafcd7199ffd_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_491f1fac0240_28 : Rule := ⟨"491f1fac0240_28", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_491f1fac0240_28 (x : Evidence) :
    review check_491f1fac0240_28 x = .follow ↔ supported check_491f1fac0240_28 x :=
  supported_iff check_491f1fac0240_28 x
example : tests check_491f1fac0240_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9c95c2d7e41_31 : Rule := ⟨"f9c95c2d7e41_31", .criminal, "构成犯罪的"⟩
theorem rule_f9c95c2d7e41_31 (x : Evidence) :
    review check_f9c95c2d7e41_31 x = .criminal ↔ supported check_f9c95c2d7e41_31 x :=
  supported_iff check_f9c95c2d7e41_31 x
example : tests check_f9c95c2d7e41_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9c95c2d7e41_32 : Rule := ⟨"f9c95c2d7e41_32", .criminal, "构成犯罪的"⟩
theorem rule_f9c95c2d7e41_32 (x : Evidence) :
    review check_f9c95c2d7e41_32 x = .criminal ↔ supported check_f9c95c2d7e41_32 x :=
  supported_iff check_f9c95c2d7e41_32 x
example : tests check_f9c95c2d7e41_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_258f51bbffcd_35 : Rule := ⟨"258f51bbffcd_35", .criminal, "构成犯罪的"⟩
theorem rule_258f51bbffcd_35 (x : Evidence) :
    review check_258f51bbffcd_35 x = .criminal ↔ supported check_258f51bbffcd_35 x :=
  supported_iff check_258f51bbffcd_35 x
example : tests check_258f51bbffcd_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c793095b1b84_29 : Rule := ⟨"c793095b1b84_29", .regulations, "法律、法规另有规定的"⟩
theorem rule_c793095b1b84_29 (x : Evidence) :
    review check_c793095b1b84_29 x = .follow ↔ supported check_c793095b1b84_29 x :=
  supported_iff check_c793095b1b84_29 x
example : tests check_c793095b1b84_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c793095b1b84_30 : Rule := ⟨"c793095b1b84_30", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_c793095b1b84_30 (x : Evidence) :
    review check_c793095b1b84_30 x = .follow ↔ supported check_c793095b1b84_30 x :=
  supported_iff check_c793095b1b84_30 x
example : tests check_c793095b1b84_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c793095b1b84_33 : Rule := ⟨"c793095b1b84_33", .criminal, "构成犯罪的"⟩
theorem rule_c793095b1b84_33 (x : Evidence) :
    review check_c793095b1b84_33 x = .criminal ↔ supported check_c793095b1b84_33 x :=
  supported_iff check_c793095b1b84_33 x
example : tests check_c793095b1b84_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c793095b1b84_34 : Rule := ⟨"c793095b1b84_34", .criminal, "构成犯罪的"⟩
theorem rule_c793095b1b84_34 (x : Evidence) :
    review check_c793095b1b84_34 x = .criminal ↔ supported check_c793095b1b84_34 x :=
  supported_iff check_c793095b1b84_34 x
example : tests check_c793095b1b84_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8884e08eb54_36 : Rule := ⟨"a8884e08eb54_36", .criminal, "构成犯罪的"⟩
theorem rule_a8884e08eb54_36 (x : Evidence) :
    review check_a8884e08eb54_36 x = .criminal ↔ supported check_a8884e08eb54_36 x :=
  supported_iff check_a8884e08eb54_36 x
example : tests check_a8884e08eb54_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b7c73e090ffa_36 : Rule := ⟨"b7c73e090ffa_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b7c73e090ffa_36 (x : Evidence) :
    review check_b7c73e090ffa_36 x = .follow ↔ supported check_b7c73e090ffa_36 x :=
  supported_iff check_b7c73e090ffa_36 x
example : tests check_b7c73e090ffa_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7c73e090ffa_38 : Rule := ⟨"b7c73e090ffa_38", .criminal, "构成犯罪的"⟩
theorem rule_b7c73e090ffa_38 (x : Evidence) :
    review check_b7c73e090ffa_38 x = .criminal ↔ supported check_b7c73e090ffa_38 x :=
  supported_iff check_b7c73e090ffa_38 x
example : tests check_b7c73e090ffa_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6549541c9c36_27 : Rule := ⟨"6549541c9c36_27", .criminal, "构成犯罪的"⟩
theorem rule_6549541c9c36_27 (x : Evidence) :
    review check_6549541c9c36_27 x = .criminal ↔ supported check_6549541c9c36_27 x :=
  supported_iff check_6549541c9c36_27 x
example : tests check_6549541c9c36_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6549541c9c36_28 : Rule := ⟨"6549541c9c36_28", .criminal, "构成犯罪的"⟩
theorem rule_6549541c9c36_28 (x : Evidence) :
    review check_6549541c9c36_28 x = .criminal ↔ supported check_6549541c9c36_28 x :=
  supported_iff check_6549541c9c36_28 x
example : tests check_6549541c9c36_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87beb5c038b7_54 : Rule := ⟨"87beb5c038b7_54", .criminal, "构成犯罪的"⟩
theorem rule_87beb5c038b7_54 (x : Evidence) :
    review check_87beb5c038b7_54 x = .criminal ↔ supported check_87beb5c038b7_54 x :=
  supported_iff check_87beb5c038b7_54 x
example : tests check_87beb5c038b7_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3f50f37c1f6e_27 : Rule := ⟨"3f50f37c1f6e_27", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3f50f37c1f6e_27 (x : Evidence) :
    review check_3f50f37c1f6e_27 x = .follow ↔ supported check_3f50f37c1f6e_27 x :=
  supported_iff check_3f50f37c1f6e_27 x
example : tests check_3f50f37c1f6e_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d97fede34703_44 : Rule := ⟨"d97fede34703_44", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d97fede34703_44 (x : Evidence) :
    review check_d97fede34703_44 x = .follow ↔ supported check_d97fede34703_44 x :=
  supported_iff check_d97fede34703_44 x
example : tests check_d97fede34703_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d97fede34703_48 : Rule := ⟨"d97fede34703_48", .criminal, "构成犯罪的"⟩
theorem rule_d97fede34703_48 (x : Evidence) :
    review check_d97fede34703_48 x = .criminal ↔ supported check_d97fede34703_48 x :=
  supported_iff check_d97fede34703_48 x
example : tests check_d97fede34703_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc1610477d42_17 : Rule := ⟨"bc1610477d42_17", .criminal, "构成犯罪的"⟩
theorem rule_bc1610477d42_17 (x : Evidence) :
    review check_bc1610477d42_17 x = .criminal ↔ supported check_bc1610477d42_17 x :=
  supported_iff check_bc1610477d42_17 x
example : tests check_bc1610477d42_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6ab292aad60d_63 : Rule := ⟨"6ab292aad60d_63", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6ab292aad60d_63 (x : Evidence) :
    review check_6ab292aad60d_63 x = .follow ↔ supported check_6ab292aad60d_63 x :=
  supported_iff check_6ab292aad60d_63 x
example : tests check_6ab292aad60d_63 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3a595e3c30e_54 : Rule := ⟨"d3a595e3c30e_54", .criminal, "构成犯罪的"⟩
theorem rule_d3a595e3c30e_54 (x : Evidence) :
    review check_d3a595e3c30e_54 x = .criminal ↔ supported check_d3a595e3c30e_54 x :=
  supported_iff check_d3a595e3c30e_54 x
example : tests check_d3a595e3c30e_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05f9d2d1a38a_33 : Rule := ⟨"05f9d2d1a38a_33", .criminal, "构成犯罪的"⟩
theorem rule_05f9d2d1a38a_33 (x : Evidence) :
    review check_05f9d2d1a38a_33 x = .criminal ↔ supported check_05f9d2d1a38a_33 x :=
  supported_iff check_05f9d2d1a38a_33 x
example : tests check_05f9d2d1a38a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128013db342b2
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05f9d2d1a38a_34 : Rule := ⟨"05f9d2d1a38a_34", .criminal, "构成犯罪的"⟩
theorem rule_05f9d2d1a38a_34 (x : Evidence) :
    review check_05f9d2d1a38a_34 x = .criminal ↔ supported check_05f9d2d1a38a_34 x :=
  supported_iff check_05f9d2d1a38a_34 x
example : tests check_05f9d2d1a38a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e799d3fb3980_24 : Rule := ⟨"e799d3fb3980_24", .judicial, "构成犯罪的"⟩
theorem rule_e799d3fb3980_24 (x : Evidence) :
    review check_e799d3fb3980_24 x = .judicial ↔ supported check_e799d3fb3980_24 x :=
  supported_iff check_e799d3fb3980_24 x
example : tests check_e799d3fb3980_24 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e799d3fb3980_25 : Rule := ⟨"e799d3fb3980_25", .judicial, "构成犯罪的"⟩
theorem rule_e799d3fb3980_25 (x : Evidence) :
    review check_e799d3fb3980_25 x = .judicial ↔ supported check_e799d3fb3980_25 x :=
  supported_iff check_e799d3fb3980_25 x
example : tests check_e799d3fb3980_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_358088361cfc_26 : Rule := ⟨"358088361cfc_26", .judicial, "构成犯罪的"⟩
theorem rule_358088361cfc_26 (x : Evidence) :
    review check_358088361cfc_26 x = .judicial ↔ supported check_358088361cfc_26 x :=
  supported_iff check_358088361cfc_26 x
example : tests check_358088361cfc_26 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_358088361cfc_29 : Rule := ⟨"358088361cfc_29", .judicial, "构成犯罪的"⟩
theorem rule_358088361cfc_29 (x : Evidence) :
    review check_358088361cfc_29 x = .judicial ↔ supported check_358088361cfc_29 x :=
  supported_iff check_358088361cfc_29 x
example : tests check_358088361cfc_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a6764ba02342_53 : Rule := ⟨"a6764ba02342_53", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a6764ba02342_53 (x : Evidence) :
    review check_a6764ba02342_53 x = .follow ↔ supported check_a6764ba02342_53 x :=
  supported_iff check_a6764ba02342_53 x
example : tests check_a6764ba02342_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6764ba02342_60 : Rule := ⟨"a6764ba02342_60", .criminal, "构成犯罪的"⟩
theorem rule_a6764ba02342_60 (x : Evidence) :
    review check_a6764ba02342_60 x = .criminal ↔ supported check_a6764ba02342_60 x :=
  supported_iff check_a6764ba02342_60 x
example : tests check_a6764ba02342_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6460a94dc013_44 : Rule := ⟨"6460a94dc013_44", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6460a94dc013_44 (x : Evidence) :
    review check_6460a94dc013_44 x = .follow ↔ supported check_6460a94dc013_44 x :=
  supported_iff check_6460a94dc013_44 x
example : tests check_6460a94dc013_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6460a94dc013_48 : Rule := ⟨"6460a94dc013_48", .criminal, "构成犯罪的"⟩
theorem rule_6460a94dc013_48 (x : Evidence) :
    review check_6460a94dc013_48 x = .criminal ↔ supported check_6460a94dc013_48 x :=
  supported_iff check_6460a94dc013_48 x
example : tests check_6460a94dc013_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1559be5bd051_40 : Rule := ⟨"1559be5bd051_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_1559be5bd051_40 (x : Evidence) :
    review check_1559be5bd051_40 x = .follow ↔ supported check_1559be5bd051_40 x :=
  supported_iff check_1559be5bd051_40 x
example : tests check_1559be5bd051_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1559be5bd051_48 : Rule := ⟨"1559be5bd051_48", .criminal, "构成犯罪的"⟩
theorem rule_1559be5bd051_48 (x : Evidence) :
    review check_1559be5bd051_48 x = .criminal ↔ supported check_1559be5bd051_48 x :=
  supported_iff check_1559be5bd051_48 x
example : tests check_1559be5bd051_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0188c5294eeb_69 : Rule := ⟨"0188c5294eeb_69", .criminal, "构成犯罪的"⟩
theorem rule_0188c5294eeb_69 (x : Evidence) :
    review check_0188c5294eeb_69 x = .criminal ↔ supported check_0188c5294eeb_69 x :=
  supported_iff check_0188c5294eeb_69 x
example : tests check_0188c5294eeb_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d29a035b8004_61 : Rule := ⟨"d29a035b8004_61", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d29a035b8004_61 (x : Evidence) :
    review check_d29a035b8004_61 x = .follow ↔ supported check_d29a035b8004_61 x :=
  supported_iff check_d29a035b8004_61 x
example : tests check_d29a035b8004_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d29a035b8004_70 : Rule := ⟨"d29a035b8004_70", .criminal, "构成犯罪的"⟩
theorem rule_d29a035b8004_70 (x : Evidence) :
    review check_d29a035b8004_70 x = .criminal ↔ supported check_d29a035b8004_70 x :=
  supported_iff check_d29a035b8004_70 x
example : tests check_d29a035b8004_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_437065f75dd8_27 : Rule := ⟨"437065f75dd8_27", .judicial, "构成犯罪的"⟩
theorem rule_437065f75dd8_27 (x : Evidence) :
    review check_437065f75dd8_27 x = .judicial ↔ supported check_437065f75dd8_27 x :=
  supported_iff check_437065f75dd8_27 x
example : tests check_437065f75dd8_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_437065f75dd8_28 : Rule := ⟨"437065f75dd8_28", .judicial, "构成犯罪的"⟩
theorem rule_437065f75dd8_28 (x : Evidence) :
    review check_437065f75dd8_28 x = .judicial ↔ supported check_437065f75dd8_28 x :=
  supported_iff check_437065f75dd8_28 x
example : tests check_437065f75dd8_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a67a2579b4a4_30 : Rule := ⟨"a67a2579b4a4_30", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a67a2579b4a4_30 (x : Evidence) :
    review check_a67a2579b4a4_30 x = .follow ↔ supported check_a67a2579b4a4_30 x :=
  supported_iff check_a67a2579b4a4_30 x
example : tests check_a67a2579b4a4_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a67a2579b4a4_32 : Rule := ⟨"a67a2579b4a4_32", .judicial, "构成犯罪的"⟩
theorem rule_a67a2579b4a4_32 (x : Evidence) :
    review check_a67a2579b4a4_32 x = .judicial ↔ supported check_a67a2579b4a4_32 x :=
  supported_iff check_a67a2579b4a4_32 x
example : tests check_a67a2579b4a4_32 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第二十条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_f3cf5c86687a_20 : Rule := ⟨"f3cf5c86687a_20", .criminal, "构成犯罪的"⟩
theorem rule_f3cf5c86687a_20 (x : Evidence) :
    review check_f3cf5c86687a_20 x = .criminal ↔ supported check_f3cf5c86687a_20 x :=
  supported_iff check_f3cf5c86687a_20 x
example : tests check_f3cf5c86687a_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第二十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f3cf5c86687a_21 : Rule := ⟨"f3cf5c86687a_21", .judicial, "构成犯罪的"⟩
theorem rule_f3cf5c86687a_21 (x : Evidence) :
    review check_f3cf5c86687a_21 x = .judicial ↔ supported check_f3cf5c86687a_21 x :=
  supported_iff check_f3cf5c86687a_21 x
example : tests check_f3cf5c86687a_21 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ce545c71258e_36 : Rule := ⟨"ce545c71258e_36", .judicial, "构成犯罪的"⟩
theorem rule_ce545c71258e_36 (x : Evidence) :
    review check_ce545c71258e_36 x = .judicial ↔ supported check_ce545c71258e_36 x :=
  supported_iff check_ce545c71258e_36 x
example : tests check_ce545c71258e_36 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba140424a521_41 : Rule := ⟨"ba140424a521_41", .criminal, "构成犯罪的"⟩
theorem rule_ba140424a521_41 (x : Evidence) :
    review check_ba140424a521_41 x = .criminal ↔ supported check_ba140424a521_41 x :=
  supported_iff check_ba140424a521_41 x
example : tests check_ba140424a521_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba140424a521_44 : Rule := ⟨"ba140424a521_44", .criminal, "构成犯罪的"⟩
theorem rule_ba140424a521_44 (x : Evidence) :
    review check_ba140424a521_44 x = .criminal ↔ supported check_ba140424a521_44 x :=
  supported_iff check_ba140424a521_44 x
example : tests check_ba140424a521_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd5961d96c6d_28 : Rule := ⟨"bd5961d96c6d_28", .criminal, "构成犯罪的"⟩
theorem rule_bd5961d96c6d_28 (x : Evidence) :
    review check_bd5961d96c6d_28 x = .criminal ↔ supported check_bd5961d96c6d_28 x :=
  supported_iff check_bd5961d96c6d_28 x
example : tests check_bd5961d96c6d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd5961d96c6d_29 : Rule := ⟨"bd5961d96c6d_29", .criminal, "构成犯罪的"⟩
theorem rule_bd5961d96c6d_29 (x : Evidence) :
    review check_bd5961d96c6d_29 x = .criminal ↔ supported check_bd5961d96c6d_29 x :=
  supported_iff check_bd5961d96c6d_29 x
example : tests check_bd5961d96c6d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第八十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_451fcd34a361_82 : Rule := ⟨"451fcd34a361_82", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_451fcd34a361_82 (x : Evidence) :
    review check_451fcd34a361_82 x = .follow ↔ supported check_451fcd34a361_82 x :=
  supported_iff check_451fcd34a361_82 x
example : tests check_451fcd34a361_82 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bf2f3cfdc27_37 : Rule := ⟨"0bf2f3cfdc27_37", .criminal, "构成犯罪的"⟩
theorem rule_0bf2f3cfdc27_37 (x : Evidence) :
    review check_0bf2f3cfdc27_37 x = .criminal ↔ supported check_0bf2f3cfdc27_37 x :=
  supported_iff check_0bf2f3cfdc27_37 x
example : tests check_0bf2f3cfdc27_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f8ef197873c_35 : Rule := ⟨"0f8ef197873c_35", .criminal, "构成犯罪的"⟩
theorem rule_0f8ef197873c_35 (x : Evidence) :
    review check_0f8ef197873c_35 x = .criminal ↔ supported check_0f8ef197873c_35 x :=
  supported_iff check_0f8ef197873c_35 x
example : tests check_0f8ef197873c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c1afcf18f76_24 : Rule := ⟨"6c1afcf18f76_24", .criminal, "构成犯罪的"⟩
theorem rule_6c1afcf18f76_24 (x : Evidence) :
    review check_6c1afcf18f76_24 x = .criminal ↔ supported check_6c1afcf18f76_24 x :=
  supported_iff check_6c1afcf18f76_24 x
example : tests check_6c1afcf18f76_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b6067f62677_59 : Rule := ⟨"6b6067f62677_59", .criminal, "构成犯罪的"⟩
theorem rule_6b6067f62677_59 (x : Evidence) :
    review check_6b6067f62677_59 x = .criminal ↔ supported check_6b6067f62677_59 x :=
  supported_iff check_6b6067f62677_59 x
example : tests check_6b6067f62677_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b5496b09eb24_52 : Rule := ⟨"b5496b09eb24_52", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b5496b09eb24_52 (x : Evidence) :
    review check_b5496b09eb24_52 x = .follow ↔ supported check_b5496b09eb24_52 x :=
  supported_iff check_b5496b09eb24_52 x
example : tests check_b5496b09eb24_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5496b09eb24_53 : Rule := ⟨"b5496b09eb24_53", .criminal, "构成犯罪的"⟩
theorem rule_b5496b09eb24_53 (x : Evidence) :
    review check_b5496b09eb24_53 x = .criminal ↔ supported check_b5496b09eb24_53 x :=
  supported_iff check_b5496b09eb24_53 x
example : tests check_b5496b09eb24_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5496b09eb24_54 : Rule := ⟨"b5496b09eb24_54", .criminal, "构成犯罪的"⟩
theorem rule_b5496b09eb24_54 (x : Evidence) :
    review check_b5496b09eb24_54 x = .criminal ↔ supported check_b5496b09eb24_54 x :=
  supported_iff check_b5496b09eb24_54 x
example : tests check_b5496b09eb24_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5496b09eb24_55 : Rule := ⟨"b5496b09eb24_55", .criminal, "构成犯罪的"⟩
theorem rule_b5496b09eb24_55 (x : Evidence) :
    review check_b5496b09eb24_55 x = .criminal ↔ supported check_b5496b09eb24_55 x :=
  supported_iff check_b5496b09eb24_55 x
example : tests check_b5496b09eb24_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5496b09eb24_56 : Rule := ⟨"b5496b09eb24_56", .criminal, "构成犯罪的"⟩
theorem rule_b5496b09eb24_56 (x : Evidence) :
    review check_b5496b09eb24_56 x = .criminal ↔ supported check_b5496b09eb24_56 x :=
  supported_iff check_b5496b09eb24_56 x
example : tests check_b5496b09eb24_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5496b09eb24_57 : Rule := ⟨"b5496b09eb24_57", .criminal, "构成犯罪的"⟩
theorem rule_b5496b09eb24_57 (x : Evidence) :
    review check_b5496b09eb24_57 x = .criminal ↔ supported check_b5496b09eb24_57 x :=
  supported_iff check_b5496b09eb24_57 x
example : tests check_b5496b09eb24_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定；
法律行政法规转致
-/
def check_9fd29a9da5cc_65 : Rule := ⟨"9fd29a9da5cc_65", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9fd29a9da5cc_65 (x : Evidence) :
    review check_9fd29a9da5cc_65 x = .follow ↔ supported check_9fd29a9da5cc_65 x :=
  supported_iff check_9fd29a9da5cc_65 x
example : tests check_9fd29a9da5cc_65 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、行政法规有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ac423f2b220e_57 : Rule := ⟨"ac423f2b220e_57", .administrative, "违反本条例规定的行为，法律、行政法规有法律责任规定的"⟩
theorem rule_ac423f2b220e_57 (x : Evidence) :
    review check_ac423f2b220e_57 x = .follow ↔ supported check_ac423f2b220e_57 x :=
  supported_iff check_ac423f2b220e_57 x
example : tests check_ac423f2b220e_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac423f2b220e_61 : Rule := ⟨"ac423f2b220e_61", .criminal, "构成犯罪的"⟩
theorem rule_ac423f2b220e_61 (x : Evidence) :
    review check_ac423f2b220e_61 x = .criminal ↔ supported check_ac423f2b220e_61 x :=
  supported_iff check_ac423f2b220e_61 x
example : tests check_ac423f2b220e_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第三十一条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f07590512103_31 : Rule := ⟨"f07590512103_31", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f07590512103_31 (x : Evidence) :
    review check_f07590512103_31 x = .follow ↔ supported check_f07590512103_31 x :=
  supported_iff check_f07590512103_31 x
example : tests check_f07590512103_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第五十一条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9a3a72d2880f_51 : Rule := ⟨"9a3a72d2880f_51", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9a3a72d2880f_51 (x : Evidence) :
    review check_9a3a72d2880f_51 x = .follow ↔ supported check_9a3a72d2880f_51 x :=
  supported_iff check_9a3a72d2880f_51 x
example : tests check_9a3a72d2880f_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六十九条（节选）　违反本办法规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bb9819fece5_69 : Rule := ⟨"8bb9819fece5_69", .criminal, "违反本办法规定，构成犯罪的"⟩
theorem rule_8bb9819fece5_69 (x : Evidence) :
    review check_8bb9819fece5_69 x = .criminal ↔ supported check_8bb9819fece5_69 x :=
  supported_iff check_8bb9819fece5_69 x
example : tests check_8bb9819fece5_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十二条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e6a3cf3b0c02_52 : Rule := ⟨"e6a3cf3b0c02_52", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e6a3cf3b0c02_52 (x : Evidence) :
    review check_e6a3cf3b0c02_52 x = .follow ↔ supported check_e6a3cf3b0c02_52 x :=
  supported_iff check_e6a3cf3b0c02_52 x
example : tests check_e6a3cf3b0c02_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e6a3cf3b0c02_54 : Rule := ⟨"e6a3cf3b0c02_54", .criminal, "构成犯罪的"⟩
theorem rule_e6a3cf3b0c02_54 (x : Evidence) :
    review check_e6a3cf3b0c02_54 x = .criminal ↔ supported check_e6a3cf3b0c02_54 x :=
  supported_iff check_e6a3cf3b0c02_54 x
example : tests check_e6a3cf3b0c02_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d876f5b6e0a_31 : Rule := ⟨"1d876f5b6e0a_31", .criminal, "构成犯罪的"⟩
theorem rule_1d876f5b6e0a_31 (x : Evidence) :
    review check_1d876f5b6e0a_31 x = .criminal ↔ supported check_1d876f5b6e0a_31 x :=
  supported_iff check_1d876f5b6e0a_31 x
example : tests check_1d876f5b6e0a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8324ad2d5752_53 : Rule := ⟨"8324ad2d5752_53", .criminal, "构成犯罪的"⟩
theorem rule_8324ad2d5752_53 (x : Evidence) :
    review check_8324ad2d5752_53 x = .criminal ↔ supported check_8324ad2d5752_53 x :=
  supported_iff check_8324ad2d5752_53 x
example : tests check_8324ad2d5752_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8324ad2d5752_54 : Rule := ⟨"8324ad2d5752_54", .criminal, "构成犯罪的"⟩
theorem rule_8324ad2d5752_54 (x : Evidence) :
    review check_8324ad2d5752_54 x = .criminal ↔ supported check_8324ad2d5752_54 x :=
  supported_iff check_8324ad2d5752_54 x
example : tests check_8324ad2d5752_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8324ad2d5752_55 : Rule := ⟨"8324ad2d5752_55", .criminal, "构成犯罪的"⟩
theorem rule_8324ad2d5752_55 (x : Evidence) :
    review check_8324ad2d5752_55 x = .criminal ↔ supported check_8324ad2d5752_55 x :=
  supported_iff check_8324ad2d5752_55 x
example : tests check_8324ad2d5752_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十八条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8324ad2d5752_58 : Rule := ⟨"8324ad2d5752_58", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8324ad2d5752_58 (x : Evidence) :
    review check_8324ad2d5752_58 x = .follow ↔ supported check_8324ad2d5752_58 x :=
  supported_iff check_8324ad2d5752_58 x
example : tests check_8324ad2d5752_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_536d3066d874_37 : Rule := ⟨"536d3066d874_37", .criminal, "构成犯罪的"⟩
theorem rule_536d3066d874_37 (x : Evidence) :
    review check_536d3066d874_37 x = .criminal ↔ supported check_536d3066d874_37 x :=
  supported_iff check_536d3066d874_37 x
example : tests check_536d3066d874_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfc84faa2a5f_61 : Rule := ⟨"cfc84faa2a5f_61", .criminal, "构成犯罪的"⟩
theorem rule_cfc84faa2a5f_61 (x : Evidence) :
    review check_cfc84faa2a5f_61 x = .criminal ↔ supported check_cfc84faa2a5f_61 x :=
  supported_iff check_cfc84faa2a5f_61 x
example : tests check_cfc84faa2a5f_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfc84faa2a5f_77 : Rule := ⟨"cfc84faa2a5f_77", .criminal, "构成犯罪的"⟩
theorem rule_cfc84faa2a5f_77 (x : Evidence) :
    review check_cfc84faa2a5f_77 x = .criminal ↔ supported check_cfc84faa2a5f_77 x :=
  supported_iff check_cfc84faa2a5f_77 x
example : tests check_cfc84faa2a5f_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfc84faa2a5f_80 : Rule := ⟨"cfc84faa2a5f_80", .criminal, "构成犯罪的"⟩
theorem rule_cfc84faa2a5f_80 (x : Evidence) :
    review check_cfc84faa2a5f_80 x = .criminal ↔ supported check_cfc84faa2a5f_80 x :=
  supported_iff check_cfc84faa2a5f_80 x
example : tests check_cfc84faa2a5f_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第三十条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_428e7be28098_30 : Rule := ⟨"428e7be28098_30", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_428e7be28098_30 (x : Evidence) :
    review check_428e7be28098_30 x = .follow ↔ supported check_428e7be28098_30 x :=
  supported_iff check_428e7be28098_30 x
example : tests check_428e7be28098_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规另有法律责任规定的，从其规定。
法律法规转致
-/
def check_a6192947366f_39 : Rule := ⟨"a6192947366f_39", .regulations, "违反本条例规定的行为，法律、法规另有法律责任规定的"⟩
theorem rule_a6192947366f_39 (x : Evidence) :
    review check_a6192947366f_39 x = .follow ↔ supported check_a6192947366f_39 x :=
  supported_iff check_a6192947366f_39 x
example : tests check_a6192947366f_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c6b2fd5b196_31 : Rule := ⟨"1c6b2fd5b196_31", .criminal, "构成犯罪的"⟩
theorem rule_1c6b2fd5b196_31 (x : Evidence) :
    review check_1c6b2fd5b196_31 x = .criminal ↔ supported check_1c6b2fd5b196_31 x :=
  supported_iff check_1c6b2fd5b196_31 x
example : tests check_1c6b2fd5b196_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65c6174df4a3_28 : Rule := ⟨"65c6174df4a3_28", .criminal, "构成犯罪的"⟩
theorem rule_65c6174df4a3_28 (x : Evidence) :
    review check_65c6174df4a3_28 x = .criminal ↔ supported check_65c6174df4a3_28 x :=
  supported_iff check_65c6174df4a3_28 x
example : tests check_65c6174df4a3_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55dd285e32aa_52 : Rule := ⟨"55dd285e32aa_52", .criminal, "构成犯罪的"⟩
theorem rule_55dd285e32aa_52 (x : Evidence) :
    review check_55dd285e32aa_52 x = .criminal ↔ supported check_55dd285e32aa_52 x :=
  supported_iff check_55dd285e32aa_52 x
example : tests check_55dd285e32aa_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_568a48b678f6_22 : Rule := ⟨"568a48b678f6_22", .criminal, "构成犯罪的"⟩
theorem rule_568a48b678f6_22 (x : Evidence) :
    review check_568a48b678f6_22 x = .criminal ↔ supported check_568a48b678f6_22 x :=
  supported_iff check_568a48b678f6_22 x
example : tests check_568a48b678f6_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e9cdd2da3691_2 : Rule := ⟨"e9cdd2da3691_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_e9cdd2da3691_2 (x : Evidence) :
    review check_e9cdd2da3691_2 x = .follow ↔ supported check_e9cdd2da3691_2 x :=
  supported_iff check_e9cdd2da3691_2 x
example : tests check_e9cdd2da3691_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9cdd2da3691_57 : Rule := ⟨"e9cdd2da3691_57", .criminal, "构成犯罪的"⟩
theorem rule_e9cdd2da3691_57 (x : Evidence) :
    review check_e9cdd2da3691_57 x = .criminal ↔ supported check_e9cdd2da3691_57 x :=
  supported_iff check_e9cdd2da3691_57 x
example : tests check_e9cdd2da3691_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39a786f2b6fd_36 : Rule := ⟨"39a786f2b6fd_36", .criminal, "构成犯罪的"⟩
theorem rule_39a786f2b6fd_36 (x : Evidence) :
    review check_39a786f2b6fd_36 x = .criminal ↔ supported check_39a786f2b6fd_36 x :=
  supported_iff check_39a786f2b6fd_36 x
example : tests check_39a786f2b6fd_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6a930fcade2b_41 : Rule := ⟨"6a930fcade2b_41", .administrative, "违反本条例规定的行为，法律、行政法规有法律责任规定的"⟩
theorem rule_6a930fcade2b_41 (x : Evidence) :
    review check_6a930fcade2b_41 x = .follow ↔ supported check_6a930fcade2b_41 x :=
  supported_iff check_6a930fcade2b_41 x
example : tests check_6a930fcade2b_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e6718b0a6d5c_7 : Rule := ⟨"e6718b0a6d5c_7", .regulations, "法律、法规另有规定的"⟩
theorem rule_e6718b0a6d5c_7 (x : Evidence) :
    review check_e6718b0a6d5c_7 x = .follow ↔ supported check_e6718b0a6d5c_7 x :=
  supported_iff check_e6718b0a6d5c_7 x
example : tests check_e6718b0a6d5c_7 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e6718b0a6d5c_10 : Rule := ⟨"e6718b0a6d5c_10", .regulations, "法律、法规另有规定的"⟩
theorem rule_e6718b0a6d5c_10 (x : Evidence) :
    review check_e6718b0a6d5c_10 x = .follow ↔ supported check_e6718b0a6d5c_10 x :=
  supported_iff check_e6718b0a6d5c_10 x
example : tests check_e6718b0a6d5c_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e28281b09d7b_49 : Rule := ⟨"e28281b09d7b_49", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e28281b09d7b_49 (x : Evidence) :
    review check_e28281b09d7b_49 x = .follow ↔ supported check_e28281b09d7b_49 x :=
  supported_iff check_e28281b09d7b_49 x
example : tests check_e28281b09d7b_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e28281b09d7b_51 : Rule := ⟨"e28281b09d7b_51", .criminal, "构成犯罪的"⟩
theorem rule_e28281b09d7b_51 (x : Evidence) :
    review check_e28281b09d7b_51 x = .criminal ↔ supported check_e28281b09d7b_51 x :=
  supported_iff check_e28281b09d7b_51 x
example : tests check_e28281b09d7b_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e28281b09d7b_52 : Rule := ⟨"e28281b09d7b_52", .criminal, "构成犯罪的"⟩
theorem rule_e28281b09d7b_52 (x : Evidence) :
    review check_e28281b09d7b_52 x = .criminal ↔ supported check_e28281b09d7b_52 x :=
  supported_iff check_e28281b09d7b_52 x
example : tests check_e28281b09d7b_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cdcbcab7822_18 : Rule := ⟨"7cdcbcab7822_18", .criminal, "构成犯罪的"⟩
theorem rule_7cdcbcab7822_18 (x : Evidence) :
    review check_7cdcbcab7822_18 x = .criminal ↔ supported check_7cdcbcab7822_18 x :=
  supported_iff check_7cdcbcab7822_18 x
example : tests check_7cdcbcab7822_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0463a945a8f_54 : Rule := ⟨"a0463a945a8f_54", .criminal, "构成犯罪的"⟩
theorem rule_a0463a945a8f_54 (x : Evidence) :
    review check_a0463a945a8f_54 x = .criminal ↔ supported check_a0463a945a8f_54 x :=
  supported_iff check_a0463a945a8f_54 x
example : tests check_a0463a945a8f_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0463a945a8f_57 : Rule := ⟨"a0463a945a8f_57", .criminal, "构成犯罪的"⟩
theorem rule_a0463a945a8f_57 (x : Evidence) :
    review check_a0463a945a8f_57 x = .criminal ↔ supported check_a0463a945a8f_57 x :=
  supported_iff check_a0463a945a8f_57 x
example : tests check_a0463a945a8f_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_50df47bf24e8_66 : Rule := ⟨"50df47bf24e8_66", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_50df47bf24e8_66 (x : Evidence) :
    review check_50df47bf24e8_66 x = .follow ↔ supported check_50df47bf24e8_66 x :=
  supported_iff check_50df47bf24e8_66 x
example : tests check_50df47bf24e8_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e46d7b36361b_26 : Rule := ⟨"e46d7b36361b_26", .criminal, "构成犯罪的"⟩
theorem rule_e46d7b36361b_26 (x : Evidence) :
    review check_e46d7b36361b_26 x = .criminal ↔ supported check_e46d7b36361b_26 x :=
  supported_iff check_e46d7b36361b_26 x
example : tests check_e46d7b36361b_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e46d7b36361b_27 : Rule := ⟨"e46d7b36361b_27", .criminal, "构成犯罪的"⟩
theorem rule_e46d7b36361b_27 (x : Evidence) :
    review check_e46d7b36361b_27 x = .criminal ↔ supported check_e46d7b36361b_27 x :=
  supported_iff check_e46d7b36361b_27 x
example : tests check_e46d7b36361b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_db4030f7699c_67 : Rule := ⟨"db4030f7699c_67", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_db4030f7699c_67 (x : Evidence) :
    review check_db4030f7699c_67 x = .follow ↔ supported check_db4030f7699c_67 x :=
  supported_iff check_db4030f7699c_67 x
example : tests check_db4030f7699c_67 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db4030f7699c_72 : Rule := ⟨"db4030f7699c_72", .criminal, "构成犯罪的"⟩
theorem rule_db4030f7699c_72 (x : Evidence) :
    review check_db4030f7699c_72 x = .criminal ↔ supported check_db4030f7699c_72 x :=
  supported_iff check_db4030f7699c_72 x
example : tests check_db4030f7699c_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a4e5b9f52cc8_43 : Rule := ⟨"a4e5b9f52cc8_43", .criminal, "构成犯罪的"⟩
theorem rule_a4e5b9f52cc8_43 (x : Evidence) :
    review check_a4e5b9f52cc8_43 x = .criminal ↔ supported check_a4e5b9f52cc8_43 x :=
  supported_iff check_a4e5b9f52cc8_43 x
example : tests check_a4e5b9f52cc8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第五十四条（节选）　违反本条例规定，法律、法规已有规定的，从其规定；
法律法规转致
-/
def check_cdf282c000bd_54 : Rule := ⟨"cdf282c000bd_54", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_cdf282c000bd_54 (x : Evidence) :
    review check_cdf282c000bd_54 x = .follow ↔ supported check_cdf282c000bd_54 x :=
  supported_iff check_cdf282c000bd_54 x
example : tests check_cdf282c000bd_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d05489d519a_33 : Rule := ⟨"4d05489d519a_33", .criminal, "构成犯罪的"⟩
theorem rule_4d05489d519a_33 (x : Evidence) :
    review check_4d05489d519a_33 x = .criminal ↔ supported check_4d05489d519a_33 x :=
  supported_iff check_4d05489d519a_33 x
example : tests check_4d05489d519a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d05489d519a_34 : Rule := ⟨"4d05489d519a_34", .criminal, "构成犯罪的"⟩
theorem rule_4d05489d519a_34 (x : Evidence) :
    review check_4d05489d519a_34 x = .criminal ↔ supported check_4d05489d519a_34 x :=
  supported_iff check_4d05489d519a_34 x
example : tests check_4d05489d519a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1c0ba6a5e92_32 : Rule := ⟨"b1c0ba6a5e92_32", .criminal, "构成犯罪的"⟩
theorem rule_b1c0ba6a5e92_32 (x : Evidence) :
    review check_b1c0ba6a5e92_32 x = .criminal ↔ supported check_b1c0ba6a5e92_32 x :=
  supported_iff check_b1c0ba6a5e92_32 x
example : tests check_b1c0ba6a5e92_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1c0ba6a5e92_33 : Rule := ⟨"b1c0ba6a5e92_33", .criminal, "构成犯罪的"⟩
theorem rule_b1c0ba6a5e92_33 (x : Evidence) :
    review check_b1c0ba6a5e92_33 x = .criminal ↔ supported check_b1c0ba6a5e92_33 x :=
  supported_iff check_b1c0ba6a5e92_33 x
example : tests check_b1c0ba6a5e92_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1e500a7f7be_18 : Rule := ⟨"e1e500a7f7be_18", .criminal, "构成犯罪的"⟩
theorem rule_e1e500a7f7be_18 (x : Evidence) :
    review check_e1e500a7f7be_18 x = .criminal ↔ supported check_e1e500a7f7be_18 x :=
  supported_iff check_e1e500a7f7be_18 x
example : tests check_e1e500a7f7be_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7241dc953955_46 : Rule := ⟨"7241dc953955_46", .criminal, "构成犯罪的"⟩
theorem rule_7241dc953955_46 (x : Evidence) :
    review check_7241dc953955_46 x = .criminal ↔ supported check_7241dc953955_46 x :=
  supported_iff check_7241dc953955_46 x
example : tests check_7241dc953955_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bc4ca759e9e_43 : Rule := ⟨"0bc4ca759e9e_43", .criminal, "构成犯罪的"⟩
theorem rule_0bc4ca759e9e_43 (x : Evidence) :
    review check_0bc4ca759e9e_43 x = .criminal ↔ supported check_0bc4ca759e9e_43 x :=
  supported_iff check_0bc4ca759e9e_43 x
example : tests check_0bc4ca759e9e_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
