import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_277ff1d04d15_29 : Rule := ⟨"277ff1d04d15_29", .criminal, "构成犯罪的"⟩
theorem rule_277ff1d04d15_29 (x : Evidence) :
    review check_277ff1d04d15_29 x = .criminal ↔ supported check_277ff1d04d15_29 x :=
  supported_iff check_277ff1d04d15_29 x
example : tests check_277ff1d04d15_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_143a44566586_36 : Rule := ⟨"143a44566586_36", .criminal, "构成犯罪的"⟩
theorem rule_143a44566586_36 (x : Evidence) :
    review check_143a44566586_36 x = .criminal ↔ supported check_143a44566586_36 x :=
  supported_iff check_143a44566586_36 x
example : tests check_143a44566586_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_143a44566586_37 : Rule := ⟨"143a44566586_37", .criminal, "构成犯罪的"⟩
theorem rule_143a44566586_37 (x : Evidence) :
    review check_143a44566586_37 x = .criminal ↔ supported check_143a44566586_37 x :=
  supported_iff check_143a44566586_37 x
example : tests check_143a44566586_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab9b3469abc2_36 : Rule := ⟨"ab9b3469abc2_36", .criminal, "构成犯罪的"⟩
theorem rule_ab9b3469abc2_36 (x : Evidence) :
    review check_ab9b3469abc2_36 x = .criminal ↔ supported check_ab9b3469abc2_36 x :=
  supported_iff check_ab9b3469abc2_36 x
example : tests check_ab9b3469abc2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab9b3469abc2_40 : Rule := ⟨"ab9b3469abc2_40", .criminal, "构成犯罪的"⟩
theorem rule_ab9b3469abc2_40 (x : Evidence) :
    review check_ab9b3469abc2_40 x = .criminal ↔ supported check_ab9b3469abc2_40 x :=
  supported_iff check_ab9b3469abc2_40 x
example : tests check_ab9b3469abc2_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbb1087d55a0_50 : Rule := ⟨"fbb1087d55a0_50", .criminal, "构成犯罪的"⟩
theorem rule_fbb1087d55a0_50 (x : Evidence) :
    review check_fbb1087d55a0_50 x = .criminal ↔ supported check_fbb1087d55a0_50 x :=
  supported_iff check_fbb1087d55a0_50 x
example : tests check_fbb1087d55a0_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbb1087d55a0_52 : Rule := ⟨"fbb1087d55a0_52", .criminal, "构成犯罪的"⟩
theorem rule_fbb1087d55a0_52 (x : Evidence) :
    review check_fbb1087d55a0_52 x = .criminal ↔ supported check_fbb1087d55a0_52 x :=
  supported_iff check_fbb1087d55a0_52 x
example : tests check_fbb1087d55a0_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbb1087d55a0_53 : Rule := ⟨"fbb1087d55a0_53", .criminal, "构成犯罪的"⟩
theorem rule_fbb1087d55a0_53 (x : Evidence) :
    review check_fbb1087d55a0_53 x = .criminal ↔ supported check_fbb1087d55a0_53 x :=
  supported_iff check_fbb1087d55a0_53 x
example : tests check_fbb1087d55a0_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3e6db7db8c6_41 : Rule := ⟨"e3e6db7db8c6_41", .criminal, "构成犯罪的"⟩
theorem rule_e3e6db7db8c6_41 (x : Evidence) :
    review check_e3e6db7db8c6_41 x = .criminal ↔ supported check_e3e6db7db8c6_41 x :=
  supported_iff check_e3e6db7db8c6_41 x
example : tests check_e3e6db7db8c6_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3e6db7db8c6_45 : Rule := ⟨"e3e6db7db8c6_45", .criminal, "构成犯罪的"⟩
theorem rule_e3e6db7db8c6_45 (x : Evidence) :
    review check_e3e6db7db8c6_45 x = .criminal ↔ supported check_e3e6db7db8c6_45 x :=
  supported_iff check_e3e6db7db8c6_45 x
example : tests check_e3e6db7db8c6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa3fb0c3dd9d_41 : Rule := ⟨"aa3fb0c3dd9d_41", .criminal, "构成犯罪的"⟩
theorem rule_aa3fb0c3dd9d_41 (x : Evidence) :
    review check_aa3fb0c3dd9d_41 x = .criminal ↔ supported check_aa3fb0c3dd9d_41 x :=
  supported_iff check_aa3fb0c3dd9d_41 x
example : tests check_aa3fb0c3dd9d_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa3fb0c3dd9d_43 : Rule := ⟨"aa3fb0c3dd9d_43", .criminal, "构成犯罪的"⟩
theorem rule_aa3fb0c3dd9d_43 (x : Evidence) :
    review check_aa3fb0c3dd9d_43 x = .criminal ↔ supported check_aa3fb0c3dd9d_43 x :=
  supported_iff check_aa3fb0c3dd9d_43 x
example : tests check_aa3fb0c3dd9d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa3fb0c3dd9d_46 : Rule := ⟨"aa3fb0c3dd9d_46", .criminal, "构成犯罪的"⟩
theorem rule_aa3fb0c3dd9d_46 (x : Evidence) :
    review check_aa3fb0c3dd9d_46 x = .criminal ↔ supported check_aa3fb0c3dd9d_46 x :=
  supported_iff check_aa3fb0c3dd9d_46 x
example : tests check_aa3fb0c3dd9d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa3fb0c3dd9d_49 : Rule := ⟨"aa3fb0c3dd9d_49", .criminal, "构成犯罪的"⟩
theorem rule_aa3fb0c3dd9d_49 (x : Evidence) :
    review check_aa3fb0c3dd9d_49 x = .criminal ↔ supported check_aa3fb0c3dd9d_49 x :=
  supported_iff check_aa3fb0c3dd9d_49 x
example : tests check_aa3fb0c3dd9d_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_70f79fc066e5_27 : Rule := ⟨"70f79fc066e5_27", .judicial, "构成犯罪的"⟩
theorem rule_70f79fc066e5_27 (x : Evidence) :
    review check_70f79fc066e5_27 x = .judicial ↔ supported check_70f79fc066e5_27 x :=
  supported_iff check_70f79fc066e5_27 x
example : tests check_70f79fc066e5_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_7193f0a2cdcc_38 : Rule := ⟨"7193f0a2cdcc_38", .regulations, "法律、法规另有规定的"⟩
theorem rule_7193f0a2cdcc_38 (x : Evidence) :
    review check_7193f0a2cdcc_38 x = .follow ↔ supported check_7193f0a2cdcc_38 x :=
  supported_iff check_7193f0a2cdcc_38 x
example : tests check_7193f0a2cdcc_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7193f0a2cdcc_43 : Rule := ⟨"7193f0a2cdcc_43", .criminal, "构成犯罪的"⟩
theorem rule_7193f0a2cdcc_43 (x : Evidence) :
    review check_7193f0a2cdcc_43 x = .criminal ↔ supported check_7193f0a2cdcc_43 x :=
  supported_iff check_7193f0a2cdcc_43 x
example : tests check_7193f0a2cdcc_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_deb1de553f84_72 : Rule := ⟨"deb1de553f84_72", .criminal, "构成犯罪的"⟩
theorem rule_deb1de553f84_72 (x : Evidence) :
    review check_deb1de553f84_72 x = .criminal ↔ supported check_deb1de553f84_72 x :=
  supported_iff check_deb1de553f84_72 x
example : tests check_deb1de553f84_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_429505fb179b_64 : Rule := ⟨"429505fb179b_64", .criminal, "构成犯罪的"⟩
theorem rule_429505fb179b_64 (x : Evidence) :
    review check_429505fb179b_64 x = .criminal ↔ supported check_429505fb179b_64 x :=
  supported_iff check_429505fb179b_64 x
example : tests check_429505fb179b_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d9c457ca49c_72 : Rule := ⟨"9d9c457ca49c_72", .criminal, "构成犯罪的"⟩
theorem rule_9d9c457ca49c_72 (x : Evidence) :
    review check_9d9c457ca49c_72 x = .criminal ↔ supported check_9d9c457ca49c_72 x :=
  supported_iff check_9d9c457ca49c_72 x
example : tests check_9d9c457ca49c_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64a2967834fa_58 : Rule := ⟨"64a2967834fa_58", .criminal, "构成犯罪的"⟩
theorem rule_64a2967834fa_58 (x : Evidence) :
    review check_64a2967834fa_58 x = .criminal ↔ supported check_64a2967834fa_58 x :=
  supported_iff check_64a2967834fa_58 x
example : tests check_64a2967834fa_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64a2967834fa_61 : Rule := ⟨"64a2967834fa_61", .criminal, "构成犯罪的"⟩
theorem rule_64a2967834fa_61 (x : Evidence) :
    review check_64a2967834fa_61 x = .criminal ↔ supported check_64a2967834fa_61 x :=
  supported_iff check_64a2967834fa_61 x
example : tests check_64a2967834fa_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61d81efdf0f2_30 : Rule := ⟨"61d81efdf0f2_30", .criminal, "构成犯罪的"⟩
theorem rule_61d81efdf0f2_30 (x : Evidence) :
    review check_61d81efdf0f2_30 x = .criminal ↔ supported check_61d81efdf0f2_30 x :=
  supported_iff check_61d81efdf0f2_30 x
example : tests check_61d81efdf0f2_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_ae25c5f531da_28 : Rule := ⟨"ae25c5f531da_28", .judicial, "构成犯罪的"⟩
theorem rule_ae25c5f531da_28 (x : Evidence) :
    review check_ae25c5f531da_28 x = .judicial ↔ supported check_ae25c5f531da_28 x :=
  supported_iff check_ae25c5f531da_28 x
example : tests check_ae25c5f531da_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ae25c5f531da_29 : Rule := ⟨"ae25c5f531da_29", .judicial, "构成犯罪的"⟩
theorem rule_ae25c5f531da_29 (x : Evidence) :
    review check_ae25c5f531da_29 x = .judicial ↔ supported check_ae25c5f531da_29 x :=
  supported_iff check_ae25c5f531da_29 x
example : tests check_ae25c5f531da_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24c136789d16_19 : Rule := ⟨"24c136789d16_19", .criminal, "构成犯罪的"⟩
theorem rule_24c136789d16_19 (x : Evidence) :
    review check_24c136789d16_19 x = .criminal ↔ supported check_24c136789d16_19 x :=
  supported_iff check_24c136789d16_19 x
example : tests check_24c136789d16_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24c136789d16_22 : Rule := ⟨"24c136789d16_22", .criminal, "构成犯罪的"⟩
theorem rule_24c136789d16_22 (x : Evidence) :
    review check_24c136789d16_22 x = .criminal ↔ supported check_24c136789d16_22 x :=
  supported_iff check_24c136789d16_22 x
example : tests check_24c136789d16_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24c136789d16_23 : Rule := ⟨"24c136789d16_23", .criminal, "构成犯罪的"⟩
theorem rule_24c136789d16_23 (x : Evidence) :
    review check_24c136789d16_23 x = .criminal ↔ supported check_24c136789d16_23 x :=
  supported_iff check_24c136789d16_23 x
example : tests check_24c136789d16_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c565a1d273ee_32 : Rule := ⟨"c565a1d273ee_32", .criminal, "构成犯罪的"⟩
theorem rule_c565a1d273ee_32 (x : Evidence) :
    review check_c565a1d273ee_32 x = .criminal ↔ supported check_c565a1d273ee_32 x :=
  supported_iff check_c565a1d273ee_32 x
example : tests check_c565a1d273ee_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c186aef0df5_48 : Rule := ⟨"9c186aef0df5_48", .criminal, "构成犯罪的"⟩
theorem rule_9c186aef0df5_48 (x : Evidence) :
    review check_9c186aef0df5_48 x = .criminal ↔ supported check_9c186aef0df5_48 x :=
  supported_iff check_9c186aef0df5_48 x
example : tests check_9c186aef0df5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c9ea1e6622f2_11 : Rule := ⟨"c9ea1e6622f2_11", .regulations, "法律、法规另有规定的"⟩
theorem rule_c9ea1e6622f2_11 (x : Evidence) :
    review check_c9ea1e6622f2_11 x = .follow ↔ supported check_c9ea1e6622f2_11 x :=
  supported_iff check_c9ea1e6622f2_11 x
example : tests check_c9ea1e6622f2_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9ea1e6622f2_77 : Rule := ⟨"c9ea1e6622f2_77", .criminal, "构成犯罪的"⟩
theorem rule_c9ea1e6622f2_77 (x : Evidence) :
    review check_c9ea1e6622f2_77 x = .criminal ↔ supported check_c9ea1e6622f2_77 x :=
  supported_iff check_c9ea1e6622f2_77 x
example : tests check_c9ea1e6622f2_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_917b78c19c03_38 : Rule := ⟨"917b78c19c03_38", .criminal, "构成犯罪的"⟩
theorem rule_917b78c19c03_38 (x : Evidence) :
    review check_917b78c19c03_38 x = .criminal ↔ supported check_917b78c19c03_38 x :=
  supported_iff check_917b78c19c03_38 x
example : tests check_917b78c19c03_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第六十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1ea097c8c981_62 : Rule := ⟨"1ea097c8c981_62", .judicial, "构成犯罪的"⟩
theorem rule_1ea097c8c981_62 (x : Evidence) :
    review check_1ea097c8c981_62 x = .judicial ↔ supported check_1ea097c8c981_62 x :=
  supported_iff check_1ea097c8c981_62 x
example : tests check_1ea097c8c981_62 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第六十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1ea097c8c981_63 : Rule := ⟨"1ea097c8c981_63", .judicial, "构成犯罪的"⟩
theorem rule_1ea097c8c981_63 (x : Evidence) :
    review check_1ea097c8c981_63 x = .judicial ↔ supported check_1ea097c8c981_63 x :=
  supported_iff check_1ea097c8c981_63 x
example : tests check_1ea097c8c981_63 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6308d9e71cf0_58 : Rule := ⟨"6308d9e71cf0_58", .criminal, "构成犯罪的"⟩
theorem rule_6308d9e71cf0_58 (x : Evidence) :
    review check_6308d9e71cf0_58 x = .criminal ↔ supported check_6308d9e71cf0_58 x :=
  supported_iff check_6308d9e71cf0_58 x
example : tests check_6308d9e71cf0_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_43c3ff0b4ddb_39 : Rule := ⟨"43c3ff0b4ddb_39", .judicial, "构成犯罪的"⟩
theorem rule_43c3ff0b4ddb_39 (x : Evidence) :
    review check_43c3ff0b4ddb_39 x = .judicial ↔ supported check_43c3ff0b4ddb_39 x :=
  supported_iff check_43c3ff0b4ddb_39 x
example : tests check_43c3ff0b4ddb_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第四十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_43c3ff0b4ddb_40 : Rule := ⟨"43c3ff0b4ddb_40", .judicial, "构成犯罪的"⟩
theorem rule_43c3ff0b4ddb_40 (x : Evidence) :
    review check_43c3ff0b4ddb_40 x = .judicial ↔ supported check_43c3ff0b4ddb_40 x :=
  supported_iff check_43c3ff0b4ddb_40 x
example : tests check_43c3ff0b4ddb_40 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c71cad8116bb_48 : Rule := ⟨"c71cad8116bb_48", .criminal, "构成犯罪的"⟩
theorem rule_c71cad8116bb_48 (x : Evidence) :
    review check_c71cad8116bb_48 x = .criminal ↔ supported check_c71cad8116bb_48 x :=
  supported_iff check_c71cad8116bb_48 x
example : tests check_c71cad8116bb_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48651fa8bb4e_41 : Rule := ⟨"48651fa8bb4e_41", .criminal, "构成犯罪的"⟩
theorem rule_48651fa8bb4e_41 (x : Evidence) :
    review check_48651fa8bb4e_41 x = .criminal ↔ supported check_48651fa8bb4e_41 x :=
  supported_iff check_48651fa8bb4e_41 x
example : tests check_48651fa8bb4e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6800c02fabb_46 : Rule := ⟨"b6800c02fabb_46", .criminal, "构成犯罪的"⟩
theorem rule_b6800c02fabb_46 (x : Evidence) :
    review check_b6800c02fabb_46 x = .criminal ↔ supported check_b6800c02fabb_46 x :=
  supported_iff check_b6800c02fabb_46 x
example : tests check_b6800c02fabb_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b6800c02fabb_48 : Rule := ⟨"b6800c02fabb_48", .criminal, "构成犯罪的"⟩
theorem rule_b6800c02fabb_48 (x : Evidence) :
    review check_b6800c02fabb_48 x = .criminal ↔ supported check_b6800c02fabb_48 x :=
  supported_iff check_b6800c02fabb_48 x
example : tests check_b6800c02fabb_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b2372de0ece_62 : Rule := ⟨"8b2372de0ece_62", .criminal, "构成犯罪的"⟩
theorem rule_8b2372de0ece_62 (x : Evidence) :
    review check_8b2372de0ece_62 x = .criminal ↔ supported check_8b2372de0ece_62 x :=
  supported_iff check_8b2372de0ece_62 x
example : tests check_8b2372de0ece_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b2372de0ece_66 : Rule := ⟨"8b2372de0ece_66", .criminal, "构成犯罪的"⟩
theorem rule_8b2372de0ece_66 (x : Evidence) :
    review check_8b2372de0ece_66 x = .criminal ↔ supported check_8b2372de0ece_66 x :=
  supported_iff check_8b2372de0ece_66 x
example : tests check_8b2372de0ece_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b2372de0ece_68 : Rule := ⟨"8b2372de0ece_68", .criminal, "构成犯罪的"⟩
theorem rule_8b2372de0ece_68 (x : Evidence) :
    review check_8b2372de0ece_68 x = .criminal ↔ supported check_8b2372de0ece_68 x :=
  supported_iff check_8b2372de0ece_68 x
example : tests check_8b2372de0ece_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b2372de0ece_70 : Rule := ⟨"8b2372de0ece_70", .criminal, "构成犯罪的"⟩
theorem rule_8b2372de0ece_70 (x : Evidence) :
    review check_8b2372de0ece_70 x = .criminal ↔ supported check_8b2372de0ece_70 x :=
  supported_iff check_8b2372de0ece_70 x
example : tests check_8b2372de0ece_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c883f548e4a_37 : Rule := ⟨"8c883f548e4a_37", .criminal, "构成犯罪的"⟩
theorem rule_8c883f548e4a_37 (x : Evidence) :
    review check_8c883f548e4a_37 x = .criminal ↔ supported check_8c883f548e4a_37 x :=
  supported_iff check_8c883f548e4a_37 x
example : tests check_8c883f548e4a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a705fd01a9b7_48 : Rule := ⟨"a705fd01a9b7_48", .criminal, "构成犯罪的"⟩
theorem rule_a705fd01a9b7_48 (x : Evidence) :
    review check_a705fd01a9b7_48 x = .criminal ↔ supported check_a705fd01a9b7_48 x :=
  supported_iff check_a705fd01a9b7_48 x
example : tests check_a705fd01a9b7_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_138cc67b1861_54 : Rule := ⟨"138cc67b1861_54", .criminal, "构成犯罪的"⟩
theorem rule_138cc67b1861_54 (x : Evidence) :
    review check_138cc67b1861_54 x = .criminal ↔ supported check_138cc67b1861_54 x :=
  supported_iff check_138cc67b1861_54 x
example : tests check_138cc67b1861_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_138cc67b1861_65 : Rule := ⟨"138cc67b1861_65", .criminal, "构成犯罪的"⟩
theorem rule_138cc67b1861_65 (x : Evidence) :
    review check_138cc67b1861_65 x = .criminal ↔ supported check_138cc67b1861_65 x :=
  supported_iff check_138cc67b1861_65 x
example : tests check_138cc67b1861_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d115a318d2bd_65 : Rule := ⟨"d115a318d2bd_65", .criminal, "构成犯罪的"⟩
theorem rule_d115a318d2bd_65 (x : Evidence) :
    review check_d115a318d2bd_65 x = .criminal ↔ supported check_d115a318d2bd_65 x :=
  supported_iff check_d115a318d2bd_65 x
example : tests check_d115a318d2bd_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4013dba9c85_61 : Rule := ⟨"f4013dba9c85_61", .criminal, "构成犯罪的"⟩
theorem rule_f4013dba9c85_61 (x : Evidence) :
    review check_f4013dba9c85_61 x = .criminal ↔ supported check_f4013dba9c85_61 x :=
  supported_iff check_f4013dba9c85_61 x
example : tests check_f4013dba9c85_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4013dba9c85_62 : Rule := ⟨"f4013dba9c85_62", .criminal, "构成犯罪的"⟩
theorem rule_f4013dba9c85_62 (x : Evidence) :
    review check_f4013dba9c85_62 x = .criminal ↔ supported check_f4013dba9c85_62 x :=
  supported_iff check_f4013dba9c85_62 x
example : tests check_f4013dba9c85_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09679902a487_42 : Rule := ⟨"09679902a487_42", .criminal, "构成犯罪的"⟩
theorem rule_09679902a487_42 (x : Evidence) :
    review check_09679902a487_42 x = .criminal ↔ supported check_09679902a487_42 x :=
  supported_iff check_09679902a487_42 x
example : tests check_09679902a487_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_725e4391ea74_52 : Rule := ⟨"725e4391ea74_52", .criminal, "构成犯罪的"⟩
theorem rule_725e4391ea74_52 (x : Evidence) :
    review check_725e4391ea74_52 x = .criminal ↔ supported check_725e4391ea74_52 x :=
  supported_iff check_725e4391ea74_52 x
example : tests check_725e4391ea74_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dda4074896c1_23 : Rule := ⟨"dda4074896c1_23", .criminal, "构成犯罪的"⟩
theorem rule_dda4074896c1_23 (x : Evidence) :
    review check_dda4074896c1_23 x = .criminal ↔ supported check_dda4074896c1_23 x :=
  supported_iff check_dda4074896c1_23 x
example : tests check_dda4074896c1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dda4074896c1_24 : Rule := ⟨"dda4074896c1_24", .criminal, "构成犯罪的"⟩
theorem rule_dda4074896c1_24 (x : Evidence) :
    review check_dda4074896c1_24 x = .criminal ↔ supported check_dda4074896c1_24 x :=
  supported_iff check_dda4074896c1_24 x
example : tests check_dda4074896c1_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b941546247ee_54 : Rule := ⟨"b941546247ee_54", .criminal, "构成犯罪的"⟩
theorem rule_b941546247ee_54 (x : Evidence) :
    review check_b941546247ee_54 x = .criminal ↔ supported check_b941546247ee_54 x :=
  supported_iff check_b941546247ee_54 x
example : tests check_b941546247ee_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b941546247ee_55 : Rule := ⟨"b941546247ee_55", .criminal, "构成犯罪的"⟩
theorem rule_b941546247ee_55 (x : Evidence) :
    review check_b941546247ee_55 x = .criminal ↔ supported check_b941546247ee_55 x :=
  supported_iff check_b941546247ee_55 x
example : tests check_b941546247ee_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14146639e4df_76 : Rule := ⟨"14146639e4df_76", .criminal, "构成犯罪的"⟩
theorem rule_14146639e4df_76 (x : Evidence) :
    review check_14146639e4df_76 x = .criminal ↔ supported check_14146639e4df_76 x :=
  supported_iff check_14146639e4df_76 x
example : tests check_14146639e4df_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_e298ba20766e_21 : Rule := ⟨"e298ba20766e_21", .regulations, "法律、法规另有规定的"⟩
theorem rule_e298ba20766e_21 (x : Evidence) :
    review check_e298ba20766e_21 x = .follow ↔ supported check_e298ba20766e_21 x :=
  supported_iff check_e298ba20766e_21 x
example : tests check_e298ba20766e_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e298ba20766e_66 : Rule := ⟨"e298ba20766e_66", .criminal, "构成犯罪的"⟩
theorem rule_e298ba20766e_66 (x : Evidence) :
    review check_e298ba20766e_66 x = .criminal ↔ supported check_e298ba20766e_66 x :=
  supported_iff check_e298ba20766e_66 x
example : tests check_e298ba20766e_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae33cec9d551_59 : Rule := ⟨"ae33cec9d551_59", .criminal, "构成犯罪的"⟩
theorem rule_ae33cec9d551_59 (x : Evidence) :
    review check_ae33cec9d551_59 x = .criminal ↔ supported check_ae33cec9d551_59 x :=
  supported_iff check_ae33cec9d551_59 x
example : tests check_ae33cec9d551_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d93acc19c5bc_53 : Rule := ⟨"d93acc19c5bc_53", .criminal, "构成犯罪的"⟩
theorem rule_d93acc19c5bc_53 (x : Evidence) :
    review check_d93acc19c5bc_53 x = .criminal ↔ supported check_d93acc19c5bc_53 x :=
  supported_iff check_d93acc19c5bc_53 x
example : tests check_d93acc19c5bc_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d93acc19c5bc_54 : Rule := ⟨"d93acc19c5bc_54", .criminal, "构成犯罪的"⟩
theorem rule_d93acc19c5bc_54 (x : Evidence) :
    review check_d93acc19c5bc_54 x = .criminal ↔ supported check_d93acc19c5bc_54 x :=
  supported_iff check_d93acc19c5bc_54 x
example : tests check_d93acc19c5bc_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997c5f3dffac_8 : Rule := ⟨"997c5f3dffac_8", .criminal, "构成犯罪的"⟩
theorem rule_997c5f3dffac_8 (x : Evidence) :
    review check_997c5f3dffac_8 x = .criminal ↔ supported check_997c5f3dffac_8 x :=
  supported_iff check_997c5f3dffac_8 x
example : tests check_997c5f3dffac_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_997c5f3dffac_9 : Rule := ⟨"997c5f3dffac_9", .criminal, "构成犯罪的"⟩
theorem rule_997c5f3dffac_9 (x : Evidence) :
    review check_997c5f3dffac_9 x = .criminal ↔ supported check_997c5f3dffac_9 x :=
  supported_iff check_997c5f3dffac_9 x
example : tests check_997c5f3dffac_9 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99e3e5a0c876_43 : Rule := ⟨"99e3e5a0c876_43", .criminal, "构成犯罪的"⟩
theorem rule_99e3e5a0c876_43 (x : Evidence) :
    review check_99e3e5a0c876_43 x = .criminal ↔ supported check_99e3e5a0c876_43 x :=
  supported_iff check_99e3e5a0c876_43 x
example : tests check_99e3e5a0c876_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d54a50f9525d_32 : Rule := ⟨"d54a50f9525d_32", .criminal, "构成犯罪的"⟩
theorem rule_d54a50f9525d_32 (x : Evidence) :
    review check_d54a50f9525d_32 x = .criminal ↔ supported check_d54a50f9525d_32 x :=
  supported_iff check_d54a50f9525d_32 x
example : tests check_d54a50f9525d_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4c967de3368c_34 : Rule := ⟨"4c967de3368c_34", .judicial, "构成犯罪的"⟩
theorem rule_4c967de3368c_34 (x : Evidence) :
    review check_4c967de3368c_34 x = .judicial ↔ supported check_4c967de3368c_34 x :=
  supported_iff check_4c967de3368c_34 x
example : tests check_4c967de3368c_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb8aa0af7602_23 : Rule := ⟨"fb8aa0af7602_23", .criminal, "构成犯罪的"⟩
theorem rule_fb8aa0af7602_23 (x : Evidence) :
    review check_fb8aa0af7602_23 x = .criminal ↔ supported check_fb8aa0af7602_23 x :=
  supported_iff check_fb8aa0af7602_23 x
example : tests check_fb8aa0af7602_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e370f67cd8c_61 : Rule := ⟨"4e370f67cd8c_61", .criminal, "构成犯罪的"⟩
theorem rule_4e370f67cd8c_61 (x : Evidence) :
    review check_4e370f67cd8c_61 x = .criminal ↔ supported check_4e370f67cd8c_61 x :=
  supported_iff check_4e370f67cd8c_61 x
example : tests check_4e370f67cd8c_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_4e370f67cd8c_63 : Rule := ⟨"4e370f67cd8c_63", .criminal, "构成犯罪的"⟩
theorem rule_4e370f67cd8c_63 (x : Evidence) :
    review check_4e370f67cd8c_63 x = .criminal ↔ supported check_4e370f67cd8c_63 x :=
  supported_iff check_4e370f67cd8c_63 x
example : tests check_4e370f67cd8c_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百零九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_299bd6a0a564_109 : Rule := ⟨"299bd6a0a564_109", .criminal, "构成犯罪的"⟩
theorem rule_299bd6a0a564_109 (x : Evidence) :
    review check_299bd6a0a564_109 x = .criminal ↔ supported check_299bd6a0a564_109 x :=
  supported_iff check_299bd6a0a564_109 x
example : tests check_299bd6a0a564_109 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_299bd6a0a564_112 : Rule := ⟨"299bd6a0a564_112", .criminal, "构成犯罪的"⟩
theorem rule_299bd6a0a564_112 (x : Evidence) :
    review check_299bd6a0a564_112 x = .criminal ↔ supported check_299bd6a0a564_112 x :=
  supported_iff check_299bd6a0a564_112 x
example : tests check_299bd6a0a564_112 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_299bd6a0a564_113 : Rule := ⟨"299bd6a0a564_113", .criminal, "构成犯罪的"⟩
theorem rule_299bd6a0a564_113 (x : Evidence) :
    review check_299bd6a0a564_113 x = .criminal ↔ supported check_299bd6a0a564_113 x :=
  supported_iff check_299bd6a0a564_113 x
example : tests check_299bd6a0a564_113 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89ac5b2ca3da_42 : Rule := ⟨"89ac5b2ca3da_42", .criminal, "构成犯罪的"⟩
theorem rule_89ac5b2ca3da_42 (x : Evidence) :
    review check_89ac5b2ca3da_42 x = .criminal ↔ supported check_89ac5b2ca3da_42 x :=
  supported_iff check_89ac5b2ca3da_42 x
example : tests check_89ac5b2ca3da_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9bda1af5ee4e_24 : Rule := ⟨"9bda1af5ee4e_24", .criminal, "构成犯罪的"⟩
theorem rule_9bda1af5ee4e_24 (x : Evidence) :
    review check_9bda1af5ee4e_24 x = .criminal ↔ supported check_9bda1af5ee4e_24 x :=
  supported_iff check_9bda1af5ee4e_24 x
example : tests check_9bda1af5ee4e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd90f033091b_77 : Rule := ⟨"bd90f033091b_77", .criminal, "构成犯罪的"⟩
theorem rule_bd90f033091b_77 (x : Evidence) :
    review check_bd90f033091b_77 x = .criminal ↔ supported check_bd90f033091b_77 x :=
  supported_iff check_bd90f033091b_77 x
example : tests check_bd90f033091b_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_c93f040a9dc9_29 : Rule := ⟨"c93f040a9dc9_29", .judicial, "构成犯罪的"⟩
theorem rule_c93f040a9dc9_29 (x : Evidence) :
    review check_c93f040a9dc9_29 x = .judicial ↔ supported check_c93f040a9dc9_29 x :=
  supported_iff check_c93f040a9dc9_29 x
example : tests check_c93f040a9dc9_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79a312d05b0d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c93f040a9dc9_30 : Rule := ⟨"c93f040a9dc9_30", .criminal, "构成犯罪的"⟩
theorem rule_c93f040a9dc9_30 (x : Evidence) :
    review check_c93f040a9dc9_30 x = .criminal ↔ supported check_c93f040a9dc9_30 x :=
  supported_iff check_c93f040a9dc9_30 x
example : tests check_c93f040a9dc9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_545fe7bb1520_61 : Rule := ⟨"545fe7bb1520_61", .criminal, "构成犯罪的"⟩
theorem rule_545fe7bb1520_61 (x : Evidence) :
    review check_545fe7bb1520_61 x = .criminal ↔ supported check_545fe7bb1520_61 x :=
  supported_iff check_545fe7bb1520_61 x
example : tests check_545fe7bb1520_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3c2dd0ec7f5_96 : Rule := ⟨"d3c2dd0ec7f5_96", .criminal, "构成犯罪的"⟩
theorem rule_d3c2dd0ec7f5_96 (x : Evidence) :
    review check_d3c2dd0ec7f5_96 x = .criminal ↔ supported check_d3c2dd0ec7f5_96 x :=
  supported_iff check_d3c2dd0ec7f5_96 x
example : tests check_d3c2dd0ec7f5_96 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a364d2d0eba5_30 : Rule := ⟨"a364d2d0eba5_30", .criminal, "构成犯罪的"⟩
theorem rule_a364d2d0eba5_30 (x : Evidence) :
    review check_a364d2d0eba5_30 x = .criminal ↔ supported check_a364d2d0eba5_30 x :=
  supported_iff check_a364d2d0eba5_30 x
example : tests check_a364d2d0eba5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4aaf1f404228_25 : Rule := ⟨"4aaf1f404228_25", .judicial, "构成犯罪的"⟩
theorem rule_4aaf1f404228_25 (x : Evidence) :
    review check_4aaf1f404228_25 x = .judicial ↔ supported check_4aaf1f404228_25 x :=
  supported_iff check_4aaf1f404228_25 x
example : tests check_4aaf1f404228_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96b0e35bfeda_34 : Rule := ⟨"96b0e35bfeda_34", .criminal, "构成犯罪的"⟩
theorem rule_96b0e35bfeda_34 (x : Evidence) :
    review check_96b0e35bfeda_34 x = .criminal ↔ supported check_96b0e35bfeda_34 x :=
  supported_iff check_96b0e35bfeda_34 x
example : tests check_96b0e35bfeda_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96b0e35bfeda_41 : Rule := ⟨"96b0e35bfeda_41", .criminal, "构成犯罪的"⟩
theorem rule_96b0e35bfeda_41 (x : Evidence) :
    review check_96b0e35bfeda_41 x = .criminal ↔ supported check_96b0e35bfeda_41 x :=
  supported_iff check_96b0e35bfeda_41 x
example : tests check_96b0e35bfeda_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cd559c5f47e_45 : Rule := ⟨"4cd559c5f47e_45", .criminal, "构成犯罪的"⟩
theorem rule_4cd559c5f47e_45 (x : Evidence) :
    review check_4cd559c5f47e_45 x = .criminal ↔ supported check_4cd559c5f47e_45 x :=
  supported_iff check_4cd559c5f47e_45 x
example : tests check_4cd559c5f47e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_3b62a3db8c7f_27 : Rule := ⟨"3b62a3db8c7f_27", .judicial, "构成犯罪的"⟩
theorem rule_3b62a3db8c7f_27 (x : Evidence) :
    review check_3b62a3db8c7f_27 x = .judicial ↔ supported check_3b62a3db8c7f_27 x :=
  supported_iff check_3b62a3db8c7f_27 x
example : tests check_3b62a3db8c7f_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a974c3dd5b4_63 : Rule := ⟨"7a974c3dd5b4_63", .criminal, "构成犯罪的"⟩
theorem rule_7a974c3dd5b4_63 (x : Evidence) :
    review check_7a974c3dd5b4_63 x = .criminal ↔ supported check_7a974c3dd5b4_63 x :=
  supported_iff check_7a974c3dd5b4_63 x
example : tests check_7a974c3dd5b4_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a974c3dd5b4_65 : Rule := ⟨"7a974c3dd5b4_65", .criminal, "构成犯罪的"⟩
theorem rule_7a974c3dd5b4_65 (x : Evidence) :
    review check_7a974c3dd5b4_65 x = .criminal ↔ supported check_7a974c3dd5b4_65 x :=
  supported_iff check_7a974c3dd5b4_65 x
example : tests check_7a974c3dd5b4_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市销售燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284916dd081a
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f28e34783284_17 : Rule := ⟨"f28e34783284_17", .criminal, "构成犯罪的"⟩
theorem rule_f28e34783284_17 (x : Evidence) :
    review check_f28e34783284_17 x = .criminal ↔ supported check_f28e34783284_17 x :=
  supported_iff check_f28e34783284_17 x
example : tests check_f28e34783284_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_763c0c26e42b_58 : Rule := ⟨"763c0c26e42b_58", .criminal, "构成犯罪的"⟩
theorem rule_763c0c26e42b_58 (x : Evidence) :
    review check_763c0c26e42b_58 x = .criminal ↔ supported check_763c0c26e42b_58 x :=
  supported_iff check_763c0c26e42b_58 x
example : tests check_763c0c26e42b_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4c0864c3966_77 : Rule := ⟨"e4c0864c3966_77", .criminal, "构成犯罪的"⟩
theorem rule_e4c0864c3966_77 (x : Evidence) :
    review check_e4c0864c3966_77 x = .criminal ↔ supported check_e4c0864c3966_77 x :=
  supported_iff check_e4c0864c3966_77 x
example : tests check_e4c0864c3966_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第三十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f1c3fa3435d7_35 : Rule := ⟨"f1c3fa3435d7_35", .judicial, "构成犯罪的"⟩
theorem rule_f1c3fa3435d7_35 (x : Evidence) :
    review check_f1c3fa3435d7_35 x = .judicial ↔ supported check_f1c3fa3435d7_35 x :=
  supported_iff check_f1c3fa3435d7_35 x
example : tests check_f1c3fa3435d7_35 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1c3fa3435d7_36 : Rule := ⟨"f1c3fa3435d7_36", .criminal, "构成犯罪的"⟩
theorem rule_f1c3fa3435d7_36 (x : Evidence) :
    review check_f1c3fa3435d7_36 x = .criminal ↔ supported check_f1c3fa3435d7_36 x :=
  supported_iff check_f1c3fa3435d7_36 x
example : tests check_f1c3fa3435d7_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
