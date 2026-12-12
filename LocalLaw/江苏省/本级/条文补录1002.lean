import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8e7e3acf88d_54 : Rule := ⟨"b8e7e3acf88d_54", .criminal, "构成犯罪的"⟩
theorem rule_b8e7e3acf88d_54 (x : Evidence) :
    review check_b8e7e3acf88d_54 x = .criminal ↔ supported check_b8e7e3acf88d_54 x :=
  supported_iff check_b8e7e3acf88d_54 x
example : tests check_b8e7e3acf88d_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa87354493a0_64 : Rule := ⟨"fa87354493a0_64", .criminal, "构成犯罪的"⟩
theorem rule_fa87354493a0_64 (x : Evidence) :
    review check_fa87354493a0_64 x = .criminal ↔ supported check_fa87354493a0_64 x :=
  supported_iff check_fa87354493a0_64 x
example : tests check_fa87354493a0_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa87354493a0_66 : Rule := ⟨"fa87354493a0_66", .criminal, "构成犯罪的"⟩
theorem rule_fa87354493a0_66 (x : Evidence) :
    review check_fa87354493a0_66 x = .criminal ↔ supported check_fa87354493a0_66 x :=
  supported_iff check_fa87354493a0_66 x
example : tests check_fa87354493a0_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13b1277af2ef_53 : Rule := ⟨"13b1277af2ef_53", .criminal, "构成犯罪的"⟩
theorem rule_13b1277af2ef_53 (x : Evidence) :
    review check_13b1277af2ef_53 x = .criminal ↔ supported check_13b1277af2ef_53 x :=
  supported_iff check_13b1277af2ef_53 x
example : tests check_13b1277af2ef_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c2745aeaba3_35 : Rule := ⟨"3c2745aeaba3_35", .criminal, "构成犯罪的"⟩
theorem rule_3c2745aeaba3_35 (x : Evidence) :
    review check_3c2745aeaba3_35 x = .criminal ↔ supported check_3c2745aeaba3_35 x :=
  supported_iff check_3c2745aeaba3_35 x
example : tests check_3c2745aeaba3_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7995fee0d640_63 : Rule := ⟨"7995fee0d640_63", .criminal, "构成犯罪的"⟩
theorem rule_7995fee0d640_63 (x : Evidence) :
    review check_7995fee0d640_63 x = .criminal ↔ supported check_7995fee0d640_63 x :=
  supported_iff check_7995fee0d640_63 x
example : tests check_7995fee0d640_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e79c9ce463b2_35 : Rule := ⟨"e79c9ce463b2_35", .criminal, "构成犯罪的"⟩
theorem rule_e79c9ce463b2_35 (x : Evidence) :
    review check_e79c9ce463b2_35 x = .criminal ↔ supported check_e79c9ce463b2_35 x :=
  supported_iff check_e79c9ce463b2_35 x
example : tests check_e79c9ce463b2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87c1b1e47fd8_37 : Rule := ⟨"87c1b1e47fd8_37", .criminal, "构成犯罪的"⟩
theorem rule_87c1b1e47fd8_37 (x : Evidence) :
    review check_87c1b1e47fd8_37 x = .criminal ↔ supported check_87c1b1e47fd8_37 x :=
  supported_iff check_87c1b1e47fd8_37 x
example : tests check_87c1b1e47fd8_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87c1b1e47fd8_40 : Rule := ⟨"87c1b1e47fd8_40", .criminal, "构成犯罪的"⟩
theorem rule_87c1b1e47fd8_40 (x : Evidence) :
    review check_87c1b1e47fd8_40 x = .criminal ↔ supported check_87c1b1e47fd8_40 x :=
  supported_iff check_87c1b1e47fd8_40 x
example : tests check_87c1b1e47fd8_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第二十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_09d692cefa33_29 : Rule := ⟨"09d692cefa33_29", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_09d692cefa33_29 (x : Evidence) :
    review check_09d692cefa33_29 x = .follow ↔ supported check_09d692cefa33_29 x :=
  supported_iff check_09d692cefa33_29 x
example : tests check_09d692cefa33_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09d692cefa33_30 : Rule := ⟨"09d692cefa33_30", .criminal, "构成犯罪的"⟩
theorem rule_09d692cefa33_30 (x : Evidence) :
    review check_09d692cefa33_30 x = .criminal ↔ supported check_09d692cefa33_30 x :=
  supported_iff check_09d692cefa33_30 x
example : tests check_09d692cefa33_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09d692cefa33_33 : Rule := ⟨"09d692cefa33_33", .criminal, "构成犯罪的"⟩
theorem rule_09d692cefa33_33 (x : Evidence) :
    review check_09d692cefa33_33 x = .criminal ↔ supported check_09d692cefa33_33 x :=
  supported_iff check_09d692cefa33_33 x
example : tests check_09d692cefa33_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第四十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d62f180aa3a4_40 : Rule := ⟨"d62f180aa3a4_40", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d62f180aa3a4_40 (x : Evidence) :
    review check_d62f180aa3a4_40 x = .follow ↔ supported check_d62f180aa3a4_40 x :=
  supported_iff check_d62f180aa3a4_40 x
example : tests check_d62f180aa3a4_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68c7c935e7ba_82 : Rule := ⟨"68c7c935e7ba_82", .criminal, "构成犯罪的"⟩
theorem rule_68c7c935e7ba_82 (x : Evidence) :
    review check_68c7c935e7ba_82 x = .criminal ↔ supported check_68c7c935e7ba_82 x :=
  supported_iff check_68c7c935e7ba_82 x
example : tests check_68c7c935e7ba_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十二条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2ec49ccdef84_42 : Rule := ⟨"2ec49ccdef84_42", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_2ec49ccdef84_42 (x : Evidence) :
    review check_2ec49ccdef84_42 x = .follow ↔ supported check_2ec49ccdef84_42 x :=
  supported_iff check_2ec49ccdef84_42 x
example : tests check_2ec49ccdef84_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32614bfcebe5_49 : Rule := ⟨"32614bfcebe5_49", .criminal, "构成犯罪的"⟩
theorem rule_32614bfcebe5_49 (x : Evidence) :
    review check_32614bfcebe5_49 x = .criminal ↔ supported check_32614bfcebe5_49 x :=
  supported_iff check_32614bfcebe5_49 x
example : tests check_32614bfcebe5_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5e510dac9013_49 : Rule := ⟨"5e510dac9013_49", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5e510dac9013_49 (x : Evidence) :
    review check_5e510dac9013_49 x = .follow ↔ supported check_5e510dac9013_49 x :=
  supported_iff check_5e510dac9013_49 x
example : tests check_5e510dac9013_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e510dac9013_50 : Rule := ⟨"5e510dac9013_50", .criminal, "构成犯罪的"⟩
theorem rule_5e510dac9013_50 (x : Evidence) :
    review check_5e510dac9013_50 x = .criminal ↔ supported check_5e510dac9013_50 x :=
  supported_iff check_5e510dac9013_50 x
example : tests check_5e510dac9013_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6c452e0011e_57 : Rule := ⟨"c6c452e0011e_57", .criminal, "构成犯罪的"⟩
theorem rule_c6c452e0011e_57 (x : Evidence) :
    review check_c6c452e0011e_57 x = .criminal ↔ supported check_c6c452e0011e_57 x :=
  supported_iff check_c6c452e0011e_57 x
example : tests check_c6c452e0011e_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_aed9ba28e3b9_33 : Rule := ⟨"aed9ba28e3b9_33", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_aed9ba28e3b9_33 (x : Evidence) :
    review check_aed9ba28e3b9_33 x = .follow ↔ supported check_aed9ba28e3b9_33 x :=
  supported_iff check_aed9ba28e3b9_33 x
example : tests check_aed9ba28e3b9_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第五十九条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_5105daa0642a_59 : Rule := ⟨"5105daa0642a_59", .statutes, "法律另有规定的"⟩
theorem rule_5105daa0642a_59 (x : Evidence) :
    review check_5105daa0642a_59 x = .follow ↔ supported check_5105daa0642a_59 x :=
  supported_iff check_5105daa0642a_59 x
example : tests check_5105daa0642a_59 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5105daa0642a_64 : Rule := ⟨"5105daa0642a_64", .criminal, "构成犯罪的"⟩
theorem rule_5105daa0642a_64 (x : Evidence) :
    review check_5105daa0642a_64 x = .criminal ↔ supported check_5105daa0642a_64 x :=
  supported_iff check_5105daa0642a_64 x
example : tests check_5105daa0642a_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第七十六条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_01a9c73ee46d_76 : Rule := ⟨"01a9c73ee46d_76", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_01a9c73ee46d_76 (x : Evidence) :
    review check_01a9c73ee46d_76 x = .follow ↔ supported check_01a9c73ee46d_76 x :=
  supported_iff check_01a9c73ee46d_76 x
example : tests check_01a9c73ee46d_76 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第九十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01a9c73ee46d_90 : Rule := ⟨"01a9c73ee46d_90", .criminal, "构成犯罪的"⟩
theorem rule_01a9c73ee46d_90 (x : Evidence) :
    review check_01a9c73ee46d_90 x = .criminal ↔ supported check_01a9c73ee46d_90 x :=
  supported_iff check_01a9c73ee46d_90 x
example : tests check_01a9c73ee46d_90 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8b440ac3f355_43 : Rule := ⟨"8b440ac3f355_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8b440ac3f355_43 (x : Evidence) :
    review check_8b440ac3f355_43 x = .follow ↔ supported check_8b440ac3f355_43 x :=
  supported_iff check_8b440ac3f355_43 x
example : tests check_8b440ac3f355_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9467bd115ba2_46 : Rule := ⟨"9467bd115ba2_46", .criminal, "构成犯罪的"⟩
theorem rule_9467bd115ba2_46 (x : Evidence) :
    review check_9467bd115ba2_46 x = .criminal ↔ supported check_9467bd115ba2_46 x :=
  supported_iff check_9467bd115ba2_46 x
example : tests check_9467bd115ba2_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第四十八条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_76bd6ac33b75_48 : Rule := ⟨"76bd6ac33b75_48", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_76bd6ac33b75_48 (x : Evidence) :
    review check_76bd6ac33b75_48 x = .follow ↔ supported check_76bd6ac33b75_48 x :=
  supported_iff check_76bd6ac33b75_48 x
example : tests check_76bd6ac33b75_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_76bd6ac33b75_55 : Rule := ⟨"76bd6ac33b75_55", .criminal, "构成犯罪的"⟩
theorem rule_76bd6ac33b75_55 (x : Evidence) :
    review check_76bd6ac33b75_55 x = .criminal ↔ supported check_76bd6ac33b75_55 x :=
  supported_iff check_76bd6ac33b75_55 x
example : tests check_76bd6ac33b75_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2229c3ad0e74_58 : Rule := ⟨"2229c3ad0e74_58", .criminal, "构成犯罪的"⟩
theorem rule_2229c3ad0e74_58 (x : Evidence) :
    review check_2229c3ad0e74_58 x = .criminal ↔ supported check_2229c3ad0e74_58 x :=
  supported_iff check_2229c3ad0e74_58 x
example : tests check_2229c3ad0e74_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_0f7841316b79_40 : Rule := ⟨"0f7841316b79_40", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_0f7841316b79_40 (x : Evidence) :
    review check_0f7841316b79_40 x = .follow ↔ supported check_0f7841316b79_40 x :=
  supported_iff check_0f7841316b79_40 x
example : tests check_0f7841316b79_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d40a7474914_38 : Rule := ⟨"1d40a7474914_38", .criminal, "构成犯罪的"⟩
theorem rule_1d40a7474914_38 (x : Evidence) :
    review check_1d40a7474914_38 x = .criminal ↔ supported check_1d40a7474914_38 x :=
  supported_iff check_1d40a7474914_38 x
example : tests check_1d40a7474914_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d0f5e6a79d4f_3 : Rule := ⟨"d0f5e6a79d4f_3", .regulations, "法律、法规另有规定的"⟩
theorem rule_d0f5e6a79d4f_3 (x : Evidence) :
    review check_d0f5e6a79d4f_3 x = .follow ↔ supported check_d0f5e6a79d4f_3 x :=
  supported_iff check_d0f5e6a79d4f_3 x
example : tests check_d0f5e6a79d4f_3 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第八十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_494db03361b4_81 : Rule := ⟨"494db03361b4_81", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_494db03361b4_81 (x : Evidence) :
    review check_494db03361b4_81 x = .follow ↔ supported check_494db03361b4_81 x :=
  supported_iff check_494db03361b4_81 x
example : tests check_494db03361b4_81 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_494db03361b4_86 : Rule := ⟨"494db03361b4_86", .criminal, "构成犯罪的"⟩
theorem rule_494db03361b4_86 (x : Evidence) :
    review check_494db03361b4_86 x = .criminal ↔ supported check_494db03361b4_86 x :=
  supported_iff check_494db03361b4_86 x
example : tests check_494db03361b4_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第三十一条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_9ee561c83228_31 : Rule := ⟨"9ee561c83228_31", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_9ee561c83228_31 (x : Evidence) :
    review check_9ee561c83228_31 x = .follow ↔ supported check_9ee561c83228_31 x :=
  supported_iff check_9ee561c83228_31 x
example : tests check_9ee561c83228_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ee561c83228_32 : Rule := ⟨"9ee561c83228_32", .criminal, "构成犯罪的"⟩
theorem rule_9ee561c83228_32 (x : Evidence) :
    review check_9ee561c83228_32 x = .criminal ↔ supported check_9ee561c83228_32 x :=
  supported_iff check_9ee561c83228_32 x
example : tests check_9ee561c83228_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_022ee3b00685_52 : Rule := ⟨"022ee3b00685_52", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_022ee3b00685_52 (x : Evidence) :
    review check_022ee3b00685_52 x = .follow ↔ supported check_022ee3b00685_52 x :=
  supported_iff check_022ee3b00685_52 x
example : tests check_022ee3b00685_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_022ee3b00685_53 : Rule := ⟨"022ee3b00685_53", .criminal, "构成犯罪的"⟩
theorem rule_022ee3b00685_53 (x : Evidence) :
    review check_022ee3b00685_53 x = .criminal ↔ supported check_022ee3b00685_53 x :=
  supported_iff check_022ee3b00685_53 x
example : tests check_022ee3b00685_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f19cabe5c762_61 : Rule := ⟨"f19cabe5c762_61", .criminal, "构成犯罪的"⟩
theorem rule_f19cabe5c762_61 (x : Evidence) :
    review check_f19cabe5c762_61 x = .criminal ↔ supported check_f19cabe5c762_61 x :=
  supported_iff check_f19cabe5c762_61 x
example : tests check_f19cabe5c762_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f19cabe5c762_63 : Rule := ⟨"f19cabe5c762_63", .criminal, "构成犯罪的"⟩
theorem rule_f19cabe5c762_63 (x : Evidence) :
    review check_f19cabe5c762_63 x = .criminal ↔ supported check_f19cabe5c762_63 x :=
  supported_iff check_f19cabe5c762_63 x
example : tests check_f19cabe5c762_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62f02681b3e1_67 : Rule := ⟨"62f02681b3e1_67", .criminal, "构成犯罪的"⟩
theorem rule_62f02681b3e1_67 (x : Evidence) :
    review check_62f02681b3e1_67 x = .criminal ↔ supported check_62f02681b3e1_67 x :=
  supported_iff check_62f02681b3e1_67 x
example : tests check_62f02681b3e1_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5503d16dbad6_32 : Rule := ⟨"5503d16dbad6_32", .criminal, "构成犯罪的"⟩
theorem rule_5503d16dbad6_32 (x : Evidence) :
    review check_5503d16dbad6_32 x = .criminal ↔ supported check_5503d16dbad6_32 x :=
  supported_iff check_5503d16dbad6_32 x
example : tests check_5503d16dbad6_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c737ddaa256_31 : Rule := ⟨"7c737ddaa256_31", .criminal, "构成犯罪的"⟩
theorem rule_7c737ddaa256_31 (x : Evidence) :
    review check_7c737ddaa256_31 x = .criminal ↔ supported check_7c737ddaa256_31 x :=
  supported_iff check_7c737ddaa256_31 x
example : tests check_7c737ddaa256_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c737ddaa256_33 : Rule := ⟨"7c737ddaa256_33", .criminal, "构成犯罪的"⟩
theorem rule_7c737ddaa256_33 (x : Evidence) :
    review check_7c737ddaa256_33 x = .criminal ↔ supported check_7c737ddaa256_33 x :=
  supported_iff check_7c737ddaa256_33 x
example : tests check_7c737ddaa256_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c737ddaa256_34 : Rule := ⟨"7c737ddaa256_34", .criminal, "构成犯罪的"⟩
theorem rule_7c737ddaa256_34 (x : Evidence) :
    review check_7c737ddaa256_34 x = .criminal ↔ supported check_7c737ddaa256_34 x :=
  supported_iff check_7c737ddaa256_34 x
example : tests check_7c737ddaa256_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第五十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a6691669b07e_50 : Rule := ⟨"a6691669b07e_50", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a6691669b07e_50 (x : Evidence) :
    review check_a6691669b07e_50 x = .follow ↔ supported check_a6691669b07e_50 x :=
  supported_iff check_a6691669b07e_50 x
example : tests check_a6691669b07e_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6691669b07e_53 : Rule := ⟨"a6691669b07e_53", .criminal, "构成犯罪的"⟩
theorem rule_a6691669b07e_53 (x : Evidence) :
    review check_a6691669b07e_53 x = .criminal ↔ supported check_a6691669b07e_53 x :=
  supported_iff check_a6691669b07e_53 x
example : tests check_a6691669b07e_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3534dd3b7ce_58 : Rule := ⟨"e3534dd3b7ce_58", .criminal, "构成犯罪的"⟩
theorem rule_e3534dd3b7ce_58 (x : Evidence) :
    review check_e3534dd3b7ce_58 x = .criminal ↔ supported check_e3534dd3b7ce_58 x :=
  supported_iff check_e3534dd3b7ce_58 x
example : tests check_e3534dd3b7ce_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_612dcd9a0340_41 : Rule := ⟨"612dcd9a0340_41", .criminal, "构成犯罪的"⟩
theorem rule_612dcd9a0340_41 (x : Evidence) :
    review check_612dcd9a0340_41 x = .criminal ↔ supported check_612dcd9a0340_41 x :=
  supported_iff check_612dcd9a0340_41 x
example : tests check_612dcd9a0340_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41ab8e815aa6_55 : Rule := ⟨"41ab8e815aa6_55", .criminal, "构成犯罪的"⟩
theorem rule_41ab8e815aa6_55 (x : Evidence) :
    review check_41ab8e815aa6_55 x = .criminal ↔ supported check_41ab8e815aa6_55 x :=
  supported_iff check_41ab8e815aa6_55 x
example : tests check_41ab8e815aa6_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac36e71ba5c1_57 : Rule := ⟨"ac36e71ba5c1_57", .criminal, "构成犯罪的"⟩
theorem rule_ac36e71ba5c1_57 (x : Evidence) :
    review check_ac36e71ba5c1_57 x = .criminal ↔ supported check_ac36e71ba5c1_57 x :=
  supported_iff check_ac36e71ba5c1_57 x
example : tests check_ac36e71ba5c1_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b65dfe32da79_56 : Rule := ⟨"b65dfe32da79_56", .criminal, "构成犯罪的"⟩
theorem rule_b65dfe32da79_56 (x : Evidence) :
    review check_b65dfe32da79_56 x = .criminal ↔ supported check_b65dfe32da79_56 x :=
  supported_iff check_b65dfe32da79_56 x
example : tests check_b65dfe32da79_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b778cd6cc46_52 : Rule := ⟨"0b778cd6cc46_52", .criminal, "构成犯罪的"⟩
theorem rule_0b778cd6cc46_52 (x : Evidence) :
    review check_0b778cd6cc46_52 x = .criminal ↔ supported check_0b778cd6cc46_52 x :=
  supported_iff check_0b778cd6cc46_52 x
example : tests check_0b778cd6cc46_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b778cd6cc46_53 : Rule := ⟨"0b778cd6cc46_53", .criminal, "构成犯罪的"⟩
theorem rule_0b778cd6cc46_53 (x : Evidence) :
    review check_0b778cd6cc46_53 x = .criminal ↔ supported check_0b778cd6cc46_53 x :=
  supported_iff check_0b778cd6cc46_53 x
example : tests check_0b778cd6cc46_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8714c60de370_52 : Rule := ⟨"8714c60de370_52", .criminal, "构成犯罪的"⟩
theorem rule_8714c60de370_52 (x : Evidence) :
    review check_8714c60de370_52 x = .criminal ↔ supported check_8714c60de370_52 x :=
  supported_iff check_8714c60de370_52 x
example : tests check_8714c60de370_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0eebf2a4b94_49 : Rule := ⟨"a0eebf2a4b94_49", .criminal, "构成犯罪的"⟩
theorem rule_a0eebf2a4b94_49 (x : Evidence) :
    review check_a0eebf2a4b94_49 x = .criminal ↔ supported check_a0eebf2a4b94_49 x :=
  supported_iff check_a0eebf2a4b94_49 x
example : tests check_a0eebf2a4b94_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0eebf2a4b94_51 : Rule := ⟨"a0eebf2a4b94_51", .criminal, "构成犯罪的"⟩
theorem rule_a0eebf2a4b94_51 (x : Evidence) :
    review check_a0eebf2a4b94_51 x = .criminal ↔ supported check_a0eebf2a4b94_51 x :=
  supported_iff check_a0eebf2a4b94_51 x
example : tests check_a0eebf2a4b94_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0eebf2a4b94_53 : Rule := ⟨"a0eebf2a4b94_53", .criminal, "构成犯罪的"⟩
theorem rule_a0eebf2a4b94_53 (x : Evidence) :
    review check_a0eebf2a4b94_53 x = .criminal ↔ supported check_a0eebf2a4b94_53 x :=
  supported_iff check_a0eebf2a4b94_53 x
example : tests check_a0eebf2a4b94_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997d26a5c758_34 : Rule := ⟨"997d26a5c758_34", .criminal, "构成犯罪的"⟩
theorem rule_997d26a5c758_34 (x : Evidence) :
    review check_997d26a5c758_34 x = .criminal ↔ supported check_997d26a5c758_34 x :=
  supported_iff check_997d26a5c758_34 x
example : tests check_997d26a5c758_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997d26a5c758_36 : Rule := ⟨"997d26a5c758_36", .criminal, "构成犯罪的"⟩
theorem rule_997d26a5c758_36 (x : Evidence) :
    review check_997d26a5c758_36 x = .criminal ↔ supported check_997d26a5c758_36 x :=
  supported_iff check_997d26a5c758_36 x
example : tests check_997d26a5c758_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b90049f13c7_45 : Rule := ⟨"0b90049f13c7_45", .criminal, "构成犯罪的"⟩
theorem rule_0b90049f13c7_45 (x : Evidence) :
    review check_0b90049f13c7_45 x = .criminal ↔ supported check_0b90049f13c7_45 x :=
  supported_iff check_0b90049f13c7_45 x
example : tests check_0b90049f13c7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c8722aaca1a0_42 : Rule := ⟨"c8722aaca1a0_42", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_c8722aaca1a0_42 (x : Evidence) :
    review check_c8722aaca1a0_42 x = .follow ↔ supported check_c8722aaca1a0_42 x :=
  supported_iff check_c8722aaca1a0_42 x
example : tests check_c8722aaca1a0_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bad29c58b597_34 : Rule := ⟨"bad29c58b597_34", .criminal, "构成犯罪的"⟩
theorem rule_bad29c58b597_34 (x : Evidence) :
    review check_bad29c58b597_34 x = .criminal ↔ supported check_bad29c58b597_34 x :=
  supported_iff check_bad29c58b597_34 x
example : tests check_bad29c58b597_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9398348b5efe_44 : Rule := ⟨"9398348b5efe_44", .criminal, "构成犯罪的"⟩
theorem rule_9398348b5efe_44 (x : Evidence) :
    review check_9398348b5efe_44 x = .criminal ↔ supported check_9398348b5efe_44 x :=
  supported_iff check_9398348b5efe_44 x
example : tests check_9398348b5efe_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13a0435d95ff_31 : Rule := ⟨"13a0435d95ff_31", .criminal, "构成犯罪的"⟩
theorem rule_13a0435d95ff_31 (x : Evidence) :
    review check_13a0435d95ff_31 x = .criminal ↔ supported check_13a0435d95ff_31 x :=
  supported_iff check_13a0435d95ff_31 x
example : tests check_13a0435d95ff_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13a0435d95ff_32 : Rule := ⟨"13a0435d95ff_32", .criminal, "构成犯罪的"⟩
theorem rule_13a0435d95ff_32 (x : Evidence) :
    review check_13a0435d95ff_32 x = .criminal ↔ supported check_13a0435d95ff_32 x :=
  supported_iff check_13a0435d95ff_32 x
example : tests check_13a0435d95ff_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9058c6e11002_163 : Rule := ⟨"9058c6e11002_163", .criminal, "构成犯罪的"⟩
theorem rule_9058c6e11002_163 (x : Evidence) :
    review check_9058c6e11002_163 x = .criminal ↔ supported check_9058c6e11002_163 x :=
  supported_iff check_9058c6e11002_163 x
example : tests check_9058c6e11002_163 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第四十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4f7a9ca15ba2_40 : Rule := ⟨"4f7a9ca15ba2_40", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4f7a9ca15ba2_40 (x : Evidence) :
    review check_4f7a9ca15ba2_40 x = .follow ↔ supported check_4f7a9ca15ba2_40 x :=
  supported_iff check_4f7a9ca15ba2_40 x
example : tests check_4f7a9ca15ba2_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f7a9ca15ba2_44 : Rule := ⟨"4f7a9ca15ba2_44", .criminal, "构成犯罪的"⟩
theorem rule_4f7a9ca15ba2_44 (x : Evidence) :
    review check_4f7a9ca15ba2_44 x = .criminal ↔ supported check_4f7a9ca15ba2_44 x :=
  supported_iff check_4f7a9ca15ba2_44 x
example : tests check_4f7a9ca15ba2_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_07f71b14e6f5_51 : Rule := ⟨"07f71b14e6f5_51", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_07f71b14e6f5_51 (x : Evidence) :
    review check_07f71b14e6f5_51 x = .follow ↔ supported check_07f71b14e6f5_51 x :=
  supported_iff check_07f71b14e6f5_51 x
example : tests check_07f71b14e6f5_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_b2882868ba6d_34 : Rule := ⟨"b2882868ba6d_34", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_b2882868ba6d_34 (x : Evidence) :
    review check_b2882868ba6d_34 x = .follow ↔ supported check_b2882868ba6d_34 x :=
  supported_iff check_b2882868ba6d_34 x
example : tests check_b2882868ba6d_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0da37261e464_43 : Rule := ⟨"0da37261e464_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0da37261e464_43 (x : Evidence) :
    review check_0da37261e464_43 x = .follow ↔ supported check_0da37261e464_43 x :=
  supported_iff check_0da37261e464_43 x
example : tests check_0da37261e464_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0da37261e464_47 : Rule := ⟨"0da37261e464_47", .criminal, "构成犯罪的"⟩
theorem rule_0da37261e464_47 (x : Evidence) :
    review check_0da37261e464_47 x = .criminal ↔ supported check_0da37261e464_47 x :=
  supported_iff check_0da37261e464_47 x
example : tests check_0da37261e464_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第七十八条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_ea992f929534_78 : Rule := ⟨"ea992f929534_78", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_ea992f929534_78 (x : Evidence) :
    review check_ea992f929534_78 x = .follow ↔ supported check_ea992f929534_78 x :=
  supported_iff check_ea992f929534_78 x
example : tests check_ea992f929534_78 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_ea992f929534_86 : Rule := ⟨"ea992f929534_86", .criminal, "构成犯罪的"⟩
theorem rule_ea992f929534_86 (x : Evidence) :
    review check_ea992f929534_86 x = .criminal ↔ supported check_ea992f929534_86 x :=
  supported_iff check_ea992f929534_86 x
example : tests check_ea992f929534_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第六十九条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_11c787d5efb1_69 : Rule := ⟨"11c787d5efb1_69", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_11c787d5efb1_69 (x : Evidence) :
    review check_11c787d5efb1_69 x = .follow ↔ supported check_11c787d5efb1_69 x :=
  supported_iff check_11c787d5efb1_69 x
example : tests check_11c787d5efb1_69 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_11c787d5efb1_73 : Rule := ⟨"11c787d5efb1_73", .criminal, "构成犯罪的"⟩
theorem rule_11c787d5efb1_73 (x : Evidence) :
    review check_11c787d5efb1_73 x = .criminal ↔ supported check_11c787d5efb1_73 x :=
  supported_iff check_11c787d5efb1_73 x
example : tests check_11c787d5efb1_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bfbcb0f3f29_58 : Rule := ⟨"9bfbcb0f3f29_58", .criminal, "构成犯罪的"⟩
theorem rule_9bfbcb0f3f29_58 (x : Evidence) :
    review check_9bfbcb0f3f29_58 x = .criminal ↔ supported check_9bfbcb0f3f29_58 x :=
  supported_iff check_9bfbcb0f3f29_58 x
example : tests check_9bfbcb0f3f29_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bfbcb0f3f29_64 : Rule := ⟨"9bfbcb0f3f29_64", .criminal, "构成犯罪的"⟩
theorem rule_9bfbcb0f3f29_64 (x : Evidence) :
    review check_9bfbcb0f3f29_64 x = .criminal ↔ supported check_9bfbcb0f3f29_64 x :=
  supported_iff check_9bfbcb0f3f29_64 x
example : tests check_9bfbcb0f3f29_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb938474e9d3_38 : Rule := ⟨"cb938474e9d3_38", .criminal, "构成犯罪的"⟩
theorem rule_cb938474e9d3_38 (x : Evidence) :
    review check_cb938474e9d3_38 x = .criminal ↔ supported check_cb938474e9d3_38 x :=
  supported_iff check_cb938474e9d3_38 x
example : tests check_cb938474e9d3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第五十七条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_3dd2126df802_57 : Rule := ⟨"3dd2126df802_57", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_3dd2126df802_57 (x : Evidence) :
    review check_3dd2126df802_57 x = .follow ↔ supported check_3dd2126df802_57 x :=
  supported_iff check_3dd2126df802_57 x
example : tests check_3dd2126df802_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dd2126df802_62 : Rule := ⟨"3dd2126df802_62", .criminal, "构成犯罪的"⟩
theorem rule_3dd2126df802_62 (x : Evidence) :
    review check_3dd2126df802_62 x = .criminal ↔ supported check_3dd2126df802_62 x :=
  supported_iff check_3dd2126df802_62 x
example : tests check_3dd2126df802_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d9f6219c5c9a_42 : Rule := ⟨"d9f6219c5c9a_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d9f6219c5c9a_42 (x : Evidence) :
    review check_d9f6219c5c9a_42 x = .follow ↔ supported check_d9f6219c5c9a_42 x :=
  supported_iff check_d9f6219c5c9a_42 x
example : tests check_d9f6219c5c9a_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9f6219c5c9a_43 : Rule := ⟨"d9f6219c5c9a_43", .criminal, "构成犯罪的"⟩
theorem rule_d9f6219c5c9a_43 (x : Evidence) :
    review check_d9f6219c5c9a_43 x = .criminal ↔ supported check_d9f6219c5c9a_43 x :=
  supported_iff check_d9f6219c5c9a_43 x
example : tests check_d9f6219c5c9a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_f7c43b52ef60_55 : Rule := ⟨"f7c43b52ef60_55", .administrative, "对违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_f7c43b52ef60_55 (x : Evidence) :
    review check_f7c43b52ef60_55 x = .follow ↔ supported check_f7c43b52ef60_55 x :=
  supported_iff check_f7c43b52ef60_55 x
example : tests check_f7c43b52ef60_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7c43b52ef60_67 : Rule := ⟨"f7c43b52ef60_67", .criminal, "构成犯罪的"⟩
theorem rule_f7c43b52ef60_67 (x : Evidence) :
    review check_f7c43b52ef60_67 x = .criminal ↔ supported check_f7c43b52ef60_67 x :=
  supported_iff check_f7c43b52ef60_67 x
example : tests check_f7c43b52ef60_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3744af96fb70_42 : Rule := ⟨"3744af96fb70_42", .criminal, "构成犯罪的"⟩
theorem rule_3744af96fb70_42 (x : Evidence) :
    review check_3744af96fb70_42 x = .criminal ↔ supported check_3744af96fb70_42 x :=
  supported_iff check_3744af96fb70_42 x
example : tests check_3744af96fb70_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5104edbc44a2_17 : Rule := ⟨"5104edbc44a2_17", .criminal, "构成犯罪的"⟩
theorem rule_5104edbc44a2_17 (x : Evidence) :
    review check_5104edbc44a2_17 x = .criminal ↔ supported check_5104edbc44a2_17 x :=
  supported_iff check_5104edbc44a2_17 x
example : tests check_5104edbc44a2_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7456336c1af2_54 : Rule := ⟨"7456336c1af2_54", .criminal, "构成犯罪的"⟩
theorem rule_7456336c1af2_54 (x : Evidence) :
    review check_7456336c1af2_54 x = .criminal ↔ supported check_7456336c1af2_54 x :=
  supported_iff check_7456336c1af2_54 x
example : tests check_7456336c1af2_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7456336c1af2_56 : Rule := ⟨"7456336c1af2_56", .criminal, "构成犯罪的"⟩
theorem rule_7456336c1af2_56 (x : Evidence) :
    review check_7456336c1af2_56 x = .criminal ↔ supported check_7456336c1af2_56 x :=
  supported_iff check_7456336c1af2_56 x
example : tests check_7456336c1af2_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7456336c1af2_57 : Rule := ⟨"7456336c1af2_57", .criminal, "构成犯罪的"⟩
theorem rule_7456336c1af2_57 (x : Evidence) :
    review check_7456336c1af2_57 x = .criminal ↔ supported check_7456336c1af2_57 x :=
  supported_iff check_7456336c1af2_57 x
example : tests check_7456336c1af2_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e484e80ff537_52 : Rule := ⟨"e484e80ff537_52", .criminal, "构成犯罪的"⟩
theorem rule_e484e80ff537_52 (x : Evidence) :
    review check_e484e80ff537_52 x = .criminal ↔ supported check_e484e80ff537_52 x :=
  supported_iff check_e484e80ff537_52 x
example : tests check_e484e80ff537_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第六十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_62d68ff1a1b0_69 : Rule := ⟨"62d68ff1a1b0_69", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_62d68ff1a1b0_69 (x : Evidence) :
    review check_62d68ff1a1b0_69 x = .follow ↔ supported check_62d68ff1a1b0_69 x :=
  supported_iff check_62d68ff1a1b0_69 x
example : tests check_62d68ff1a1b0_69 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62d68ff1a1b0_78 : Rule := ⟨"62d68ff1a1b0_78", .criminal, "构成犯罪的"⟩
theorem rule_62d68ff1a1b0_78 (x : Evidence) :
    review check_62d68ff1a1b0_78 x = .criminal ↔ supported check_62d68ff1a1b0_78 x :=
  supported_iff check_62d68ff1a1b0_78 x
example : tests check_62d68ff1a1b0_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a254412145f_52 : Rule := ⟨"2a254412145f_52", .criminal, "构成犯罪的"⟩
theorem rule_2a254412145f_52 (x : Evidence) :
    review check_2a254412145f_52 x = .criminal ↔ supported check_2a254412145f_52 x :=
  supported_iff check_2a254412145f_52 x
example : tests check_2a254412145f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
