import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7257f4aa1490_56 : Rule := ⟨"7257f4aa1490_56", .criminal, "构成犯罪的"⟩
theorem rule_7257f4aa1490_56 (x : Evidence) :
    review check_7257f4aa1490_56 x = .criminal ↔ supported check_7257f4aa1490_56 x :=
  supported_iff check_7257f4aa1490_56 x
example : tests check_7257f4aa1490_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e77d893e5646_53 : Rule := ⟨"e77d893e5646_53", .criminal, "构成犯罪的"⟩
theorem rule_e77d893e5646_53 (x : Evidence) :
    review check_e77d893e5646_53 x = .criminal ↔ supported check_e77d893e5646_53 x :=
  supported_iff check_e77d893e5646_53 x
example : tests check_e77d893e5646_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0549520b35d8_58 : Rule := ⟨"0549520b35d8_58", .criminal, "构成犯罪的"⟩
theorem rule_0549520b35d8_58 (x : Evidence) :
    review check_0549520b35d8_58 x = .criminal ↔ supported check_0549520b35d8_58 x :=
  supported_iff check_0549520b35d8_58 x
example : tests check_0549520b35d8_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34e6d804f432_45 : Rule := ⟨"34e6d804f432_45", .criminal, "构成犯罪的"⟩
theorem rule_34e6d804f432_45 (x : Evidence) :
    review check_34e6d804f432_45 x = .criminal ↔ supported check_34e6d804f432_45 x :=
  supported_iff check_34e6d804f432_45 x
example : tests check_34e6d804f432_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34e6d804f432_46 : Rule := ⟨"34e6d804f432_46", .criminal, "构成犯罪的"⟩
theorem rule_34e6d804f432_46 (x : Evidence) :
    review check_34e6d804f432_46 x = .criminal ↔ supported check_34e6d804f432_46 x :=
  supported_iff check_34e6d804f432_46 x
example : tests check_34e6d804f432_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第九条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_eed50226ea34_9 : Rule := ⟨"eed50226ea34_9", .statutes, "法律另有规定的"⟩
theorem rule_eed50226ea34_9 (x : Evidence) :
    review check_eed50226ea34_9 x = .follow ↔ supported check_eed50226ea34_9 x :=
  supported_iff check_eed50226ea34_9 x
example : tests check_eed50226ea34_9 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ddc9235b69d_57 : Rule := ⟨"6ddc9235b69d_57", .criminal, "构成犯罪的"⟩
theorem rule_6ddc9235b69d_57 (x : Evidence) :
    review check_6ddc9235b69d_57 x = .criminal ↔ supported check_6ddc9235b69d_57 x :=
  supported_iff check_6ddc9235b69d_57 x
example : tests check_6ddc9235b69d_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63f3a9233628_58 : Rule := ⟨"63f3a9233628_58", .criminal, "构成犯罪的"⟩
theorem rule_63f3a9233628_58 (x : Evidence) :
    review check_63f3a9233628_58 x = .criminal ↔ supported check_63f3a9233628_58 x :=
  supported_iff check_63f3a9233628_58 x
example : tests check_63f3a9233628_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63f3a9233628_59 : Rule := ⟨"63f3a9233628_59", .criminal, "构成犯罪的"⟩
theorem rule_63f3a9233628_59 (x : Evidence) :
    review check_63f3a9233628_59 x = .criminal ↔ supported check_63f3a9233628_59 x :=
  supported_iff check_63f3a9233628_59 x
example : tests check_63f3a9233628_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63f3a9233628_61 : Rule := ⟨"63f3a9233628_61", .criminal, "构成犯罪的"⟩
theorem rule_63f3a9233628_61 (x : Evidence) :
    review check_63f3a9233628_61 x = .criminal ↔ supported check_63f3a9233628_61 x :=
  supported_iff check_63f3a9233628_61 x
example : tests check_63f3a9233628_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e380eab44db_54 : Rule := ⟨"9e380eab44db_54", .criminal, "构成犯罪的"⟩
theorem rule_9e380eab44db_54 (x : Evidence) :
    review check_9e380eab44db_54 x = .criminal ↔ supported check_9e380eab44db_54 x :=
  supported_iff check_9e380eab44db_54 x
example : tests check_9e380eab44db_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0fff5969e256_80 : Rule := ⟨"0fff5969e256_80", .criminal, "构成犯罪的"⟩
theorem rule_0fff5969e256_80 (x : Evidence) :
    review check_0fff5969e256_80 x = .criminal ↔ supported check_0fff5969e256_80 x :=
  supported_iff check_0fff5969e256_80 x
example : tests check_0fff5969e256_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5ff2b8418a7_56 : Rule := ⟨"f5ff2b8418a7_56", .criminal, "构成犯罪的"⟩
theorem rule_f5ff2b8418a7_56 (x : Evidence) :
    review check_f5ff2b8418a7_56 x = .criminal ↔ supported check_f5ff2b8418a7_56 x :=
  supported_iff check_f5ff2b8418a7_56 x
example : tests check_f5ff2b8418a7_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_160e86615b3c_68 : Rule := ⟨"160e86615b3c_68", .criminal, "构成犯罪的"⟩
theorem rule_160e86615b3c_68 (x : Evidence) :
    review check_160e86615b3c_68 x = .criminal ↔ supported check_160e86615b3c_68 x :=
  supported_iff check_160e86615b3c_68 x
example : tests check_160e86615b3c_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea2de79a9e9e_37 : Rule := ⟨"ea2de79a9e9e_37", .criminal, "构成犯罪的"⟩
theorem rule_ea2de79a9e9e_37 (x : Evidence) :
    review check_ea2de79a9e9e_37 x = .criminal ↔ supported check_ea2de79a9e9e_37 x :=
  supported_iff check_ea2de79a9e9e_37 x
example : tests check_ea2de79a9e9e_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19e478816fca_29 : Rule := ⟨"19e478816fca_29", .criminal, "构成犯罪的"⟩
theorem rule_19e478816fca_29 (x : Evidence) :
    review check_19e478816fca_29 x = .criminal ↔ supported check_19e478816fca_29 x :=
  supported_iff check_19e478816fca_29 x
example : tests check_19e478816fca_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_19e478816fca_33 : Rule := ⟨"19e478816fca_33", .criminal, "构成犯罪的"⟩
theorem rule_19e478816fca_33 (x : Evidence) :
    review check_19e478816fca_33 x = .criminal ↔ supported check_19e478816fca_33 x :=
  supported_iff check_19e478816fca_33 x
example : tests check_19e478816fca_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9757f2a337c_73 : Rule := ⟨"c9757f2a337c_73", .criminal, "构成犯罪的"⟩
theorem rule_c9757f2a337c_73 (x : Evidence) :
    review check_c9757f2a337c_73 x = .criminal ↔ supported check_c9757f2a337c_73 x :=
  supported_iff check_c9757f2a337c_73 x
example : tests check_c9757f2a337c_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_202d958cc967_31 : Rule := ⟨"202d958cc967_31", .criminal, "构成犯罪的"⟩
theorem rule_202d958cc967_31 (x : Evidence) :
    review check_202d958cc967_31 x = .criminal ↔ supported check_202d958cc967_31 x :=
  supported_iff check_202d958cc967_31 x
example : tests check_202d958cc967_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_202d958cc967_36 : Rule := ⟨"202d958cc967_36", .criminal, "构成犯罪的"⟩
theorem rule_202d958cc967_36 (x : Evidence) :
    review check_202d958cc967_36 x = .criminal ↔ supported check_202d958cc967_36 x :=
  supported_iff check_202d958cc967_36 x
example : tests check_202d958cc967_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_202d958cc967_37 : Rule := ⟨"202d958cc967_37", .criminal, "构成犯罪的"⟩
theorem rule_202d958cc967_37 (x : Evidence) :
    review check_202d958cc967_37 x = .criminal ↔ supported check_202d958cc967_37 x :=
  supported_iff check_202d958cc967_37 x
example : tests check_202d958cc967_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfaa6934c8e3_16 : Rule := ⟨"dfaa6934c8e3_16", .criminal, "构成犯罪的"⟩
theorem rule_dfaa6934c8e3_16 (x : Evidence) :
    review check_dfaa6934c8e3_16 x = .criminal ↔ supported check_dfaa6934c8e3_16 x :=
  supported_iff check_dfaa6934c8e3_16 x
example : tests check_dfaa6934c8e3_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7dfff63d680e_39 : Rule := ⟨"7dfff63d680e_39", .criminal, "构成犯罪的"⟩
theorem rule_7dfff63d680e_39 (x : Evidence) :
    review check_7dfff63d680e_39 x = .criminal ↔ supported check_7dfff63d680e_39 x :=
  supported_iff check_7dfff63d680e_39 x
example : tests check_7dfff63d680e_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbe905faf8ac_50 : Rule := ⟨"cbe905faf8ac_50", .criminal, "构成犯罪的"⟩
theorem rule_cbe905faf8ac_50 (x : Evidence) :
    review check_cbe905faf8ac_50 x = .criminal ↔ supported check_cbe905faf8ac_50 x :=
  supported_iff check_cbe905faf8ac_50 x
example : tests check_cbe905faf8ac_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8df6aa54308_56 : Rule := ⟨"b8df6aa54308_56", .criminal, "构成犯罪的"⟩
theorem rule_b8df6aa54308_56 (x : Evidence) :
    review check_b8df6aa54308_56 x = .criminal ↔ supported check_b8df6aa54308_56 x :=
  supported_iff check_b8df6aa54308_56 x
example : tests check_b8df6aa54308_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第三条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_cff8faa8eba1_3 : Rule := ⟨"cff8faa8eba1_3", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_cff8faa8eba1_3 (x : Evidence) :
    review check_cff8faa8eba1_3 x = .follow ↔ supported check_cff8faa8eba1_3 x :=
  supported_iff check_cff8faa8eba1_3 x
example : tests check_cff8faa8eba1_3 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
