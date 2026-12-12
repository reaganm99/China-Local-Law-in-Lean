import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1337f75b0e61_33 : Rule := ⟨"1337f75b0e61_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1337f75b0e61_33 (x : Evidence) :
    review check_1337f75b0e61_33 x = .follow ↔ supported check_1337f75b0e61_33 x :=
  supported_iff check_1337f75b0e61_33 x
example : tests check_1337f75b0e61_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1337f75b0e61_34 : Rule := ⟨"1337f75b0e61_34", .criminal, "构成犯罪的"⟩
theorem rule_1337f75b0e61_34 (x : Evidence) :
    review check_1337f75b0e61_34 x = .criminal ↔ supported check_1337f75b0e61_34 x :=
  supported_iff check_1337f75b0e61_34 x
example : tests check_1337f75b0e61_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1337f75b0e61_35 : Rule := ⟨"1337f75b0e61_35", .criminal, "构成犯罪的"⟩
theorem rule_1337f75b0e61_35 (x : Evidence) :
    review check_1337f75b0e61_35 x = .criminal ↔ supported check_1337f75b0e61_35 x :=
  supported_iff check_1337f75b0e61_35 x
example : tests check_1337f75b0e61_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1337f75b0e61_36 : Rule := ⟨"1337f75b0e61_36", .criminal, "构成犯罪的"⟩
theorem rule_1337f75b0e61_36 (x : Evidence) :
    review check_1337f75b0e61_36 x = .criminal ↔ supported check_1337f75b0e61_36 x :=
  supported_iff check_1337f75b0e61_36 x
example : tests check_1337f75b0e61_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第三十二条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c885bab9d078_32 : Rule := ⟨"c885bab9d078_32", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c885bab9d078_32 (x : Evidence) :
    review check_c885bab9d078_32 x = .follow ↔ supported check_c885bab9d078_32 x :=
  supported_iff check_c885bab9d078_32 x
example : tests check_c885bab9d078_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c885bab9d078_39 : Rule := ⟨"c885bab9d078_39", .criminal, "构成犯罪的"⟩
theorem rule_c885bab9d078_39 (x : Evidence) :
    review check_c885bab9d078_39 x = .criminal ↔ supported check_c885bab9d078_39 x :=
  supported_iff check_c885bab9d078_39 x
example : tests check_c885bab9d078_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第十五条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fb5617368fec_15 : Rule := ⟨"fb5617368fec_15", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fb5617368fec_15 (x : Evidence) :
    review check_fb5617368fec_15 x = .follow ↔ supported check_fb5617368fec_15 x :=
  supported_iff check_fb5617368fec_15 x
example : tests check_fb5617368fec_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb5617368fec_20 : Rule := ⟨"fb5617368fec_20", .criminal, "构成犯罪的"⟩
theorem rule_fb5617368fec_20 (x : Evidence) :
    review check_fb5617368fec_20 x = .criminal ↔ supported check_fb5617368fec_20 x :=
  supported_iff check_fb5617368fec_20 x
example : tests check_fb5617368fec_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d6a08926a99_34 : Rule := ⟨"1d6a08926a99_34", .criminal, "构成犯罪的"⟩
theorem rule_1d6a08926a99_34 (x : Evidence) :
    review check_1d6a08926a99_34 x = .criminal ↔ supported check_1d6a08926a99_34 x :=
  supported_iff check_1d6a08926a99_34 x
example : tests check_1d6a08926a99_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d6a08926a99_35 : Rule := ⟨"1d6a08926a99_35", .criminal, "构成犯罪的"⟩
theorem rule_1d6a08926a99_35 (x : Evidence) :
    review check_1d6a08926a99_35 x = .criminal ↔ supported check_1d6a08926a99_35 x :=
  supported_iff check_1d6a08926a99_35 x
example : tests check_1d6a08926a99_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第三十五条（节选）　违反本办法规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0d5594b6f57e_35 : Rule := ⟨"0d5594b6f57e_35", .regulations, "违反本办法规定，法律、法规已有法律责任规定的"⟩
theorem rule_0d5594b6f57e_35 (x : Evidence) :
    review check_0d5594b6f57e_35 x = .follow ↔ supported check_0d5594b6f57e_35 x :=
  supported_iff check_0d5594b6f57e_35 x
example : tests check_0d5594b6f57e_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d5594b6f57e_39 : Rule := ⟨"0d5594b6f57e_39", .criminal, "构成犯罪的"⟩
theorem rule_0d5594b6f57e_39 (x : Evidence) :
    review check_0d5594b6f57e_39 x = .criminal ↔ supported check_0d5594b6f57e_39 x :=
  supported_iff check_0d5594b6f57e_39 x
example : tests check_0d5594b6f57e_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d5594b6f57e_40 : Rule := ⟨"0d5594b6f57e_40", .criminal, "构成犯罪的"⟩
theorem rule_0d5594b6f57e_40 (x : Evidence) :
    review check_0d5594b6f57e_40 x = .criminal ↔ supported check_0d5594b6f57e_40 x :=
  supported_iff check_0d5594b6f57e_40 x
example : tests check_0d5594b6f57e_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第二十二条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9abaa1212eef_22 : Rule := ⟨"9abaa1212eef_22", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9abaa1212eef_22 (x : Evidence) :
    review check_9abaa1212eef_22 x = .follow ↔ supported check_9abaa1212eef_22 x :=
  supported_iff check_9abaa1212eef_22 x
example : tests check_9abaa1212eef_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9db674fea313_43 : Rule := ⟨"9db674fea313_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9db674fea313_43 (x : Evidence) :
    review check_9db674fea313_43 x = .follow ↔ supported check_9db674fea313_43 x :=
  supported_iff check_9db674fea313_43 x
example : tests check_9db674fea313_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9db674fea313_47 : Rule := ⟨"9db674fea313_47", .criminal, "构成犯罪的"⟩
theorem rule_9db674fea313_47 (x : Evidence) :
    review check_9db674fea313_47 x = .criminal ↔ supported check_9db674fea313_47 x :=
  supported_iff check_9db674fea313_47 x
example : tests check_9db674fea313_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第三十二条（节选）　违反本办法规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2d0f699c5cce_32 : Rule := ⟨"2d0f699c5cce_32", .regulations, "违反本办法规定，法律、法规已有处罚规定的"⟩
theorem rule_2d0f699c5cce_32 (x : Evidence) :
    review check_2d0f699c5cce_32 x = .follow ↔ supported check_2d0f699c5cce_32 x :=
  supported_iff check_2d0f699c5cce_32 x
example : tests check_2d0f699c5cce_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f5323bec3bc2_41 : Rule := ⟨"f5323bec3bc2_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_f5323bec3bc2_41 (x : Evidence) :
    review check_f5323bec3bc2_41 x = .follow ↔ supported check_f5323bec3bc2_41 x :=
  supported_iff check_f5323bec3bc2_41 x
example : tests check_f5323bec3bc2_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2baa7a7ae66_33 : Rule := ⟨"e2baa7a7ae66_33", .criminal, "构成犯罪的"⟩
theorem rule_e2baa7a7ae66_33 (x : Evidence) :
    review check_e2baa7a7ae66_33 x = .criminal ↔ supported check_e2baa7a7ae66_33 x :=
  supported_iff check_e2baa7a7ae66_33 x
example : tests check_e2baa7a7ae66_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2baa7a7ae66_35 : Rule := ⟨"e2baa7a7ae66_35", .criminal, "构成犯罪的"⟩
theorem rule_e2baa7a7ae66_35 (x : Evidence) :
    review check_e2baa7a7ae66_35 x = .criminal ↔ supported check_e2baa7a7ae66_35 x :=
  supported_iff check_e2baa7a7ae66_35 x
example : tests check_e2baa7a7ae66_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2baa7a7ae66_36 : Rule := ⟨"e2baa7a7ae66_36", .criminal, "构成犯罪的"⟩
theorem rule_e2baa7a7ae66_36 (x : Evidence) :
    review check_e2baa7a7ae66_36 x = .criminal ↔ supported check_e2baa7a7ae66_36 x :=
  supported_iff check_e2baa7a7ae66_36 x
example : tests check_e2baa7a7ae66_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbaf48241c89_19 : Rule := ⟨"bbaf48241c89_19", .criminal, "构成犯罪的"⟩
theorem rule_bbaf48241c89_19 (x : Evidence) :
    review check_bbaf48241c89_19 x = .criminal ↔ supported check_bbaf48241c89_19 x :=
  supported_iff check_bbaf48241c89_19 x
example : tests check_bbaf48241c89_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d39b0398f916_31 : Rule := ⟨"d39b0398f916_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d39b0398f916_31 (x : Evidence) :
    review check_d39b0398f916_31 x = .follow ↔ supported check_d39b0398f916_31 x :=
  supported_iff check_d39b0398f916_31 x
example : tests check_d39b0398f916_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d39b0398f916_34 : Rule := ⟨"d39b0398f916_34", .criminal, "构成犯罪的"⟩
theorem rule_d39b0398f916_34 (x : Evidence) :
    review check_d39b0398f916_34 x = .criminal ↔ supported check_d39b0398f916_34 x :=
  supported_iff check_d39b0398f916_34 x
example : tests check_d39b0398f916_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第三十一条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a11bec652210_31 : Rule := ⟨"a11bec652210_31", .regulations, "违反本办法规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a11bec652210_31 (x : Evidence) :
    review check_a11bec652210_31 x = .follow ↔ supported check_a11bec652210_31 x :=
  supported_iff check_a11bec652210_31 x
example : tests check_a11bec652210_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a11bec652210_34 : Rule := ⟨"a11bec652210_34", .criminal, "构成犯罪的"⟩
theorem rule_a11bec652210_34 (x : Evidence) :
    review check_a11bec652210_34 x = .criminal ↔ supported check_a11bec652210_34 x :=
  supported_iff check_a11bec652210_34 x
example : tests check_a11bec652210_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
