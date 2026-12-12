import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ef7065c37e97_37 : Rule := ⟨"ef7065c37e97_37", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_ef7065c37e97_37 (x : Evidence) :
    review check_ef7065c37e97_37 x = .follow ↔ supported check_ef7065c37e97_37 x :=
  supported_iff check_ef7065c37e97_37 x
example : tests check_ef7065c37e97_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f56bef3f9b7c_40 : Rule := ⟨"f56bef3f9b7c_40", .criminal, "构成犯罪的"⟩
theorem rule_f56bef3f9b7c_40 (x : Evidence) :
    review check_f56bef3f9b7c_40 x = .criminal ↔ supported check_f56bef3f9b7c_40 x :=
  supported_iff check_f56bef3f9b7c_40 x
example : tests check_f56bef3f9b7c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f56bef3f9b7c_42 : Rule := ⟨"f56bef3f9b7c_42", .criminal, "构成犯罪的"⟩
theorem rule_f56bef3f9b7c_42 (x : Evidence) :
    review check_f56bef3f9b7c_42 x = .criminal ↔ supported check_f56bef3f9b7c_42 x :=
  supported_iff check_f56bef3f9b7c_42 x
example : tests check_f56bef3f9b7c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f56bef3f9b7c_43 : Rule := ⟨"f56bef3f9b7c_43", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_f56bef3f9b7c_43 (x : Evidence) :
    review check_f56bef3f9b7c_43 x = .follow ↔ supported check_f56bef3f9b7c_43 x :=
  supported_iff check_f56bef3f9b7c_43 x
example : tests check_f56bef3f9b7c_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第三十二条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c7aa218003b2_32 : Rule := ⟨"c7aa218003b2_32", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_c7aa218003b2_32 (x : Evidence) :
    review check_c7aa218003b2_32 x = .follow ↔ supported check_c7aa218003b2_32 x :=
  supported_iff check_c7aa218003b2_32 x
example : tests check_c7aa218003b2_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7aa218003b2_35 : Rule := ⟨"c7aa218003b2_35", .criminal, "构成犯罪的"⟩
theorem rule_c7aa218003b2_35 (x : Evidence) :
    review check_c7aa218003b2_35 x = .criminal ↔ supported check_c7aa218003b2_35 x :=
  supported_iff check_c7aa218003b2_35 x
example : tests check_c7aa218003b2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_878f8b2750ab_38 : Rule := ⟨"878f8b2750ab_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_878f8b2750ab_38 (x : Evidence) :
    review check_878f8b2750ab_38 x = .follow ↔ supported check_878f8b2750ab_38 x :=
  supported_iff check_878f8b2750ab_38 x
example : tests check_878f8b2750ab_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_878f8b2750ab_42 : Rule := ⟨"878f8b2750ab_42", .criminal, "构成犯罪的"⟩
theorem rule_878f8b2750ab_42 (x : Evidence) :
    review check_878f8b2750ab_42 x = .criminal ↔ supported check_878f8b2750ab_42 x :=
  supported_iff check_878f8b2750ab_42 x
example : tests check_878f8b2750ab_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_37343e54f7f2_34 : Rule := ⟨"37343e54f7f2_34", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_37343e54f7f2_34 (x : Evidence) :
    review check_37343e54f7f2_34 x = .follow ↔ supported check_37343e54f7f2_34 x :=
  supported_iff check_37343e54f7f2_34 x
example : tests check_37343e54f7f2_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37343e54f7f2_36 : Rule := ⟨"37343e54f7f2_36", .criminal, "构成犯罪的"⟩
theorem rule_37343e54f7f2_36 (x : Evidence) :
    review check_37343e54f7f2_36 x = .criminal ↔ supported check_37343e54f7f2_36 x :=
  supported_iff check_37343e54f7f2_36 x
example : tests check_37343e54f7f2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dc728825f41d_43 : Rule := ⟨"dc728825f41d_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_dc728825f41d_43 (x : Evidence) :
    review check_dc728825f41d_43 x = .follow ↔ supported check_dc728825f41d_43 x :=
  supported_iff check_dc728825f41d_43 x
example : tests check_dc728825f41d_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc728825f41d_46 : Rule := ⟨"dc728825f41d_46", .criminal, "构成犯罪的"⟩
theorem rule_dc728825f41d_46 (x : Evidence) :
    review check_dc728825f41d_46 x = .criminal ↔ supported check_dc728825f41d_46 x :=
  supported_iff check_dc728825f41d_46 x
example : tests check_dc728825f41d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e96b4b3ef705_37 : Rule := ⟨"e96b4b3ef705_37", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_e96b4b3ef705_37 (x : Evidence) :
    review check_e96b4b3ef705_37 x = .follow ↔ supported check_e96b4b3ef705_37 x :=
  supported_iff check_e96b4b3ef705_37 x
example : tests check_e96b4b3ef705_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e96b4b3ef705_49 : Rule := ⟨"e96b4b3ef705_49", .criminal, "构成犯罪的"⟩
theorem rule_e96b4b3ef705_49 (x : Evidence) :
    review check_e96b4b3ef705_49 x = .criminal ↔ supported check_e96b4b3ef705_49 x :=
  supported_iff check_e96b4b3ef705_49 x
example : tests check_e96b4b3ef705_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_667813961dc9_29 : Rule := ⟨"667813961dc9_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_667813961dc9_29 (x : Evidence) :
    review check_667813961dc9_29 x = .follow ↔ supported check_667813961dc9_29 x :=
  supported_iff check_667813961dc9_29 x
example : tests check_667813961dc9_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_667813961dc9_32 : Rule := ⟨"667813961dc9_32", .criminal, "构成犯罪的"⟩
theorem rule_667813961dc9_32 (x : Evidence) :
    review check_667813961dc9_32 x = .criminal ↔ supported check_667813961dc9_32 x :=
  supported_iff check_667813961dc9_32 x
example : tests check_667813961dc9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_413eaeab29a8_33 : Rule := ⟨"413eaeab29a8_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_413eaeab29a8_33 (x : Evidence) :
    review check_413eaeab29a8_33 x = .follow ↔ supported check_413eaeab29a8_33 x :=
  supported_iff check_413eaeab29a8_33 x
example : tests check_413eaeab29a8_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_946462194ae8_27 : Rule := ⟨"946462194ae8_27", .criminal, "构成犯罪的"⟩
theorem rule_946462194ae8_27 (x : Evidence) :
    review check_946462194ae8_27 x = .criminal ↔ supported check_946462194ae8_27 x :=
  supported_iff check_946462194ae8_27 x
example : tests check_946462194ae8_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_946462194ae8_28 : Rule := ⟨"946462194ae8_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_946462194ae8_28 (x : Evidence) :
    review check_946462194ae8_28 x = .follow ↔ supported check_946462194ae8_28 x :=
  supported_iff check_946462194ae8_28 x
example : tests check_946462194ae8_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ea33ca1693db_33 : Rule := ⟨"ea33ca1693db_33", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_ea33ca1693db_33 (x : Evidence) :
    review check_ea33ca1693db_33 x = .follow ↔ supported check_ea33ca1693db_33 x :=
  supported_iff check_ea33ca1693db_33 x
example : tests check_ea33ca1693db_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea33ca1693db_37 : Rule := ⟨"ea33ca1693db_37", .criminal, "构成犯罪的"⟩
theorem rule_ea33ca1693db_37 (x : Evidence) :
    review check_ea33ca1693db_37 x = .criminal ↔ supported check_ea33ca1693db_37 x :=
  supported_iff check_ea33ca1693db_37 x
example : tests check_ea33ca1693db_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1b4553b9c3f5_39 : Rule := ⟨"1b4553b9c3f5_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1b4553b9c3f5_39 (x : Evidence) :
    review check_1b4553b9c3f5_39 x = .follow ↔ supported check_1b4553b9c3f5_39 x :=
  supported_iff check_1b4553b9c3f5_39 x
example : tests check_1b4553b9c3f5_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_75bcef496782_34 : Rule := ⟨"75bcef496782_34", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_75bcef496782_34 (x : Evidence) :
    review check_75bcef496782_34 x = .follow ↔ supported check_75bcef496782_34 x :=
  supported_iff check_75bcef496782_34 x
example : tests check_75bcef496782_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75bcef496782_38 : Rule := ⟨"75bcef496782_38", .criminal, "构成犯罪的"⟩
theorem rule_75bcef496782_38 (x : Evidence) :
    review check_75bcef496782_38 x = .criminal ↔ supported check_75bcef496782_38 x :=
  supported_iff check_75bcef496782_38 x
example : tests check_75bcef496782_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab519164291f_27 : Rule := ⟨"ab519164291f_27", .criminal, "构成犯罪的"⟩
theorem rule_ab519164291f_27 (x : Evidence) :
    review check_ab519164291f_27 x = .criminal ↔ supported check_ab519164291f_27 x :=
  supported_iff check_ab519164291f_27 x
example : tests check_ab519164291f_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ab519164291f_28 : Rule := ⟨"ab519164291f_28", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_ab519164291f_28 (x : Evidence) :
    review check_ab519164291f_28 x = .follow ↔ supported check_ab519164291f_28 x :=
  supported_iff check_ab519164291f_28 x
example : tests check_ab519164291f_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2438e3e147ed_30 : Rule := ⟨"2438e3e147ed_30", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_2438e3e147ed_30 (x : Evidence) :
    review check_2438e3e147ed_30 x = .follow ↔ supported check_2438e3e147ed_30 x :=
  supported_iff check_2438e3e147ed_30 x
example : tests check_2438e3e147ed_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9d14e8868137_35 : Rule := ⟨"9d14e8868137_35", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_9d14e8868137_35 (x : Evidence) :
    review check_9d14e8868137_35 x = .follow ↔ supported check_9d14e8868137_35 x :=
  supported_iff check_9d14e8868137_35 x
example : tests check_9d14e8868137_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d14e8868137_37 : Rule := ⟨"9d14e8868137_37", .criminal, "构成犯罪的"⟩
theorem rule_9d14e8868137_37 (x : Evidence) :
    review check_9d14e8868137_37 x = .criminal ↔ supported check_9d14e8868137_37 x :=
  supported_iff check_9d14e8868137_37 x
example : tests check_9d14e8868137_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d080b10cadfd_22 : Rule := ⟨"d080b10cadfd_22", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d080b10cadfd_22 (x : Evidence) :
    review check_d080b10cadfd_22 x = .follow ↔ supported check_d080b10cadfd_22 x :=
  supported_iff check_d080b10cadfd_22 x
example : tests check_d080b10cadfd_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
