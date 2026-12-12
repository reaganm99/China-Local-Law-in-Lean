import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第六十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_56943767deaf_68 : Rule := ⟨"56943767deaf_68", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_56943767deaf_68 (x : Evidence) :
    review check_56943767deaf_68 x = .follow ↔ supported check_56943767deaf_68 x :=
  supported_iff check_56943767deaf_68 x
example : tests check_56943767deaf_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56943767deaf_69 : Rule := ⟨"56943767deaf_69", .criminal, "构成犯罪的"⟩
theorem rule_56943767deaf_69 (x : Evidence) :
    review check_56943767deaf_69 x = .criminal ↔ supported check_56943767deaf_69 x :=
  supported_iff check_56943767deaf_69 x
example : tests check_56943767deaf_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4992678c1e0e_36 : Rule := ⟨"4992678c1e0e_36", .criminal, "构成犯罪的"⟩
theorem rule_4992678c1e0e_36 (x : Evidence) :
    review check_4992678c1e0e_36 x = .criminal ↔ supported check_4992678c1e0e_36 x :=
  supported_iff check_4992678c1e0e_36 x
example : tests check_4992678c1e0e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_dadaa28b07cc_37 : Rule := ⟨"dadaa28b07cc_37", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_dadaa28b07cc_37 (x : Evidence) :
    review check_dadaa28b07cc_37 x = .follow ↔ supported check_dadaa28b07cc_37 x :=
  supported_iff check_dadaa28b07cc_37 x
example : tests check_dadaa28b07cc_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dadaa28b07cc_45 : Rule := ⟨"dadaa28b07cc_45", .criminal, "构成犯罪的"⟩
theorem rule_dadaa28b07cc_45 (x : Evidence) :
    review check_dadaa28b07cc_45 x = .criminal ↔ supported check_dadaa28b07cc_45 x :=
  supported_iff check_dadaa28b07cc_45 x
example : tests check_dadaa28b07cc_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0bf1c96b9d2f_30 : Rule := ⟨"0bf1c96b9d2f_30", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_0bf1c96b9d2f_30 (x : Evidence) :
    review check_0bf1c96b9d2f_30 x = .follow ↔ supported check_0bf1c96b9d2f_30 x :=
  supported_iff check_0bf1c96b9d2f_30 x
example : tests check_0bf1c96b9d2f_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0bf1c96b9d2f_39 : Rule := ⟨"0bf1c96b9d2f_39", .criminal, "构成犯罪的"⟩
theorem rule_0bf1c96b9d2f_39 (x : Evidence) :
    review check_0bf1c96b9d2f_39 x = .criminal ↔ supported check_0bf1c96b9d2f_39 x :=
  supported_iff check_0bf1c96b9d2f_39 x
example : tests check_0bf1c96b9d2f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c63211af4537_31 : Rule := ⟨"c63211af4537_31", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_c63211af4537_31 (x : Evidence) :
    review check_c63211af4537_31 x = .follow ↔ supported check_c63211af4537_31 x :=
  supported_iff check_c63211af4537_31 x
example : tests check_c63211af4537_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c63211af4537_34 : Rule := ⟨"c63211af4537_34", .criminal, "构成犯罪的"⟩
theorem rule_c63211af4537_34 (x : Evidence) :
    review check_c63211af4537_34 x = .criminal ↔ supported check_c63211af4537_34 x :=
  supported_iff check_c63211af4537_34 x
example : tests check_c63211af4537_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c63211af4537_35 : Rule := ⟨"c63211af4537_35", .criminal, "构成犯罪的"⟩
theorem rule_c63211af4537_35 (x : Evidence) :
    review check_c63211af4537_35 x = .criminal ↔ supported check_c63211af4537_35 x :=
  supported_iff check_c63211af4537_35 x
example : tests check_c63211af4537_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第四十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_71629d58bdc4_45 : Rule := ⟨"71629d58bdc4_45", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_71629d58bdc4_45 (x : Evidence) :
    review check_71629d58bdc4_45 x = .follow ↔ supported check_71629d58bdc4_45 x :=
  supported_iff check_71629d58bdc4_45 x
example : tests check_71629d58bdc4_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_71629d58bdc4_47 : Rule := ⟨"71629d58bdc4_47", .criminal, "构成犯罪的"⟩
theorem rule_71629d58bdc4_47 (x : Evidence) :
    review check_71629d58bdc4_47 x = .criminal ↔ supported check_71629d58bdc4_47 x :=
  supported_iff check_71629d58bdc4_47 x
example : tests check_71629d58bdc4_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b8bf3112d48_23 : Rule := ⟨"7b8bf3112d48_23", .criminal, "构成犯罪的"⟩
theorem rule_7b8bf3112d48_23 (x : Evidence) :
    review check_7b8bf3112d48_23 x = .criminal ↔ supported check_7b8bf3112d48_23 x :=
  supported_iff check_7b8bf3112d48_23 x
example : tests check_7b8bf3112d48_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第三十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8ebf19f43179_30 : Rule := ⟨"8ebf19f43179_30", .judicial, "构成犯罪的"⟩
theorem rule_8ebf19f43179_30 (x : Evidence) :
    review check_8ebf19f43179_30 x = .judicial ↔ supported check_8ebf19f43179_30 x :=
  supported_iff check_8ebf19f43179_30 x
example : tests check_8ebf19f43179_30 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0be0ffad8fe_35 : Rule := ⟨"e0be0ffad8fe_35", .criminal, "构成犯罪的"⟩
theorem rule_e0be0ffad8fe_35 (x : Evidence) :
    review check_e0be0ffad8fe_35 x = .criminal ↔ supported check_e0be0ffad8fe_35 x :=
  supported_iff check_e0be0ffad8fe_35 x
example : tests check_e0be0ffad8fe_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0be0ffad8fe_36 : Rule := ⟨"e0be0ffad8fe_36", .criminal, "构成犯罪的"⟩
theorem rule_e0be0ffad8fe_36 (x : Evidence) :
    review check_e0be0ffad8fe_36 x = .criminal ↔ supported check_e0be0ffad8fe_36 x :=
  supported_iff check_e0be0ffad8fe_36 x
example : tests check_e0be0ffad8fe_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1921ee1cca1e_47 : Rule := ⟨"1921ee1cca1e_47", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_1921ee1cca1e_47 (x : Evidence) :
    review check_1921ee1cca1e_47 x = .follow ↔ supported check_1921ee1cca1e_47 x :=
  supported_iff check_1921ee1cca1e_47 x
example : tests check_1921ee1cca1e_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1921ee1cca1e_48 : Rule := ⟨"1921ee1cca1e_48", .criminal, "构成犯罪的"⟩
theorem rule_1921ee1cca1e_48 (x : Evidence) :
    review check_1921ee1cca1e_48 x = .criminal ↔ supported check_1921ee1cca1e_48 x :=
  supported_iff check_1921ee1cca1e_48 x
example : tests check_1921ee1cca1e_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第四十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ff18f64d3188_45 : Rule := ⟨"ff18f64d3188_45", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_ff18f64d3188_45 (x : Evidence) :
    review check_ff18f64d3188_45 x = .follow ↔ supported check_ff18f64d3188_45 x :=
  supported_iff check_ff18f64d3188_45 x
example : tests check_ff18f64d3188_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff18f64d3188_48 : Rule := ⟨"ff18f64d3188_48", .criminal, "构成犯罪的"⟩
theorem rule_ff18f64d3188_48 (x : Evidence) :
    review check_ff18f64d3188_48 x = .criminal ↔ supported check_ff18f64d3188_48 x :=
  supported_iff check_ff18f64d3188_48 x
example : tests check_ff18f64d3188_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_22c37e5f6dd7_32 : Rule := ⟨"22c37e5f6dd7_32", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_22c37e5f6dd7_32 (x : Evidence) :
    review check_22c37e5f6dd7_32 x = .follow ↔ supported check_22c37e5f6dd7_32 x :=
  supported_iff check_22c37e5f6dd7_32 x
example : tests check_22c37e5f6dd7_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22c37e5f6dd7_36 : Rule := ⟨"22c37e5f6dd7_36", .criminal, "构成犯罪的"⟩
theorem rule_22c37e5f6dd7_36 (x : Evidence) :
    review check_22c37e5f6dd7_36 x = .criminal ↔ supported check_22c37e5f6dd7_36 x :=
  supported_iff check_22c37e5f6dd7_36 x
example : tests check_22c37e5f6dd7_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22c37e5f6dd7_37 : Rule := ⟨"22c37e5f6dd7_37", .criminal, "构成犯罪的"⟩
theorem rule_22c37e5f6dd7_37 (x : Evidence) :
    review check_22c37e5f6dd7_37 x = .criminal ↔ supported check_22c37e5f6dd7_37 x :=
  supported_iff check_22c37e5f6dd7_37 x
example : tests check_22c37e5f6dd7_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ec36233b1da_33 : Rule := ⟨"9ec36233b1da_33", .criminal, "构成犯罪的"⟩
theorem rule_9ec36233b1da_33 (x : Evidence) :
    review check_9ec36233b1da_33 x = .criminal ↔ supported check_9ec36233b1da_33 x :=
  supported_iff check_9ec36233b1da_33 x
example : tests check_9ec36233b1da_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53e5fc70fc1e_34 : Rule := ⟨"53e5fc70fc1e_34", .criminal, "构成犯罪的"⟩
theorem rule_53e5fc70fc1e_34 (x : Evidence) :
    review check_53e5fc70fc1e_34 x = .criminal ↔ supported check_53e5fc70fc1e_34 x :=
  supported_iff check_53e5fc70fc1e_34 x
example : tests check_53e5fc70fc1e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_604cbc00275b_39 : Rule := ⟨"604cbc00275b_39", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_604cbc00275b_39 (x : Evidence) :
    review check_604cbc00275b_39 x = .follow ↔ supported check_604cbc00275b_39 x :=
  supported_iff check_604cbc00275b_39 x
example : tests check_604cbc00275b_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_604cbc00275b_45 : Rule := ⟨"604cbc00275b_45", .criminal, "构成犯罪的"⟩
theorem rule_604cbc00275b_45 (x : Evidence) :
    review check_604cbc00275b_45 x = .criminal ↔ supported check_604cbc00275b_45 x :=
  supported_iff check_604cbc00275b_45 x
example : tests check_604cbc00275b_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5aade6f0fe33_41 : Rule := ⟨"5aade6f0fe33_41", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_5aade6f0fe33_41 (x : Evidence) :
    review check_5aade6f0fe33_41 x = .follow ↔ supported check_5aade6f0fe33_41 x :=
  supported_iff check_5aade6f0fe33_41 x
example : tests check_5aade6f0fe33_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5aade6f0fe33_44 : Rule := ⟨"5aade6f0fe33_44", .criminal, "构成犯罪的"⟩
theorem rule_5aade6f0fe33_44 (x : Evidence) :
    review check_5aade6f0fe33_44 x = .criminal ↔ supported check_5aade6f0fe33_44 x :=
  supported_iff check_5aade6f0fe33_44 x
example : tests check_5aade6f0fe33_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_97994a3462b1_38 : Rule := ⟨"97994a3462b1_38", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_97994a3462b1_38 (x : Evidence) :
    review check_97994a3462b1_38 x = .follow ↔ supported check_97994a3462b1_38 x :=
  supported_iff check_97994a3462b1_38 x
example : tests check_97994a3462b1_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97994a3462b1_41 : Rule := ⟨"97994a3462b1_41", .criminal, "构成犯罪的"⟩
theorem rule_97994a3462b1_41 (x : Evidence) :
    review check_97994a3462b1_41 x = .criminal ↔ supported check_97994a3462b1_41 x :=
  supported_iff check_97994a3462b1_41 x
example : tests check_97994a3462b1_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ffd170fc038b_30 : Rule := ⟨"ffd170fc038b_30", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_ffd170fc038b_30 (x : Evidence) :
    review check_ffd170fc038b_30 x = .follow ↔ supported check_ffd170fc038b_30 x :=
  supported_iff check_ffd170fc038b_30 x
example : tests check_ffd170fc038b_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第三十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_ffd170fc038b_31 : Rule := ⟨"ffd170fc038b_31", .criminal, "构成犯罪的"⟩
theorem rule_ffd170fc038b_31 (x : Evidence) :
    review check_ffd170fc038b_31 x = .criminal ↔ supported check_ffd170fc038b_31 x :=
  supported_iff check_ffd170fc038b_31 x
example : tests check_ffd170fc038b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8412fa87a1a9_24 : Rule := ⟨"8412fa87a1a9_24", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_8412fa87a1a9_24 (x : Evidence) :
    review check_8412fa87a1a9_24 x = .follow ↔ supported check_8412fa87a1a9_24 x :=
  supported_iff check_8412fa87a1a9_24 x
example : tests check_8412fa87a1a9_24 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c877cf91a0ca_38 : Rule := ⟨"c877cf91a0ca_38", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_c877cf91a0ca_38 (x : Evidence) :
    review check_c877cf91a0ca_38 x = .follow ↔ supported check_c877cf91a0ca_38 x :=
  supported_iff check_c877cf91a0ca_38 x
example : tests check_c877cf91a0ca_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c877cf91a0ca_44 : Rule := ⟨"c877cf91a0ca_44", .criminal, "构成犯罪的"⟩
theorem rule_c877cf91a0ca_44 (x : Evidence) :
    review check_c877cf91a0ca_44 x = .criminal ↔ supported check_c877cf91a0ca_44 x :=
  supported_iff check_c877cf91a0ca_44 x
example : tests check_c877cf91a0ca_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_299b4f41a4cb_48 : Rule := ⟨"299b4f41a4cb_48", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_299b4f41a4cb_48 (x : Evidence) :
    review check_299b4f41a4cb_48 x = .follow ↔ supported check_299b4f41a4cb_48 x :=
  supported_iff check_299b4f41a4cb_48 x
example : tests check_299b4f41a4cb_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_299b4f41a4cb_51 : Rule := ⟨"299b4f41a4cb_51", .criminal, "构成犯罪的"⟩
theorem rule_299b4f41a4cb_51 (x : Evidence) :
    review check_299b4f41a4cb_51 x = .criminal ↔ supported check_299b4f41a4cb_51 x :=
  supported_iff check_299b4f41a4cb_51 x
example : tests check_299b4f41a4cb_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b45f786b6136_50 : Rule := ⟨"b45f786b6136_50", .criminal, "构成犯罪的"⟩
theorem rule_b45f786b6136_50 (x : Evidence) :
    review check_b45f786b6136_50 x = .criminal ↔ supported check_b45f786b6136_50 x :=
  supported_iff check_b45f786b6136_50 x
example : tests check_b45f786b6136_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b45f786b6136_52 : Rule := ⟨"b45f786b6136_52", .criminal, "构成犯罪的"⟩
theorem rule_b45f786b6136_52 (x : Evidence) :
    review check_b45f786b6136_52 x = .criminal ↔ supported check_b45f786b6136_52 x :=
  supported_iff check_b45f786b6136_52 x
example : tests check_b45f786b6136_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44f8e6b58630_35 : Rule := ⟨"44f8e6b58630_35", .criminal, "构成犯罪的"⟩
theorem rule_44f8e6b58630_35 (x : Evidence) :
    review check_44f8e6b58630_35 x = .criminal ↔ supported check_44f8e6b58630_35 x :=
  supported_iff check_44f8e6b58630_35 x
example : tests check_44f8e6b58630_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第五十二条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2e5ce352c7f_52 : Rule := ⟨"e2e5ce352c7f_52", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_e2e5ce352c7f_52 (x : Evidence) :
    review check_e2e5ce352c7f_52 x = .criminal ↔ supported check_e2e5ce352c7f_52 x :=
  supported_iff check_e2e5ce352c7f_52 x
example : tests check_e2e5ce352c7f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e87f9fb5337d_45 : Rule := ⟨"e87f9fb5337d_45", .criminal, "构成犯罪的"⟩
theorem rule_e87f9fb5337d_45 (x : Evidence) :
    review check_e87f9fb5337d_45 x = .criminal ↔ supported check_e87f9fb5337d_45 x :=
  supported_iff check_e87f9fb5337d_45 x
example : tests check_e87f9fb5337d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e87f9fb5337d_46 : Rule := ⟨"e87f9fb5337d_46", .criminal, "构成犯罪的"⟩
theorem rule_e87f9fb5337d_46 (x : Evidence) :
    review check_e87f9fb5337d_46 x = .criminal ↔ supported check_e87f9fb5337d_46 x :=
  supported_iff check_e87f9fb5337d_46 x
example : tests check_e87f9fb5337d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_bc3d1024eb4a_56 : Rule := ⟨"bc3d1024eb4a_56", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_bc3d1024eb4a_56 (x : Evidence) :
    review check_bc3d1024eb4a_56 x = .follow ↔ supported check_bc3d1024eb4a_56 x :=
  supported_iff check_bc3d1024eb4a_56 x
example : tests check_bc3d1024eb4a_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc3d1024eb4a_60 : Rule := ⟨"bc3d1024eb4a_60", .criminal, "构成犯罪的"⟩
theorem rule_bc3d1024eb4a_60 (x : Evidence) :
    review check_bc3d1024eb4a_60 x = .criminal ↔ supported check_bc3d1024eb4a_60 x :=
  supported_iff check_bc3d1024eb4a_60 x
example : tests check_bc3d1024eb4a_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第七十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e0ce3311300c_75 : Rule := ⟨"e0ce3311300c_75", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_e0ce3311300c_75 (x : Evidence) :
    review check_e0ce3311300c_75 x = .follow ↔ supported check_e0ce3311300c_75 x :=
  supported_iff check_e0ce3311300c_75 x
example : tests check_e0ce3311300c_75 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0ce3311300c_76 : Rule := ⟨"e0ce3311300c_76", .criminal, "构成犯罪的"⟩
theorem rule_e0ce3311300c_76 (x : Evidence) :
    review check_e0ce3311300c_76 x = .criminal ↔ supported check_e0ce3311300c_76 x :=
  supported_iff check_e0ce3311300c_76 x
example : tests check_e0ce3311300c_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
