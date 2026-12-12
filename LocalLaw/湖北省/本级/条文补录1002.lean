import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4ddbfb06af1_25 : Rule := ⟨"b4ddbfb06af1_25", .criminal, "构成犯罪的"⟩
theorem rule_b4ddbfb06af1_25 (x : Evidence) :
    review check_b4ddbfb06af1_25 x = .criminal ↔ supported check_b4ddbfb06af1_25 x :=
  supported_iff check_b4ddbfb06af1_25 x
example : tests check_b4ddbfb06af1_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bf31ff8f023_41 : Rule := ⟨"0bf31ff8f023_41", .criminal, "构成犯罪的"⟩
theorem rule_0bf31ff8f023_41 (x : Evidence) :
    review check_0bf31ff8f023_41 x = .criminal ↔ supported check_0bf31ff8f023_41 x :=
  supported_iff check_0bf31ff8f023_41 x
example : tests check_0bf31ff8f023_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十六条（节选）　违反本条例的行为，法律、行政法规已有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_a92d71086f35_16 : Rule := ⟨"a92d71086f35_16", .administrative, "违反本条例的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_a92d71086f35_16 (x : Evidence) :
    review check_a92d71086f35_16 x = .follow ↔ supported check_a92d71086f35_16 x :=
  supported_iff check_a92d71086f35_16 x
example : tests check_a92d71086f35_16 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eae75f59858a_40 : Rule := ⟨"eae75f59858a_40", .criminal, "构成犯罪的"⟩
theorem rule_eae75f59858a_40 (x : Evidence) :
    review check_eae75f59858a_40 x = .criminal ↔ supported check_eae75f59858a_40 x :=
  supported_iff check_eae75f59858a_40 x
example : tests check_eae75f59858a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8543bf344ec_37 : Rule := ⟨"f8543bf344ec_37", .criminal, "构成犯罪的"⟩
theorem rule_f8543bf344ec_37 (x : Evidence) :
    review check_f8543bf344ec_37 x = .criminal ↔ supported check_f8543bf344ec_37 x :=
  supported_iff check_f8543bf344ec_37 x
example : tests check_f8543bf344ec_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8543bf344ec_39 : Rule := ⟨"f8543bf344ec_39", .criminal, "构成犯罪的"⟩
theorem rule_f8543bf344ec_39 (x : Evidence) :
    review check_f8543bf344ec_39 x = .criminal ↔ supported check_f8543bf344ec_39 x :=
  supported_iff check_f8543bf344ec_39 x
example : tests check_f8543bf344ec_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_bfd734c6c040_32 : Rule := ⟨"bfd734c6c040_32", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_bfd734c6c040_32 (x : Evidence) :
    review check_bfd734c6c040_32 x = .follow ↔ supported check_bfd734c6c040_32 x :=
  supported_iff check_bfd734c6c040_32 x
example : tests check_bfd734c6c040_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfd734c6c040_37 : Rule := ⟨"bfd734c6c040_37", .criminal, "构成犯罪的"⟩
theorem rule_bfd734c6c040_37 (x : Evidence) :
    review check_bfd734c6c040_37 x = .criminal ↔ supported check_bfd734c6c040_37 x :=
  supported_iff check_bfd734c6c040_37 x
example : tests check_bfd734c6c040_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc94d2a8ca32_38 : Rule := ⟨"bc94d2a8ca32_38", .criminal, "构成犯罪的"⟩
theorem rule_bc94d2a8ca32_38 (x : Evidence) :
    review check_bc94d2a8ca32_38 x = .criminal ↔ supported check_bc94d2a8ca32_38 x :=
  supported_iff check_bc94d2a8ca32_38 x
example : tests check_bc94d2a8ca32_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebb28f10c8a3_41 : Rule := ⟨"ebb28f10c8a3_41", .criminal, "构成犯罪的"⟩
theorem rule_ebb28f10c8a3_41 (x : Evidence) :
    review check_ebb28f10c8a3_41 x = .criminal ↔ supported check_ebb28f10c8a3_41 x :=
  supported_iff check_ebb28f10c8a3_41 x
example : tests check_ebb28f10c8a3_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebb28f10c8a3_42 : Rule := ⟨"ebb28f10c8a3_42", .criminal, "构成犯罪的"⟩
theorem rule_ebb28f10c8a3_42 (x : Evidence) :
    review check_ebb28f10c8a3_42 x = .criminal ↔ supported check_ebb28f10c8a3_42 x :=
  supported_iff check_ebb28f10c8a3_42 x
example : tests check_ebb28f10c8a3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebb28f10c8a3_44 : Rule := ⟨"ebb28f10c8a3_44", .criminal, "构成犯罪的"⟩
theorem rule_ebb28f10c8a3_44 (x : Evidence) :
    review check_ebb28f10c8a3_44 x = .criminal ↔ supported check_ebb28f10c8a3_44 x :=
  supported_iff check_ebb28f10c8a3_44 x
example : tests check_ebb28f10c8a3_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85d358200c7f_45 : Rule := ⟨"85d358200c7f_45", .criminal, "构成犯罪的"⟩
theorem rule_85d358200c7f_45 (x : Evidence) :
    review check_85d358200c7f_45 x = .criminal ↔ supported check_85d358200c7f_45 x :=
  supported_iff check_85d358200c7f_45 x
example : tests check_85d358200c7f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a961b5359b9_31 : Rule := ⟨"3a961b5359b9_31", .criminal, "构成犯罪的"⟩
theorem rule_3a961b5359b9_31 (x : Evidence) :
    review check_3a961b5359b9_31 x = .criminal ↔ supported check_3a961b5359b9_31 x :=
  supported_iff check_3a961b5359b9_31 x
example : tests check_3a961b5359b9_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c95021a4b8fc_44 : Rule := ⟨"c95021a4b8fc_44", .criminal, "构成犯罪的"⟩
theorem rule_c95021a4b8fc_44 (x : Evidence) :
    review check_c95021a4b8fc_44 x = .criminal ↔ supported check_c95021a4b8fc_44 x :=
  supported_iff check_c95021a4b8fc_44 x
example : tests check_c95021a4b8fc_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_419863ec2cee_28 : Rule := ⟨"419863ec2cee_28", .criminal, "构成犯罪的"⟩
theorem rule_419863ec2cee_28 (x : Evidence) :
    review check_419863ec2cee_28 x = .criminal ↔ supported check_419863ec2cee_28 x :=
  supported_iff check_419863ec2cee_28 x
example : tests check_419863ec2cee_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e422418cc69_28 : Rule := ⟨"1e422418cc69_28", .criminal, "构成犯罪的"⟩
theorem rule_1e422418cc69_28 (x : Evidence) :
    review check_1e422418cc69_28 x = .criminal ↔ supported check_1e422418cc69_28 x :=
  supported_iff check_1e422418cc69_28 x
example : tests check_1e422418cc69_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第四十条（节选）　违反本条例的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_6c94a8a8a5c2_40 : Rule := ⟨"6c94a8a8a5c2_40", .administrative, "违反本条例的行为，法律、行政法规有处罚规定的"⟩
theorem rule_6c94a8a8a5c2_40 (x : Evidence) :
    review check_6c94a8a8a5c2_40 x = .follow ↔ supported check_6c94a8a8a5c2_40 x :=
  supported_iff check_6c94a8a8a5c2_40 x
example : tests check_6c94a8a8a5c2_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_2c9507505cfe_50 : Rule := ⟨"2c9507505cfe_50", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_2c9507505cfe_50 (x : Evidence) :
    review check_2c9507505cfe_50 x = .follow ↔ supported check_2c9507505cfe_50 x :=
  supported_iff check_2c9507505cfe_50 x
example : tests check_2c9507505cfe_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de1fa597a792_55 : Rule := ⟨"de1fa597a792_55", .criminal, "构成犯罪的"⟩
theorem rule_de1fa597a792_55 (x : Evidence) :
    review check_de1fa597a792_55 x = .criminal ↔ supported check_de1fa597a792_55 x :=
  supported_iff check_de1fa597a792_55 x
example : tests check_de1fa597a792_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de1fa597a792_56 : Rule := ⟨"de1fa597a792_56", .criminal, "构成犯罪的"⟩
theorem rule_de1fa597a792_56 (x : Evidence) :
    review check_de1fa597a792_56 x = .criminal ↔ supported check_de1fa597a792_56 x :=
  supported_iff check_de1fa597a792_56 x
example : tests check_de1fa597a792_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5dcb054b2bcb_61 : Rule := ⟨"5dcb054b2bcb_61", .criminal, "构成犯罪的"⟩
theorem rule_5dcb054b2bcb_61 (x : Evidence) :
    review check_5dcb054b2bcb_61 x = .criminal ↔ supported check_5dcb054b2bcb_61 x :=
  supported_iff check_5dcb054b2bcb_61 x
example : tests check_5dcb054b2bcb_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第四十四条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_2a344d7569b3_44 : Rule := ⟨"2a344d7569b3_44", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_2a344d7569b3_44 (x : Evidence) :
    review check_2a344d7569b3_44 x = .follow ↔ supported check_2a344d7569b3_44 x :=
  supported_iff check_2a344d7569b3_44 x
example : tests check_2a344d7569b3_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a344d7569b3_49 : Rule := ⟨"2a344d7569b3_49", .criminal, "构成犯罪的"⟩
theorem rule_2a344d7569b3_49 (x : Evidence) :
    review check_2a344d7569b3_49 x = .criminal ↔ supported check_2a344d7569b3_49 x :=
  supported_iff check_2a344d7569b3_49 x
example : tests check_2a344d7569b3_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a344d7569b3_50 : Rule := ⟨"2a344d7569b3_50", .criminal, "构成犯罪的"⟩
theorem rule_2a344d7569b3_50 (x : Evidence) :
    review check_2a344d7569b3_50 x = .criminal ↔ supported check_2a344d7569b3_50 x :=
  supported_iff check_2a344d7569b3_50 x
example : tests check_2a344d7569b3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a22c73038ed0_45 : Rule := ⟨"a22c73038ed0_45", .criminal, "构成犯罪的"⟩
theorem rule_a22c73038ed0_45 (x : Evidence) :
    review check_a22c73038ed0_45 x = .criminal ↔ supported check_a22c73038ed0_45 x :=
  supported_iff check_a22c73038ed0_45 x
example : tests check_a22c73038ed0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a22c73038ed0_46 : Rule := ⟨"a22c73038ed0_46", .criminal, "构成犯罪的"⟩
theorem rule_a22c73038ed0_46 (x : Evidence) :
    review check_a22c73038ed0_46 x = .criminal ↔ supported check_a22c73038ed0_46 x :=
  supported_iff check_a22c73038ed0_46 x
example : tests check_a22c73038ed0_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第二十五条（节选）　对违反本条例的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0be4e1b69f9a_25 : Rule := ⟨"0be4e1b69f9a_25", .administrative, "对违反本条例的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_0be4e1b69f9a_25 (x : Evidence) :
    review check_0be4e1b69f9a_25 x = .follow ↔ supported check_0be4e1b69f9a_25 x :=
  supported_iff check_0be4e1b69f9a_25 x
example : tests check_0be4e1b69f9a_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第五十二条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_2bdfbe7f95fd_52 : Rule := ⟨"2bdfbe7f95fd_52", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_2bdfbe7f95fd_52 (x : Evidence) :
    review check_2bdfbe7f95fd_52 x = .follow ↔ supported check_2bdfbe7f95fd_52 x :=
  supported_iff check_2bdfbe7f95fd_52 x
example : tests check_2bdfbe7f95fd_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_a86c08691218_23 : Rule := ⟨"a86c08691218_23", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_a86c08691218_23 (x : Evidence) :
    review check_a86c08691218_23 x = .follow ↔ supported check_a86c08691218_23 x :=
  supported_iff check_a86c08691218_23 x
example : tests check_a86c08691218_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a86c08691218_29 : Rule := ⟨"a86c08691218_29", .criminal, "构成犯罪的"⟩
theorem rule_a86c08691218_29 (x : Evidence) :
    review check_a86c08691218_29 x = .criminal ↔ supported check_a86c08691218_29 x :=
  supported_iff check_a86c08691218_29 x
example : tests check_a86c08691218_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfc90dae5a2f_58 : Rule := ⟨"cfc90dae5a2f_58", .criminal, "构成犯罪的"⟩
theorem rule_cfc90dae5a2f_58 (x : Evidence) :
    review check_cfc90dae5a2f_58 x = .criminal ↔ supported check_cfc90dae5a2f_58 x :=
  supported_iff check_cfc90dae5a2f_58 x
example : tests check_cfc90dae5a2f_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cfc90dae5a2f_59 : Rule := ⟨"cfc90dae5a2f_59", .criminal, "构成犯罪的"⟩
theorem rule_cfc90dae5a2f_59 (x : Evidence) :
    review check_cfc90dae5a2f_59 x = .criminal ↔ supported check_cfc90dae5a2f_59 x :=
  supported_iff check_cfc90dae5a2f_59 x
example : tests check_cfc90dae5a2f_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb41621a16cb_37 : Rule := ⟨"bb41621a16cb_37", .criminal, "构成犯罪的"⟩
theorem rule_bb41621a16cb_37 (x : Evidence) :
    review check_bb41621a16cb_37 x = .criminal ↔ supported check_bb41621a16cb_37 x :=
  supported_iff check_bb41621a16cb_37 x
example : tests check_bb41621a16cb_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73230c315ebb_72 : Rule := ⟨"73230c315ebb_72", .criminal, "构成犯罪的"⟩
theorem rule_73230c315ebb_72 (x : Evidence) :
    review check_73230c315ebb_72 x = .criminal ↔ supported check_73230c315ebb_72 x :=
  supported_iff check_73230c315ebb_72 x
example : tests check_73230c315ebb_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73230c315ebb_83 : Rule := ⟨"73230c315ebb_83", .criminal, "构成犯罪的"⟩
theorem rule_73230c315ebb_83 (x : Evidence) :
    review check_73230c315ebb_83 x = .criminal ↔ supported check_73230c315ebb_83 x :=
  supported_iff check_73230c315ebb_83 x
example : tests check_73230c315ebb_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_b3ba3e7c2f82_42 : Rule := ⟨"b3ba3e7c2f82_42", .administrative, "违反本条例规定的行为，法律、行政法规有行政处罚规定的"⟩
theorem rule_b3ba3e7c2f82_42 (x : Evidence) :
    review check_b3ba3e7c2f82_42 x = .follow ↔ supported check_b3ba3e7c2f82_42 x :=
  supported_iff check_b3ba3e7c2f82_42 x
example : tests check_b3ba3e7c2f82_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
