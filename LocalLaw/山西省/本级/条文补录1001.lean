import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_674456536423_27 : Rule := ⟨"674456536423_27", .criminal, "构成犯罪的"⟩
theorem rule_674456536423_27 (x : Evidence) :
    review check_674456536423_27 x = .criminal ↔ supported check_674456536423_27 x :=
  supported_iff check_674456536423_27 x
example : tests check_674456536423_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_917fbf72c0e2_31 : Rule := ⟨"917fbf72c0e2_31", .criminal, "构成犯罪的"⟩
theorem rule_917fbf72c0e2_31 (x : Evidence) :
    review check_917fbf72c0e2_31 x = .criminal ↔ supported check_917fbf72c0e2_31 x :=
  supported_iff check_917fbf72c0e2_31 x
example : tests check_917fbf72c0e2_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_917fbf72c0e2_33 : Rule := ⟨"917fbf72c0e2_33", .criminal, "构成犯罪的"⟩
theorem rule_917fbf72c0e2_33 (x : Evidence) :
    review check_917fbf72c0e2_33 x = .criminal ↔ supported check_917fbf72c0e2_33 x :=
  supported_iff check_917fbf72c0e2_33 x
example : tests check_917fbf72c0e2_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_917fbf72c0e2_34 : Rule := ⟨"917fbf72c0e2_34", .criminal, "构成犯罪的"⟩
theorem rule_917fbf72c0e2_34 (x : Evidence) :
    review check_917fbf72c0e2_34 x = .criminal ↔ supported check_917fbf72c0e2_34 x :=
  supported_iff check_917fbf72c0e2_34 x
example : tests check_917fbf72c0e2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bcead7c4429f_48 : Rule := ⟨"bcead7c4429f_48", .criminal, "构成犯罪的"⟩
theorem rule_bcead7c4429f_48 (x : Evidence) :
    review check_bcead7c4429f_48 x = .criminal ↔ supported check_bcead7c4429f_48 x :=
  supported_iff check_bcead7c4429f_48 x
example : tests check_bcead7c4429f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_92055c2e7f47_33 : Rule := ⟨"92055c2e7f47_33", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_92055c2e7f47_33 (x : Evidence) :
    review check_92055c2e7f47_33 x = .follow ↔ supported check_92055c2e7f47_33 x :=
  supported_iff check_92055c2e7f47_33 x
example : tests check_92055c2e7f47_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92055c2e7f47_36 : Rule := ⟨"92055c2e7f47_36", .criminal, "构成犯罪的"⟩
theorem rule_92055c2e7f47_36 (x : Evidence) :
    review check_92055c2e7f47_36 x = .criminal ↔ supported check_92055c2e7f47_36 x :=
  supported_iff check_92055c2e7f47_36 x
example : tests check_92055c2e7f47_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_39fb2ca919f5_35 : Rule := ⟨"39fb2ca919f5_35", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_39fb2ca919f5_35 (x : Evidence) :
    review check_39fb2ca919f5_35 x = .follow ↔ supported check_39fb2ca919f5_35 x :=
  supported_iff check_39fb2ca919f5_35 x
example : tests check_39fb2ca919f5_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39fb2ca919f5_37 : Rule := ⟨"39fb2ca919f5_37", .criminal, "构成犯罪的"⟩
theorem rule_39fb2ca919f5_37 (x : Evidence) :
    review check_39fb2ca919f5_37 x = .criminal ↔ supported check_39fb2ca919f5_37 x :=
  supported_iff check_39fb2ca919f5_37 x
example : tests check_39fb2ca919f5_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_996a88de39fe_32 : Rule := ⟨"996a88de39fe_32", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_996a88de39fe_32 (x : Evidence) :
    review check_996a88de39fe_32 x = .follow ↔ supported check_996a88de39fe_32 x :=
  supported_iff check_996a88de39fe_32 x
example : tests check_996a88de39fe_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_996a88de39fe_34 : Rule := ⟨"996a88de39fe_34", .criminal, "构成犯罪的"⟩
theorem rule_996a88de39fe_34 (x : Evidence) :
    review check_996a88de39fe_34 x = .criminal ↔ supported check_996a88de39fe_34 x :=
  supported_iff check_996a88de39fe_34 x
example : tests check_996a88de39fe_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa111cf5f5b2_39 : Rule := ⟨"fa111cf5f5b2_39", .criminal, "构成犯罪的"⟩
theorem rule_fa111cf5f5b2_39 (x : Evidence) :
    review check_fa111cf5f5b2_39 x = .criminal ↔ supported check_fa111cf5f5b2_39 x :=
  supported_iff check_fa111cf5f5b2_39 x
example : tests check_fa111cf5f5b2_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa111cf5f5b2_41 : Rule := ⟨"fa111cf5f5b2_41", .criminal, "构成犯罪的"⟩
theorem rule_fa111cf5f5b2_41 (x : Evidence) :
    review check_fa111cf5f5b2_41 x = .criminal ↔ supported check_fa111cf5f5b2_41 x :=
  supported_iff check_fa111cf5f5b2_41 x
example : tests check_fa111cf5f5b2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_375bd5577111_23 : Rule := ⟨"375bd5577111_23", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_375bd5577111_23 (x : Evidence) :
    review check_375bd5577111_23 x = .follow ↔ supported check_375bd5577111_23 x :=
  supported_iff check_375bd5577111_23 x
example : tests check_375bd5577111_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d01b2bea735_58 : Rule := ⟨"1d01b2bea735_58", .criminal, "构成犯罪的"⟩
theorem rule_1d01b2bea735_58 (x : Evidence) :
    review check_1d01b2bea735_58 x = .criminal ↔ supported check_1d01b2bea735_58 x :=
  supported_iff check_1d01b2bea735_58 x
example : tests check_1d01b2bea735_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_21c924dc56f4_40 : Rule := ⟨"21c924dc56f4_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_21c924dc56f4_40 (x : Evidence) :
    review check_21c924dc56f4_40 x = .follow ↔ supported check_21c924dc56f4_40 x :=
  supported_iff check_21c924dc56f4_40 x
example : tests check_21c924dc56f4_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21c924dc56f4_42 : Rule := ⟨"21c924dc56f4_42", .criminal, "构成犯罪的"⟩
theorem rule_21c924dc56f4_42 (x : Evidence) :
    review check_21c924dc56f4_42 x = .criminal ↔ supported check_21c924dc56f4_42 x :=
  supported_iff check_21c924dc56f4_42 x
example : tests check_21c924dc56f4_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_87760d182a8a_58 : Rule := ⟨"87760d182a8a_58", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_87760d182a8a_58 (x : Evidence) :
    review check_87760d182a8a_58 x = .follow ↔ supported check_87760d182a8a_58 x :=
  supported_iff check_87760d182a8a_58 x
example : tests check_87760d182a8a_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87760d182a8a_59 : Rule := ⟨"87760d182a8a_59", .criminal, "构成犯罪的"⟩
theorem rule_87760d182a8a_59 (x : Evidence) :
    review check_87760d182a8a_59 x = .criminal ↔ supported check_87760d182a8a_59 x :=
  supported_iff check_87760d182a8a_59 x
example : tests check_87760d182a8a_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第四十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e238e6cd1021_43 : Rule := ⟨"e238e6cd1021_43", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_e238e6cd1021_43 (x : Evidence) :
    review check_e238e6cd1021_43 x = .follow ↔ supported check_e238e6cd1021_43 x :=
  supported_iff check_e238e6cd1021_43 x
example : tests check_e238e6cd1021_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e238e6cd1021_53 : Rule := ⟨"e238e6cd1021_53", .criminal, "构成犯罪的"⟩
theorem rule_e238e6cd1021_53 (x : Evidence) :
    review check_e238e6cd1021_53 x = .criminal ↔ supported check_e238e6cd1021_53 x :=
  supported_iff check_e238e6cd1021_53 x
example : tests check_e238e6cd1021_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdba6997c789_36 : Rule := ⟨"fdba6997c789_36", .criminal, "构成犯罪的"⟩
theorem rule_fdba6997c789_36 (x : Evidence) :
    review check_fdba6997c789_36 x = .criminal ↔ supported check_fdba6997c789_36 x :=
  supported_iff check_fdba6997c789_36 x
example : tests check_fdba6997c789_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdba6997c789_38 : Rule := ⟨"fdba6997c789_38", .criminal, "构成犯罪的"⟩
theorem rule_fdba6997c789_38 (x : Evidence) :
    review check_fdba6997c789_38 x = .criminal ↔ supported check_fdba6997c789_38 x :=
  supported_iff check_fdba6997c789_38 x
example : tests check_fdba6997c789_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a060a236c9e1_37 : Rule := ⟨"a060a236c9e1_37", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_a060a236c9e1_37 (x : Evidence) :
    review check_a060a236c9e1_37 x = .follow ↔ supported check_a060a236c9e1_37 x :=
  supported_iff check_a060a236c9e1_37 x
example : tests check_a060a236c9e1_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5116096802ad_47 : Rule := ⟨"5116096802ad_47", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_5116096802ad_47 (x : Evidence) :
    review check_5116096802ad_47 x = .follow ↔ supported check_5116096802ad_47 x :=
  supported_iff check_5116096802ad_47 x
example : tests check_5116096802ad_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5116096802ad_51 : Rule := ⟨"5116096802ad_51", .criminal, "构成犯罪的"⟩
theorem rule_5116096802ad_51 (x : Evidence) :
    review check_5116096802ad_51 x = .criminal ↔ supported check_5116096802ad_51 x :=
  supported_iff check_5116096802ad_51 x
example : tests check_5116096802ad_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_64d1420e8d2b_41 : Rule := ⟨"64d1420e8d2b_41", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_64d1420e8d2b_41 (x : Evidence) :
    review check_64d1420e8d2b_41 x = .follow ↔ supported check_64d1420e8d2b_41 x :=
  supported_iff check_64d1420e8d2b_41 x
example : tests check_64d1420e8d2b_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64d1420e8d2b_43 : Rule := ⟨"64d1420e8d2b_43", .criminal, "构成犯罪的"⟩
theorem rule_64d1420e8d2b_43 (x : Evidence) :
    review check_64d1420e8d2b_43 x = .criminal ↔ supported check_64d1420e8d2b_43 x :=
  supported_iff check_64d1420e8d2b_43 x
example : tests check_64d1420e8d2b_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64d1420e8d2b_44 : Rule := ⟨"64d1420e8d2b_44", .criminal, "构成犯罪的"⟩
theorem rule_64d1420e8d2b_44 (x : Evidence) :
    review check_64d1420e8d2b_44 x = .criminal ↔ supported check_64d1420e8d2b_44 x :=
  supported_iff check_64d1420e8d2b_44 x
example : tests check_64d1420e8d2b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e37694a748cb_34 : Rule := ⟨"e37694a748cb_34", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_e37694a748cb_34 (x : Evidence) :
    review check_e37694a748cb_34 x = .follow ↔ supported check_e37694a748cb_34 x :=
  supported_iff check_e37694a748cb_34 x
example : tests check_e37694a748cb_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e37694a748cb_36 : Rule := ⟨"e37694a748cb_36", .criminal, "构成犯罪的"⟩
theorem rule_e37694a748cb_36 (x : Evidence) :
    review check_e37694a748cb_36 x = .criminal ↔ supported check_e37694a748cb_36 x :=
  supported_iff check_e37694a748cb_36 x
example : tests check_e37694a748cb_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_aa4864d0c08a_26 : Rule := ⟨"aa4864d0c08a_26", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_aa4864d0c08a_26 (x : Evidence) :
    review check_aa4864d0c08a_26 x = .follow ↔ supported check_aa4864d0c08a_26 x :=
  supported_iff check_aa4864d0c08a_26 x
example : tests check_aa4864d0c08a_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9d0126ff3feb_41 : Rule := ⟨"9d0126ff3feb_41", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_9d0126ff3feb_41 (x : Evidence) :
    review check_9d0126ff3feb_41 x = .follow ↔ supported check_9d0126ff3feb_41 x :=
  supported_iff check_9d0126ff3feb_41 x
example : tests check_9d0126ff3feb_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d0126ff3feb_45 : Rule := ⟨"9d0126ff3feb_45", .criminal, "构成犯罪的"⟩
theorem rule_9d0126ff3feb_45 (x : Evidence) :
    review check_9d0126ff3feb_45 x = .criminal ↔ supported check_9d0126ff3feb_45 x :=
  supported_iff check_9d0126ff3feb_45 x
example : tests check_9d0126ff3feb_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9b896986ddf7_40 : Rule := ⟨"9b896986ddf7_40", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_9b896986ddf7_40 (x : Evidence) :
    review check_9b896986ddf7_40 x = .follow ↔ supported check_9b896986ddf7_40 x :=
  supported_iff check_9b896986ddf7_40 x
example : tests check_9b896986ddf7_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b896986ddf7_44 : Rule := ⟨"9b896986ddf7_44", .criminal, "构成犯罪的"⟩
theorem rule_9b896986ddf7_44 (x : Evidence) :
    review check_9b896986ddf7_44 x = .criminal ↔ supported check_9b896986ddf7_44 x :=
  supported_iff check_9b896986ddf7_44 x
example : tests check_9b896986ddf7_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f217ee8a4972_42 : Rule := ⟨"f217ee8a4972_42", .criminal, "构成犯罪的"⟩
theorem rule_f217ee8a4972_42 (x : Evidence) :
    review check_f217ee8a4972_42 x = .criminal ↔ supported check_f217ee8a4972_42 x :=
  supported_iff check_f217ee8a4972_42 x
example : tests check_f217ee8a4972_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_19d203796cb7_50 : Rule := ⟨"19d203796cb7_50", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_19d203796cb7_50 (x : Evidence) :
    review check_19d203796cb7_50 x = .follow ↔ supported check_19d203796cb7_50 x :=
  supported_iff check_19d203796cb7_50 x
example : tests check_19d203796cb7_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a8b22c7b0bf9_19 : Rule := ⟨"a8b22c7b0bf9_19", .criminal, "构成犯罪的"⟩
theorem rule_a8b22c7b0bf9_19 (x : Evidence) :
    review check_a8b22c7b0bf9_19 x = .criminal ↔ supported check_a8b22c7b0bf9_19 x :=
  supported_iff check_a8b22c7b0bf9_19 x
example : tests check_a8b22c7b0bf9_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ea40d7bdc68_26 : Rule := ⟨"2ea40d7bdc68_26", .criminal, "构成犯罪的"⟩
theorem rule_2ea40d7bdc68_26 (x : Evidence) :
    review check_2ea40d7bdc68_26 x = .criminal ↔ supported check_2ea40d7bdc68_26 x :=
  supported_iff check_2ea40d7bdc68_26 x
example : tests check_2ea40d7bdc68_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ea40d7bdc68_27 : Rule := ⟨"2ea40d7bdc68_27", .criminal, "构成犯罪的"⟩
theorem rule_2ea40d7bdc68_27 (x : Evidence) :
    review check_2ea40d7bdc68_27 x = .criminal ↔ supported check_2ea40d7bdc68_27 x :=
  supported_iff check_2ea40d7bdc68_27 x
example : tests check_2ea40d7bdc68_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ea40d7bdc68_28 : Rule := ⟨"2ea40d7bdc68_28", .criminal, "构成犯罪的"⟩
theorem rule_2ea40d7bdc68_28 (x : Evidence) :
    review check_2ea40d7bdc68_28 x = .criminal ↔ supported check_2ea40d7bdc68_28 x :=
  supported_iff check_2ea40d7bdc68_28 x
example : tests check_2ea40d7bdc68_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26b4a3b2de48_43 : Rule := ⟨"26b4a3b2de48_43", .criminal, "构成犯罪的"⟩
theorem rule_26b4a3b2de48_43 (x : Evidence) :
    review check_26b4a3b2de48_43 x = .criminal ↔ supported check_26b4a3b2de48_43 x :=
  supported_iff check_26b4a3b2de48_43 x
example : tests check_26b4a3b2de48_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26b4a3b2de48_44 : Rule := ⟨"26b4a3b2de48_44", .criminal, "构成犯罪的"⟩
theorem rule_26b4a3b2de48_44 (x : Evidence) :
    review check_26b4a3b2de48_44 x = .criminal ↔ supported check_26b4a3b2de48_44 x :=
  supported_iff check_26b4a3b2de48_44 x
example : tests check_26b4a3b2de48_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26b4a3b2de48_46 : Rule := ⟨"26b4a3b2de48_46", .criminal, "构成犯罪的"⟩
theorem rule_26b4a3b2de48_46 (x : Evidence) :
    review check_26b4a3b2de48_46 x = .criminal ↔ supported check_26b4a3b2de48_46 x :=
  supported_iff check_26b4a3b2de48_46 x
example : tests check_26b4a3b2de48_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_eda67111f45a_33 : Rule := ⟨"eda67111f45a_33", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_eda67111f45a_33 (x : Evidence) :
    review check_eda67111f45a_33 x = .follow ↔ supported check_eda67111f45a_33 x :=
  supported_iff check_eda67111f45a_33 x
example : tests check_eda67111f45a_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eda67111f45a_35 : Rule := ⟨"eda67111f45a_35", .criminal, "构成犯罪的"⟩
theorem rule_eda67111f45a_35 (x : Evidence) :
    review check_eda67111f45a_35 x = .criminal ↔ supported check_eda67111f45a_35 x :=
  supported_iff check_eda67111f45a_35 x
example : tests check_eda67111f45a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eda67111f45a_36 : Rule := ⟨"eda67111f45a_36", .criminal, "构成犯罪的"⟩
theorem rule_eda67111f45a_36 (x : Evidence) :
    review check_eda67111f45a_36 x = .criminal ↔ supported check_eda67111f45a_36 x :=
  supported_iff check_eda67111f45a_36 x
example : tests check_eda67111f45a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a3f3f8843a0e_41 : Rule := ⟨"a3f3f8843a0e_41", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_a3f3f8843a0e_41 (x : Evidence) :
    review check_a3f3f8843a0e_41 x = .follow ↔ supported check_a3f3f8843a0e_41 x :=
  supported_iff check_a3f3f8843a0e_41 x
example : tests check_a3f3f8843a0e_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3f3f8843a0e_44 : Rule := ⟨"a3f3f8843a0e_44", .criminal, "构成犯罪的"⟩
theorem rule_a3f3f8843a0e_44 (x : Evidence) :
    review check_a3f3f8843a0e_44 x = .criminal ↔ supported check_a3f3f8843a0e_44 x :=
  supported_iff check_a3f3f8843a0e_44 x
example : tests check_a3f3f8843a0e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc6f32264b6f_25 : Rule := ⟨"cc6f32264b6f_25", .criminal, "构成犯罪的"⟩
theorem rule_cc6f32264b6f_25 (x : Evidence) :
    review check_cc6f32264b6f_25 x = .criminal ↔ supported check_cc6f32264b6f_25 x :=
  supported_iff check_cc6f32264b6f_25 x
example : tests check_cc6f32264b6f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_97375abc40cf_29 : Rule := ⟨"97375abc40cf_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_97375abc40cf_29 (x : Evidence) :
    review check_97375abc40cf_29 x = .follow ↔ supported check_97375abc40cf_29 x :=
  supported_iff check_97375abc40cf_29 x
example : tests check_97375abc40cf_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_87fdbc05e6f0_53 : Rule := ⟨"87fdbc05e6f0_53", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_87fdbc05e6f0_53 (x : Evidence) :
    review check_87fdbc05e6f0_53 x = .follow ↔ supported check_87fdbc05e6f0_53 x :=
  supported_iff check_87fdbc05e6f0_53 x
example : tests check_87fdbc05e6f0_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87fdbc05e6f0_58 : Rule := ⟨"87fdbc05e6f0_58", .criminal, "构成犯罪的"⟩
theorem rule_87fdbc05e6f0_58 (x : Evidence) :
    review check_87fdbc05e6f0_58 x = .criminal ↔ supported check_87fdbc05e6f0_58 x :=
  supported_iff check_87fdbc05e6f0_58 x
example : tests check_87fdbc05e6f0_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6a364033d690_56 : Rule := ⟨"6a364033d690_56", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_6a364033d690_56 (x : Evidence) :
    review check_6a364033d690_56 x = .follow ↔ supported check_6a364033d690_56 x :=
  supported_iff check_6a364033d690_56 x
example : tests check_6a364033d690_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a364033d690_64 : Rule := ⟨"6a364033d690_64", .criminal, "构成犯罪的"⟩
theorem rule_6a364033d690_64 (x : Evidence) :
    review check_6a364033d690_64 x = .criminal ↔ supported check_6a364033d690_64 x :=
  supported_iff check_6a364033d690_64 x
example : tests check_6a364033d690_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a364033d690_65 : Rule := ⟨"6a364033d690_65", .criminal, "构成犯罪的"⟩
theorem rule_6a364033d690_65 (x : Evidence) :
    review check_6a364033d690_65 x = .criminal ↔ supported check_6a364033d690_65 x :=
  supported_iff check_6a364033d690_65 x
example : tests check_6a364033d690_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30a492a1f802_40 : Rule := ⟨"30a492a1f802_40", .criminal, "构成犯罪的"⟩
theorem rule_30a492a1f802_40 (x : Evidence) :
    review check_30a492a1f802_40 x = .criminal ↔ supported check_30a492a1f802_40 x :=
  supported_iff check_30a492a1f802_40 x
example : tests check_30a492a1f802_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4f5332f62436_40 : Rule := ⟨"4f5332f62436_40", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_4f5332f62436_40 (x : Evidence) :
    review check_4f5332f62436_40 x = .follow ↔ supported check_4f5332f62436_40 x :=
  supported_iff check_4f5332f62436_40 x
example : tests check_4f5332f62436_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f5332f62436_41 : Rule := ⟨"4f5332f62436_41", .criminal, "构成犯罪的"⟩
theorem rule_4f5332f62436_41 (x : Evidence) :
    review check_4f5332f62436_41 x = .criminal ↔ supported check_4f5332f62436_41 x :=
  supported_iff check_4f5332f62436_41 x
example : tests check_4f5332f62436_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_830139da6ce9_32 : Rule := ⟨"830139da6ce9_32", .criminal, "构成犯罪的"⟩
theorem rule_830139da6ce9_32 (x : Evidence) :
    review check_830139da6ce9_32 x = .criminal ↔ supported check_830139da6ce9_32 x :=
  supported_iff check_830139da6ce9_32 x
example : tests check_830139da6ce9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_224eedd27f0b_61 : Rule := ⟨"224eedd27f0b_61", .criminal, "构成犯罪的"⟩
theorem rule_224eedd27f0b_61 (x : Evidence) :
    review check_224eedd27f0b_61 x = .criminal ↔ supported check_224eedd27f0b_61 x :=
  supported_iff check_224eedd27f0b_61 x
example : tests check_224eedd27f0b_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dd6d638f74d_28 : Rule := ⟨"3dd6d638f74d_28", .criminal, "构成犯罪的"⟩
theorem rule_3dd6d638f74d_28 (x : Evidence) :
    review check_3dd6d638f74d_28 x = .criminal ↔ supported check_3dd6d638f74d_28 x :=
  supported_iff check_3dd6d638f74d_28 x
example : tests check_3dd6d638f74d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e27fb7a7b4a1_52 : Rule := ⟨"e27fb7a7b4a1_52", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_e27fb7a7b4a1_52 (x : Evidence) :
    review check_e27fb7a7b4a1_52 x = .follow ↔ supported check_e27fb7a7b4a1_52 x :=
  supported_iff check_e27fb7a7b4a1_52 x
example : tests check_e27fb7a7b4a1_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e27fb7a7b4a1_54 : Rule := ⟨"e27fb7a7b4a1_54", .criminal, "构成犯罪的"⟩
theorem rule_e27fb7a7b4a1_54 (x : Evidence) :
    review check_e27fb7a7b4a1_54 x = .criminal ↔ supported check_e27fb7a7b4a1_54 x :=
  supported_iff check_e27fb7a7b4a1_54 x
example : tests check_e27fb7a7b4a1_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e27fb7a7b4a1_55 : Rule := ⟨"e27fb7a7b4a1_55", .criminal, "构成犯罪的"⟩
theorem rule_e27fb7a7b4a1_55 (x : Evidence) :
    review check_e27fb7a7b4a1_55 x = .criminal ↔ supported check_e27fb7a7b4a1_55 x :=
  supported_iff check_e27fb7a7b4a1_55 x
example : tests check_e27fb7a7b4a1_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e27fb7a7b4a1_56 : Rule := ⟨"e27fb7a7b4a1_56", .criminal, "构成犯罪的"⟩
theorem rule_e27fb7a7b4a1_56 (x : Evidence) :
    review check_e27fb7a7b4a1_56 x = .criminal ↔ supported check_e27fb7a7b4a1_56 x :=
  supported_iff check_e27fb7a7b4a1_56 x
example : tests check_e27fb7a7b4a1_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六十七条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_d5ea0dcba52e_67 : Rule := ⟨"d5ea0dcba52e_67", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_d5ea0dcba52e_67 (x : Evidence) :
    review check_d5ea0dcba52e_67 x = .follow ↔ supported check_d5ea0dcba52e_67 x :=
  supported_iff check_d5ea0dcba52e_67 x
example : tests check_d5ea0dcba52e_67 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第七十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d5ea0dcba52e_70 : Rule := ⟨"d5ea0dcba52e_70", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_d5ea0dcba52e_70 (x : Evidence) :
    review check_d5ea0dcba52e_70 x = .follow ↔ supported check_d5ea0dcba52e_70 x :=
  supported_iff check_d5ea0dcba52e_70 x
example : tests check_d5ea0dcba52e_70 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5ea0dcba52e_73 : Rule := ⟨"d5ea0dcba52e_73", .criminal, "构成犯罪的"⟩
theorem rule_d5ea0dcba52e_73 (x : Evidence) :
    review check_d5ea0dcba52e_73 x = .criminal ↔ supported check_d5ea0dcba52e_73 x :=
  supported_iff check_d5ea0dcba52e_73 x
example : tests check_d5ea0dcba52e_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第三十三条（节选）　违反本办法规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_fee73ff7866d_33 : Rule := ⟨"fee73ff7866d_33", .administrative, "违反本办法规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_fee73ff7866d_33 (x : Evidence) :
    review check_fee73ff7866d_33 x = .follow ↔ supported check_fee73ff7866d_33 x :=
  supported_iff check_fee73ff7866d_33 x
example : tests check_fee73ff7866d_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fee73ff7866d_34 : Rule := ⟨"fee73ff7866d_34", .criminal, "构成犯罪的"⟩
theorem rule_fee73ff7866d_34 (x : Evidence) :
    review check_fee73ff7866d_34 x = .criminal ↔ supported check_fee73ff7866d_34 x :=
  supported_iff check_fee73ff7866d_34 x
example : tests check_fee73ff7866d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fee73ff7866d_35 : Rule := ⟨"fee73ff7866d_35", .criminal, "构成犯罪的"⟩
theorem rule_fee73ff7866d_35 (x : Evidence) :
    review check_fee73ff7866d_35 x = .criminal ↔ supported check_fee73ff7866d_35 x :=
  supported_iff check_fee73ff7866d_35 x
example : tests check_fee73ff7866d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fee73ff7866d_36 : Rule := ⟨"fee73ff7866d_36", .criminal, "构成犯罪的"⟩
theorem rule_fee73ff7866d_36 (x : Evidence) :
    review check_fee73ff7866d_36 x = .criminal ↔ supported check_fee73ff7866d_36 x :=
  supported_iff check_fee73ff7866d_36 x
example : tests check_fee73ff7866d_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3ed34ecc74f_53 : Rule := ⟨"c3ed34ecc74f_53", .criminal, "构成犯罪的"⟩
theorem rule_c3ed34ecc74f_53 (x : Evidence) :
    review check_c3ed34ecc74f_53 x = .criminal ↔ supported check_c3ed34ecc74f_53 x :=
  supported_iff check_c3ed34ecc74f_53 x
example : tests check_c3ed34ecc74f_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fac3b17b4d69_63 : Rule := ⟨"fac3b17b4d69_63", .criminal, "构成犯罪的"⟩
theorem rule_fac3b17b4d69_63 (x : Evidence) :
    review check_fac3b17b4d69_63 x = .criminal ↔ supported check_fac3b17b4d69_63 x :=
  supported_iff check_fac3b17b4d69_63 x
example : tests check_fac3b17b4d69_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四十六条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d71271ee31c6_46 : Rule := ⟨"d71271ee31c6_46", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d71271ee31c6_46 (x : Evidence) :
    review check_d71271ee31c6_46 x = .follow ↔ supported check_d71271ee31c6_46 x :=
  supported_iff check_d71271ee31c6_46 x
example : tests check_d71271ee31c6_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5926530a6f55_38 : Rule := ⟨"5926530a6f55_38", .criminal, "构成犯罪的"⟩
theorem rule_5926530a6f55_38 (x : Evidence) :
    review check_5926530a6f55_38 x = .criminal ↔ supported check_5926530a6f55_38 x :=
  supported_iff check_5926530a6f55_38 x
example : tests check_5926530a6f55_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aece02b685da_37 : Rule := ⟨"aece02b685da_37", .criminal, "构成犯罪的"⟩
theorem rule_aece02b685da_37 (x : Evidence) :
    review check_aece02b685da_37 x = .criminal ↔ supported check_aece02b685da_37 x :=
  supported_iff check_aece02b685da_37 x
example : tests check_aece02b685da_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三十四条（节选）　违反本办法规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_d9f667b498b0_34 : Rule := ⟨"d9f667b498b0_34", .judicial, "违反本办法规定，构成犯罪的"⟩
theorem rule_d9f667b498b0_34 (x : Evidence) :
    review check_d9f667b498b0_34 x = .judicial ↔ supported check_d9f667b498b0_34 x :=
  supported_iff check_d9f667b498b0_34 x
example : tests check_d9f667b498b0_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ca0daf1bf8e_34 : Rule := ⟨"0ca0daf1bf8e_34", .criminal, "构成犯罪的"⟩
theorem rule_0ca0daf1bf8e_34 (x : Evidence) :
    review check_0ca0daf1bf8e_34 x = .criminal ↔ supported check_0ca0daf1bf8e_34 x :=
  supported_iff check_0ca0daf1bf8e_34 x
example : tests check_0ca0daf1bf8e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ca0daf1bf8e_36 : Rule := ⟨"0ca0daf1bf8e_36", .criminal, "构成犯罪的"⟩
theorem rule_0ca0daf1bf8e_36 (x : Evidence) :
    review check_0ca0daf1bf8e_36 x = .criminal ↔ supported check_0ca0daf1bf8e_36 x :=
  supported_iff check_0ca0daf1bf8e_36 x
example : tests check_0ca0daf1bf8e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81c2dab4fc19_24 : Rule := ⟨"81c2dab4fc19_24", .criminal, "构成犯罪的"⟩
theorem rule_81c2dab4fc19_24 (x : Evidence) :
    review check_81c2dab4fc19_24 x = .criminal ↔ supported check_81c2dab4fc19_24 x :=
  supported_iff check_81c2dab4fc19_24 x
example : tests check_81c2dab4fc19_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2398f0b83a2f_45 : Rule := ⟨"2398f0b83a2f_45", .criminal, "构成犯罪的"⟩
theorem rule_2398f0b83a2f_45 (x : Evidence) :
    review check_2398f0b83a2f_45 x = .criminal ↔ supported check_2398f0b83a2f_45 x :=
  supported_iff check_2398f0b83a2f_45 x
example : tests check_2398f0b83a2f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第四十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5b7b12dccc7e_44 : Rule := ⟨"5b7b12dccc7e_44", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_5b7b12dccc7e_44 (x : Evidence) :
    review check_5b7b12dccc7e_44 x = .follow ↔ supported check_5b7b12dccc7e_44 x :=
  supported_iff check_5b7b12dccc7e_44 x
example : tests check_5b7b12dccc7e_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b7b12dccc7e_49 : Rule := ⟨"5b7b12dccc7e_49", .criminal, "构成犯罪的"⟩
theorem rule_5b7b12dccc7e_49 (x : Evidence) :
    review check_5b7b12dccc7e_49 x = .criminal ↔ supported check_5b7b12dccc7e_49 x :=
  supported_iff check_5b7b12dccc7e_49 x
example : tests check_5b7b12dccc7e_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第四十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b7b396a2af4b_44 : Rule := ⟨"b7b396a2af4b_44", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_b7b396a2af4b_44 (x : Evidence) :
    review check_b7b396a2af4b_44 x = .follow ↔ supported check_b7b396a2af4b_44 x :=
  supported_iff check_b7b396a2af4b_44 x
example : tests check_b7b396a2af4b_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7b396a2af4b_47 : Rule := ⟨"b7b396a2af4b_47", .criminal, "构成犯罪的"⟩
theorem rule_b7b396a2af4b_47 (x : Evidence) :
    review check_b7b396a2af4b_47 x = .criminal ↔ supported check_b7b396a2af4b_47 x :=
  supported_iff check_b7b396a2af4b_47 x
example : tests check_b7b396a2af4b_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b38087747f40_42 : Rule := ⟨"b38087747f40_42", .criminal, "构成犯罪的"⟩
theorem rule_b38087747f40_42 (x : Evidence) :
    review check_b38087747f40_42 x = .criminal ↔ supported check_b38087747f40_42 x :=
  supported_iff check_b38087747f40_42 x
example : tests check_b38087747f40_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b38087747f40_45 : Rule := ⟨"b38087747f40_45", .criminal, "构成犯罪的"⟩
theorem rule_b38087747f40_45 (x : Evidence) :
    review check_b38087747f40_45 x = .criminal ↔ supported check_b38087747f40_45 x :=
  supported_iff check_b38087747f40_45 x
example : tests check_b38087747f40_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b38087747f40_47 : Rule := ⟨"b38087747f40_47", .criminal, "构成犯罪的"⟩
theorem rule_b38087747f40_47 (x : Evidence) :
    review check_b38087747f40_47 x = .criminal ↔ supported check_b38087747f40_47 x :=
  supported_iff check_b38087747f40_47 x
example : tests check_b38087747f40_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_638e27c35494_38 : Rule := ⟨"638e27c35494_38", .criminal, "构成犯罪的"⟩
theorem rule_638e27c35494_38 (x : Evidence) :
    review check_638e27c35494_38 x = .criminal ↔ supported check_638e27c35494_38 x :=
  supported_iff check_638e27c35494_38 x
example : tests check_638e27c35494_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_638e27c35494_39 : Rule := ⟨"638e27c35494_39", .criminal, "构成犯罪的"⟩
theorem rule_638e27c35494_39 (x : Evidence) :
    review check_638e27c35494_39 x = .criminal ↔ supported check_638e27c35494_39 x :=
  supported_iff check_638e27c35494_39 x
example : tests check_638e27c35494_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce976d69f611_37 : Rule := ⟨"ce976d69f611_37", .criminal, "构成犯罪的"⟩
theorem rule_ce976d69f611_37 (x : Evidence) :
    review check_ce976d69f611_37 x = .criminal ↔ supported check_ce976d69f611_37 x :=
  supported_iff check_ce976d69f611_37 x
example : tests check_ce976d69f611_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a825328a09d5_31 : Rule := ⟨"a825328a09d5_31", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_a825328a09d5_31 (x : Evidence) :
    review check_a825328a09d5_31 x = .follow ↔ supported check_a825328a09d5_31 x :=
  supported_iff check_a825328a09d5_31 x
example : tests check_a825328a09d5_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a825328a09d5_32 : Rule := ⟨"a825328a09d5_32", .criminal, "构成犯罪的"⟩
theorem rule_a825328a09d5_32 (x : Evidence) :
    review check_a825328a09d5_32 x = .criminal ↔ supported check_a825328a09d5_32 x :=
  supported_iff check_a825328a09d5_32 x
example : tests check_a825328a09d5_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dd7ebcc7278_34 : Rule := ⟨"6dd7ebcc7278_34", .criminal, "构成犯罪的"⟩
theorem rule_6dd7ebcc7278_34 (x : Evidence) :
    review check_6dd7ebcc7278_34 x = .criminal ↔ supported check_6dd7ebcc7278_34 x :=
  supported_iff check_6dd7ebcc7278_34 x
example : tests check_6dd7ebcc7278_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dd7ebcc7278_36 : Rule := ⟨"6dd7ebcc7278_36", .criminal, "构成犯罪的"⟩
theorem rule_6dd7ebcc7278_36 (x : Evidence) :
    review check_6dd7ebcc7278_36 x = .criminal ↔ supported check_6dd7ebcc7278_36 x :=
  supported_iff check_6dd7ebcc7278_36 x
example : tests check_6dd7ebcc7278_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27bb3d4d71c2_28 : Rule := ⟨"27bb3d4d71c2_28", .criminal, "构成犯罪的"⟩
theorem rule_27bb3d4d71c2_28 (x : Evidence) :
    review check_27bb3d4d71c2_28 x = .criminal ↔ supported check_27bb3d4d71c2_28 x :=
  supported_iff check_27bb3d4d71c2_28 x
example : tests check_27bb3d4d71c2_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b8ccdbd0218a_57 : Rule := ⟨"b8ccdbd0218a_57", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_b8ccdbd0218a_57 (x : Evidence) :
    review check_b8ccdbd0218a_57 x = .follow ↔ supported check_b8ccdbd0218a_57 x :=
  supported_iff check_b8ccdbd0218a_57 x
example : tests check_b8ccdbd0218a_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8ccdbd0218a_58 : Rule := ⟨"b8ccdbd0218a_58", .criminal, "构成犯罪的"⟩
theorem rule_b8ccdbd0218a_58 (x : Evidence) :
    review check_b8ccdbd0218a_58 x = .criminal ↔ supported check_b8ccdbd0218a_58 x :=
  supported_iff check_b8ccdbd0218a_58 x
example : tests check_b8ccdbd0218a_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8ccdbd0218a_61 : Rule := ⟨"b8ccdbd0218a_61", .criminal, "构成犯罪的"⟩
theorem rule_b8ccdbd0218a_61 (x : Evidence) :
    review check_b8ccdbd0218a_61 x = .criminal ↔ supported check_b8ccdbd0218a_61 x :=
  supported_iff check_b8ccdbd0218a_61 x
example : tests check_b8ccdbd0218a_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第六十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1eefdaebe9d_61 : Rule := ⟨"d1eefdaebe9d_61", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_d1eefdaebe9d_61 (x : Evidence) :
    review check_d1eefdaebe9d_61 x = .criminal ↔ supported check_d1eefdaebe9d_61 x :=
  supported_iff check_d1eefdaebe9d_61 x
example : tests check_d1eefdaebe9d_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_86d81edf253f_37 : Rule := ⟨"86d81edf253f_37", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_86d81edf253f_37 (x : Evidence) :
    review check_86d81edf253f_37 x = .follow ↔ supported check_86d81edf253f_37 x :=
  supported_iff check_86d81edf253f_37 x
example : tests check_86d81edf253f_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86d81edf253f_40 : Rule := ⟨"86d81edf253f_40", .criminal, "构成犯罪的"⟩
theorem rule_86d81edf253f_40 (x : Evidence) :
    review check_86d81edf253f_40 x = .criminal ↔ supported check_86d81edf253f_40 x :=
  supported_iff check_86d81edf253f_40 x
example : tests check_86d81edf253f_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_cb49d8ffcad8_59 : Rule := ⟨"cb49d8ffcad8_59", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_cb49d8ffcad8_59 (x : Evidence) :
    review check_cb49d8ffcad8_59 x = .follow ↔ supported check_cb49d8ffcad8_59 x :=
  supported_iff check_cb49d8ffcad8_59 x
example : tests check_cb49d8ffcad8_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb49d8ffcad8_61 : Rule := ⟨"cb49d8ffcad8_61", .criminal, "构成犯罪的"⟩
theorem rule_cb49d8ffcad8_61 (x : Evidence) :
    review check_cb49d8ffcad8_61 x = .criminal ↔ supported check_cb49d8ffcad8_61 x :=
  supported_iff check_cb49d8ffcad8_61 x
example : tests check_cb49d8ffcad8_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f43aa8b1966_43 : Rule := ⟨"4f43aa8b1966_43", .criminal, "构成犯罪的"⟩
theorem rule_4f43aa8b1966_43 (x : Evidence) :
    review check_4f43aa8b1966_43 x = .criminal ↔ supported check_4f43aa8b1966_43 x :=
  supported_iff check_4f43aa8b1966_43 x
example : tests check_4f43aa8b1966_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_53ed42c2849c_41 : Rule := ⟨"53ed42c2849c_41", .administrative, "违反本条例规定的行为，法律、行政法规有法律责任规定的"⟩
theorem rule_53ed42c2849c_41 (x : Evidence) :
    review check_53ed42c2849c_41 x = .follow ↔ supported check_53ed42c2849c_41 x :=
  supported_iff check_53ed42c2849c_41 x
example : tests check_53ed42c2849c_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53ed42c2849c_43 : Rule := ⟨"53ed42c2849c_43", .criminal, "构成犯罪的"⟩
theorem rule_53ed42c2849c_43 (x : Evidence) :
    review check_53ed42c2849c_43 x = .criminal ↔ supported check_53ed42c2849c_43 x :=
  supported_iff check_53ed42c2849c_43 x
example : tests check_53ed42c2849c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_41982529919a_35 : Rule := ⟨"41982529919a_35", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_41982529919a_35 (x : Evidence) :
    review check_41982529919a_35 x = .follow ↔ supported check_41982529919a_35 x :=
  supported_iff check_41982529919a_35 x
example : tests check_41982529919a_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41982529919a_37 : Rule := ⟨"41982529919a_37", .criminal, "构成犯罪的"⟩
theorem rule_41982529919a_37 (x : Evidence) :
    review check_41982529919a_37 x = .criminal ↔ supported check_41982529919a_37 x :=
  supported_iff check_41982529919a_37 x
example : tests check_41982529919a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11f5a6be7026_41 : Rule := ⟨"11f5a6be7026_41", .criminal, "构成犯罪的"⟩
theorem rule_11f5a6be7026_41 (x : Evidence) :
    review check_11f5a6be7026_41 x = .criminal ↔ supported check_11f5a6be7026_41 x :=
  supported_iff check_11f5a6be7026_41 x
example : tests check_11f5a6be7026_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第四十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f5bc3fadea96_47 : Rule := ⟨"f5bc3fadea96_47", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_f5bc3fadea96_47 (x : Evidence) :
    review check_f5bc3fadea96_47 x = .follow ↔ supported check_f5bc3fadea96_47 x :=
  supported_iff check_f5bc3fadea96_47 x
example : tests check_f5bc3fadea96_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5bc3fadea96_49 : Rule := ⟨"f5bc3fadea96_49", .criminal, "构成犯罪的"⟩
theorem rule_f5bc3fadea96_49 (x : Evidence) :
    review check_f5bc3fadea96_49 x = .criminal ↔ supported check_f5bc3fadea96_49 x :=
  supported_iff check_f5bc3fadea96_49 x
example : tests check_f5bc3fadea96_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5bc3fadea96_50 : Rule := ⟨"f5bc3fadea96_50", .criminal, "构成犯罪的"⟩
theorem rule_f5bc3fadea96_50 (x : Evidence) :
    review check_f5bc3fadea96_50 x = .criminal ↔ supported check_f5bc3fadea96_50 x :=
  supported_iff check_f5bc3fadea96_50 x
example : tests check_f5bc3fadea96_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01531b6967f5_25 : Rule := ⟨"01531b6967f5_25", .criminal, "构成犯罪的"⟩
theorem rule_01531b6967f5_25 (x : Evidence) :
    review check_01531b6967f5_25 x = .criminal ↔ supported check_01531b6967f5_25 x :=
  supported_iff check_01531b6967f5_25 x
example : tests check_01531b6967f5_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3de1d05ccfc0_32 : Rule := ⟨"3de1d05ccfc0_32", .criminal, "构成犯罪的"⟩
theorem rule_3de1d05ccfc0_32 (x : Evidence) :
    review check_3de1d05ccfc0_32 x = .criminal ↔ supported check_3de1d05ccfc0_32 x :=
  supported_iff check_3de1d05ccfc0_32 x
example : tests check_3de1d05ccfc0_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_13905b1b4cad_55 : Rule := ⟨"13905b1b4cad_55", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_13905b1b4cad_55 (x : Evidence) :
    review check_13905b1b4cad_55 x = .follow ↔ supported check_13905b1b4cad_55 x :=
  supported_iff check_13905b1b4cad_55 x
example : tests check_13905b1b4cad_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13905b1b4cad_58 : Rule := ⟨"13905b1b4cad_58", .criminal, "构成犯罪的"⟩
theorem rule_13905b1b4cad_58 (x : Evidence) :
    review check_13905b1b4cad_58 x = .criminal ↔ supported check_13905b1b4cad_58 x :=
  supported_iff check_13905b1b4cad_58 x
example : tests check_13905b1b4cad_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5fd285067b00_31 : Rule := ⟨"5fd285067b00_31", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_5fd285067b00_31 (x : Evidence) :
    review check_5fd285067b00_31 x = .follow ↔ supported check_5fd285067b00_31 x :=
  supported_iff check_5fd285067b00_31 x
example : tests check_5fd285067b00_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5fd285067b00_36 : Rule := ⟨"5fd285067b00_36", .criminal, "构成犯罪的"⟩
theorem rule_5fd285067b00_36 (x : Evidence) :
    review check_5fd285067b00_36 x = .criminal ↔ supported check_5fd285067b00_36 x :=
  supported_iff check_5fd285067b00_36 x
example : tests check_5fd285067b00_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_24e5e4512db4_30 : Rule := ⟨"24e5e4512db4_30", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_24e5e4512db4_30 (x : Evidence) :
    review check_24e5e4512db4_30 x = .follow ↔ supported check_24e5e4512db4_30 x :=
  supported_iff check_24e5e4512db4_30 x
example : tests check_24e5e4512db4_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24e5e4512db4_33 : Rule := ⟨"24e5e4512db4_33", .criminal, "构成犯罪的"⟩
theorem rule_24e5e4512db4_33 (x : Evidence) :
    review check_24e5e4512db4_33 x = .criminal ↔ supported check_24e5e4512db4_33 x :=
  supported_iff check_24e5e4512db4_33 x
example : tests check_24e5e4512db4_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5b0efa5aada2_39 : Rule := ⟨"5b0efa5aada2_39", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_5b0efa5aada2_39 (x : Evidence) :
    review check_5b0efa5aada2_39 x = .follow ↔ supported check_5b0efa5aada2_39 x :=
  supported_iff check_5b0efa5aada2_39 x
example : tests check_5b0efa5aada2_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b0efa5aada2_41 : Rule := ⟨"5b0efa5aada2_41", .criminal, "构成犯罪的"⟩
theorem rule_5b0efa5aada2_41 (x : Evidence) :
    review check_5b0efa5aada2_41 x = .criminal ↔ supported check_5b0efa5aada2_41 x :=
  supported_iff check_5b0efa5aada2_41 x
example : tests check_5b0efa5aada2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1e40c6ff9d63_42 : Rule := ⟨"1e40c6ff9d63_42", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_1e40c6ff9d63_42 (x : Evidence) :
    review check_1e40c6ff9d63_42 x = .follow ↔ supported check_1e40c6ff9d63_42 x :=
  supported_iff check_1e40c6ff9d63_42 x
example : tests check_1e40c6ff9d63_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e40c6ff9d63_44 : Rule := ⟨"1e40c6ff9d63_44", .criminal, "构成犯罪的"⟩
theorem rule_1e40c6ff9d63_44 (x : Evidence) :
    review check_1e40c6ff9d63_44 x = .criminal ↔ supported check_1e40c6ff9d63_44 x :=
  supported_iff check_1e40c6ff9d63_44 x
example : tests check_1e40c6ff9d63_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e40c6ff9d63_45 : Rule := ⟨"1e40c6ff9d63_45", .criminal, "构成犯罪的"⟩
theorem rule_1e40c6ff9d63_45 (x : Evidence) :
    review check_1e40c6ff9d63_45 x = .criminal ↔ supported check_1e40c6ff9d63_45 x :=
  supported_iff check_1e40c6ff9d63_45 x
example : tests check_1e40c6ff9d63_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_926a84e4ae54_58 : Rule := ⟨"926a84e4ae54_58", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_926a84e4ae54_58 (x : Evidence) :
    review check_926a84e4ae54_58 x = .follow ↔ supported check_926a84e4ae54_58 x :=
  supported_iff check_926a84e4ae54_58 x
example : tests check_926a84e4ae54_58 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_926a84e4ae54_63 : Rule := ⟨"926a84e4ae54_63", .criminal, "构成犯罪的"⟩
theorem rule_926a84e4ae54_63 (x : Evidence) :
    review check_926a84e4ae54_63 x = .criminal ↔ supported check_926a84e4ae54_63 x :=
  supported_iff check_926a84e4ae54_63 x
example : tests check_926a84e4ae54_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7d93b769f2d4_29 : Rule := ⟨"7d93b769f2d4_29", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_7d93b769f2d4_29 (x : Evidence) :
    review check_7d93b769f2d4_29 x = .follow ↔ supported check_7d93b769f2d4_29 x :=
  supported_iff check_7d93b769f2d4_29 x
example : tests check_7d93b769f2d4_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d93b769f2d4_31 : Rule := ⟨"7d93b769f2d4_31", .criminal, "构成犯罪的"⟩
theorem rule_7d93b769f2d4_31 (x : Evidence) :
    review check_7d93b769f2d4_31 x = .criminal ↔ supported check_7d93b769f2d4_31 x :=
  supported_iff check_7d93b769f2d4_31 x
example : tests check_7d93b769f2d4_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_fc7b5e9e58a3_35 : Rule := ⟨"fc7b5e9e58a3_35", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_fc7b5e9e58a3_35 (x : Evidence) :
    review check_fc7b5e9e58a3_35 x = .follow ↔ supported check_fc7b5e9e58a3_35 x :=
  supported_iff check_fc7b5e9e58a3_35 x
example : tests check_fc7b5e9e58a3_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc7b5e9e58a3_38 : Rule := ⟨"fc7b5e9e58a3_38", .criminal, "构成犯罪的"⟩
theorem rule_fc7b5e9e58a3_38 (x : Evidence) :
    review check_fc7b5e9e58a3_38 x = .criminal ↔ supported check_fc7b5e9e58a3_38 x :=
  supported_iff check_fc7b5e9e58a3_38 x
example : tests check_fc7b5e9e58a3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0606e41092f9_28 : Rule := ⟨"0606e41092f9_28", .criminal, "构成犯罪的"⟩
theorem rule_0606e41092f9_28 (x : Evidence) :
    review check_0606e41092f9_28 x = .criminal ↔ supported check_0606e41092f9_28 x :=
  supported_iff check_0606e41092f9_28 x
example : tests check_0606e41092f9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第四十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4af4c06e380b_49 : Rule := ⟨"4af4c06e380b_49", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_4af4c06e380b_49 (x : Evidence) :
    review check_4af4c06e380b_49 x = .follow ↔ supported check_4af4c06e380b_49 x :=
  supported_iff check_4af4c06e380b_49 x
example : tests check_4af4c06e380b_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4af4c06e380b_56 : Rule := ⟨"4af4c06e380b_56", .criminal, "构成犯罪的"⟩
theorem rule_4af4c06e380b_56 (x : Evidence) :
    review check_4af4c06e380b_56 x = .criminal ↔ supported check_4af4c06e380b_56 x :=
  supported_iff check_4af4c06e380b_56 x
example : tests check_4af4c06e380b_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第六十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_17b1f4937134_66 : Rule := ⟨"17b1f4937134_66", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_17b1f4937134_66 (x : Evidence) :
    review check_17b1f4937134_66 x = .follow ↔ supported check_17b1f4937134_66 x :=
  supported_iff check_17b1f4937134_66 x
example : tests check_17b1f4937134_66 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17b1f4937134_72 : Rule := ⟨"17b1f4937134_72", .criminal, "构成犯罪的"⟩
theorem rule_17b1f4937134_72 (x : Evidence) :
    review check_17b1f4937134_72 x = .criminal ↔ supported check_17b1f4937134_72 x :=
  supported_iff check_17b1f4937134_72 x
example : tests check_17b1f4937134_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
