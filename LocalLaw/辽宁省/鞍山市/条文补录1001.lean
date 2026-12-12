import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_9f8125b16bc6_30 : Rule := ⟨"9f8125b16bc6_30", .criminal, "构成犯罪的"⟩
theorem rule_9f8125b16bc6_30 (x : Evidence) :
    review check_9f8125b16bc6_30 x = .criminal ↔ supported check_9f8125b16bc6_30 x :=
  supported_iff check_9f8125b16bc6_30 x
example : tests check_9f8125b16bc6_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb0a7a86f671_23 : Rule := ⟨"cb0a7a86f671_23", .criminal, "构成犯罪的"⟩
theorem rule_cb0a7a86f671_23 (x : Evidence) :
    review check_cb0a7a86f671_23 x = .criminal ↔ supported check_cb0a7a86f671_23 x :=
  supported_iff check_cb0a7a86f671_23 x
example : tests check_cb0a7a86f671_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57c46b0142f8_50 : Rule := ⟨"57c46b0142f8_50", .criminal, "构成犯罪的"⟩
theorem rule_57c46b0142f8_50 (x : Evidence) :
    review check_57c46b0142f8_50 x = .criminal ↔ supported check_57c46b0142f8_50 x :=
  supported_iff check_57c46b0142f8_50 x
example : tests check_57c46b0142f8_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57c46b0142f8_59 : Rule := ⟨"57c46b0142f8_59", .criminal, "构成犯罪的"⟩
theorem rule_57c46b0142f8_59 (x : Evidence) :
    review check_57c46b0142f8_59 x = .criminal ↔ supported check_57c46b0142f8_59 x :=
  supported_iff check_57c46b0142f8_59 x
example : tests check_57c46b0142f8_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第三十六条（节选）　违反本条例规定，法律、法规有规定的，从其规定；
法律法规转致
-/
def check_320040013689_36 : Rule := ⟨"320040013689_36", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_320040013689_36 (x : Evidence) :
    review check_320040013689_36 x = .follow ↔ supported check_320040013689_36 x :=
  supported_iff check_320040013689_36 x
example : tests check_320040013689_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04c0d6be4552_45 : Rule := ⟨"04c0d6be4552_45", .criminal, "构成犯罪的"⟩
theorem rule_04c0d6be4552_45 (x : Evidence) :
    review check_04c0d6be4552_45 x = .criminal ↔ supported check_04c0d6be4552_45 x :=
  supported_iff check_04c0d6be4552_45 x
example : tests check_04c0d6be4552_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04c0d6be4552_46 : Rule := ⟨"04c0d6be4552_46", .criminal, "构成犯罪的"⟩
theorem rule_04c0d6be4552_46 (x : Evidence) :
    review check_04c0d6be4552_46 x = .criminal ↔ supported check_04c0d6be4552_46 x :=
  supported_iff check_04c0d6be4552_46 x
example : tests check_04c0d6be4552_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b7d940cc60a_42 : Rule := ⟨"0b7d940cc60a_42", .criminal, "构成犯罪的"⟩
theorem rule_0b7d940cc60a_42 (x : Evidence) :
    review check_0b7d940cc60a_42 x = .criminal ↔ supported check_0b7d940cc60a_42 x :=
  supported_iff check_0b7d940cc60a_42 x
example : tests check_0b7d940cc60a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b94fc1686d07_30 : Rule := ⟨"b94fc1686d07_30", .criminal, "构成犯罪的"⟩
theorem rule_b94fc1686d07_30 (x : Evidence) :
    review check_b94fc1686d07_30 x = .criminal ↔ supported check_b94fc1686d07_30 x :=
  supported_iff check_b94fc1686d07_30 x
example : tests check_b94fc1686d07_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第三十一条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b94fc1686d07_31 : Rule := ⟨"b94fc1686d07_31", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b94fc1686d07_31 (x : Evidence) :
    review check_b94fc1686d07_31 x = .follow ↔ supported check_b94fc1686d07_31 x :=
  supported_iff check_b94fc1686d07_31 x
example : tests check_b94fc1686d07_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_8474f0cee302_58 : Rule := ⟨"8474f0cee302_58", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_8474f0cee302_58 (x : Evidence) :
    review check_8474f0cee302_58 x = .follow ↔ supported check_8474f0cee302_58 x :=
  supported_iff check_8474f0cee302_58 x
example : tests check_8474f0cee302_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6151985deb4_45 : Rule := ⟨"b6151985deb4_45", .criminal, "构成犯罪的"⟩
theorem rule_b6151985deb4_45 (x : Evidence) :
    review check_b6151985deb4_45 x = .criminal ↔ supported check_b6151985deb4_45 x :=
  supported_iff check_b6151985deb4_45 x
example : tests check_b6151985deb4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d40a66d9fc36_41 : Rule := ⟨"d40a66d9fc36_41", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d40a66d9fc36_41 (x : Evidence) :
    review check_d40a66d9fc36_41 x = .follow ↔ supported check_d40a66d9fc36_41 x :=
  supported_iff check_d40a66d9fc36_41 x
example : tests check_d40a66d9fc36_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b88db53c693_29 : Rule := ⟨"2b88db53c693_29", .criminal, "构成犯罪的"⟩
theorem rule_2b88db53c693_29 (x : Evidence) :
    review check_2b88db53c693_29 x = .criminal ↔ supported check_2b88db53c693_29 x :=
  supported_iff check_2b88db53c693_29 x
example : tests check_2b88db53c693_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1296230f444_48 : Rule := ⟨"b1296230f444_48", .criminal, "构成犯罪的"⟩
theorem rule_b1296230f444_48 (x : Evidence) :
    review check_b1296230f444_48 x = .criminal ↔ supported check_b1296230f444_48 x :=
  supported_iff check_b1296230f444_48 x
example : tests check_b1296230f444_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88c5a80c8c16_47 : Rule := ⟨"88c5a80c8c16_47", .criminal, "构成犯罪的"⟩
theorem rule_88c5a80c8c16_47 (x : Evidence) :
    review check_88c5a80c8c16_47 x = .criminal ↔ supported check_88c5a80c8c16_47 x :=
  supported_iff check_88c5a80c8c16_47 x
example : tests check_88c5a80c8c16_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_6b4fdfd03549_37 : Rule := ⟨"6b4fdfd03549_37", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_6b4fdfd03549_37 (x : Evidence) :
    review check_6b4fdfd03549_37 x = .follow ↔ supported check_6b4fdfd03549_37 x :=
  supported_iff check_6b4fdfd03549_37 x
example : tests check_6b4fdfd03549_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b4fdfd03549_41 : Rule := ⟨"6b4fdfd03549_41", .criminal, "构成犯罪的"⟩
theorem rule_6b4fdfd03549_41 (x : Evidence) :
    review check_6b4fdfd03549_41 x = .criminal ↔ supported check_6b4fdfd03549_41 x :=
  supported_iff check_6b4fdfd03549_41 x
example : tests check_6b4fdfd03549_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4e0bb8463de4_30 : Rule := ⟨"4e0bb8463de4_30", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4e0bb8463de4_30 (x : Evidence) :
    review check_4e0bb8463de4_30 x = .follow ↔ supported check_4e0bb8463de4_30 x :=
  supported_iff check_4e0bb8463de4_30 x
example : tests check_4e0bb8463de4_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cab53316512f_28 : Rule := ⟨"cab53316512f_28", .criminal, "构成犯罪的"⟩
theorem rule_cab53316512f_28 (x : Evidence) :
    review check_cab53316512f_28 x = .criminal ↔ supported check_cab53316512f_28 x :=
  supported_iff check_cab53316512f_28 x
example : tests check_cab53316512f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ef32c379922_12 : Rule := ⟨"4ef32c379922_12", .criminal, "构成犯罪的"⟩
theorem rule_4ef32c379922_12 (x : Evidence) :
    review check_4ef32c379922_12 x = .criminal ↔ supported check_4ef32c379922_12 x :=
  supported_iff check_4ef32c379922_12 x
example : tests check_4ef32c379922_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa3276c16b72_51 : Rule := ⟨"fa3276c16b72_51", .criminal, "构成犯罪的"⟩
theorem rule_fa3276c16b72_51 (x : Evidence) :
    review check_fa3276c16b72_51 x = .criminal ↔ supported check_fa3276c16b72_51 x :=
  supported_iff check_fa3276c16b72_51 x
example : tests check_fa3276c16b72_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9b6e26766b2_24 : Rule := ⟨"f9b6e26766b2_24", .criminal, "构成犯罪的"⟩
theorem rule_f9b6e26766b2_24 (x : Evidence) :
    review check_f9b6e26766b2_24 x = .criminal ↔ supported check_f9b6e26766b2_24 x :=
  supported_iff check_f9b6e26766b2_24 x
example : tests check_f9b6e26766b2_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
