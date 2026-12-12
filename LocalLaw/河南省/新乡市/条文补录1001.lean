import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0b76e1a64b9a_32 : Rule := ⟨"0b76e1a64b9a_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0b76e1a64b9a_32 (x : Evidence) :
    review check_0b76e1a64b9a_32 x = .follow ↔ supported check_0b76e1a64b9a_32 x :=
  supported_iff check_0b76e1a64b9a_32 x
example : tests check_0b76e1a64b9a_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b76e1a64b9a_34 : Rule := ⟨"0b76e1a64b9a_34", .criminal, "构成犯罪的"⟩
theorem rule_0b76e1a64b9a_34 (x : Evidence) :
    review check_0b76e1a64b9a_34 x = .criminal ↔ supported check_0b76e1a64b9a_34 x :=
  supported_iff check_0b76e1a64b9a_34 x
example : tests check_0b76e1a64b9a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1cb0576e86c9_28 : Rule := ⟨"1cb0576e86c9_28", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_1cb0576e86c9_28 (x : Evidence) :
    review check_1cb0576e86c9_28 x = .follow ↔ supported check_1cb0576e86c9_28 x :=
  supported_iff check_1cb0576e86c9_28 x
example : tests check_1cb0576e86c9_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_01f1c77c94f8_28 : Rule := ⟨"01f1c77c94f8_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_01f1c77c94f8_28 (x : Evidence) :
    review check_01f1c77c94f8_28 x = .follow ↔ supported check_01f1c77c94f8_28 x :=
  supported_iff check_01f1c77c94f8_28 x
example : tests check_01f1c77c94f8_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01f1c77c94f8_33 : Rule := ⟨"01f1c77c94f8_33", .criminal, "构成犯罪的"⟩
theorem rule_01f1c77c94f8_33 (x : Evidence) :
    review check_01f1c77c94f8_33 x = .criminal ↔ supported check_01f1c77c94f8_33 x :=
  supported_iff check_01f1c77c94f8_33 x
example : tests check_01f1c77c94f8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_83843349cb10_50 : Rule := ⟨"83843349cb10_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_83843349cb10_50 (x : Evidence) :
    review check_83843349cb10_50 x = .follow ↔ supported check_83843349cb10_50 x :=
  supported_iff check_83843349cb10_50 x
example : tests check_83843349cb10_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_83843349cb10_53 : Rule := ⟨"83843349cb10_53", .criminal, "构成犯罪的"⟩
theorem rule_83843349cb10_53 (x : Evidence) :
    review check_83843349cb10_53 x = .criminal ↔ supported check_83843349cb10_53 x :=
  supported_iff check_83843349cb10_53 x
example : tests check_83843349cb10_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_41c80db29a2b_24 : Rule := ⟨"41c80db29a2b_24", .criminal, "构成犯罪的"⟩
theorem rule_41c80db29a2b_24 (x : Evidence) :
    review check_41c80db29a2b_24 x = .criminal ↔ supported check_41c80db29a2b_24 x :=
  supported_iff check_41c80db29a2b_24 x
example : tests check_41c80db29a2b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_41c80db29a2b_25 : Rule := ⟨"41c80db29a2b_25", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_41c80db29a2b_25 (x : Evidence) :
    review check_41c80db29a2b_25 x = .follow ↔ supported check_41c80db29a2b_25 x :=
  supported_iff check_41c80db29a2b_25 x
example : tests check_41c80db29a2b_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7acdcf67786_59 : Rule := ⟨"c7acdcf67786_59", .criminal, "构成犯罪的"⟩
theorem rule_c7acdcf67786_59 (x : Evidence) :
    review check_c7acdcf67786_59 x = .criminal ↔ supported check_c7acdcf67786_59 x :=
  supported_iff check_c7acdcf67786_59 x
example : tests check_c7acdcf67786_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc7c392e9bd1_18 : Rule := ⟨"fc7c392e9bd1_18", .criminal, "构成犯罪的"⟩
theorem rule_fc7c392e9bd1_18 (x : Evidence) :
    review check_fc7c392e9bd1_18 x = .criminal ↔ supported check_fc7c392e9bd1_18 x :=
  supported_iff check_fc7c392e9bd1_18 x
example : tests check_fc7c392e9bd1_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fc7c392e9bd1_19 : Rule := ⟨"fc7c392e9bd1_19", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fc7c392e9bd1_19 (x : Evidence) :
    review check_fc7c392e9bd1_19 x = .follow ↔ supported check_fc7c392e9bd1_19 x :=
  supported_iff check_fc7c392e9bd1_19 x
example : tests check_fc7c392e9bd1_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bb090d543ca6_42 : Rule := ⟨"bb090d543ca6_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bb090d543ca6_42 (x : Evidence) :
    review check_bb090d543ca6_42 x = .follow ↔ supported check_bb090d543ca6_42 x :=
  supported_iff check_bb090d543ca6_42 x
example : tests check_bb090d543ca6_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_91996095d3f3_32 : Rule := ⟨"91996095d3f3_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_91996095d3f3_32 (x : Evidence) :
    review check_91996095d3f3_32 x = .follow ↔ supported check_91996095d3f3_32 x :=
  supported_iff check_91996095d3f3_32 x
example : tests check_91996095d3f3_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_589576e42ca4_36 : Rule := ⟨"589576e42ca4_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_589576e42ca4_36 (x : Evidence) :
    review check_589576e42ca4_36 x = .follow ↔ supported check_589576e42ca4_36 x :=
  supported_iff check_589576e42ca4_36 x
example : tests check_589576e42ca4_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_589576e42ca4_37 : Rule := ⟨"589576e42ca4_37", .criminal, "构成犯罪的"⟩
theorem rule_589576e42ca4_37 (x : Evidence) :
    review check_589576e42ca4_37 x = .criminal ↔ supported check_589576e42ca4_37 x :=
  supported_iff check_589576e42ca4_37 x
example : tests check_589576e42ca4_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fc66f68e80e6_29 : Rule := ⟨"fc66f68e80e6_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fc66f68e80e6_29 (x : Evidence) :
    review check_fc66f68e80e6_29 x = .follow ↔ supported check_fc66f68e80e6_29 x :=
  supported_iff check_fc66f68e80e6_29 x
example : tests check_fc66f68e80e6_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc66f68e80e6_34 : Rule := ⟨"fc66f68e80e6_34", .criminal, "构成犯罪的"⟩
theorem rule_fc66f68e80e6_34 (x : Evidence) :
    review check_fc66f68e80e6_34 x = .criminal ↔ supported check_fc66f68e80e6_34 x :=
  supported_iff check_fc66f68e80e6_34 x
example : tests check_fc66f68e80e6_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2ddb49be5c22_35 : Rule := ⟨"2ddb49be5c22_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2ddb49be5c22_35 (x : Evidence) :
    review check_2ddb49be5c22_35 x = .follow ↔ supported check_2ddb49be5c22_35 x :=
  supported_iff check_2ddb49be5c22_35 x
example : tests check_2ddb49be5c22_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7455332e5ef5_26 : Rule := ⟨"7455332e5ef5_26", .criminal, "构成犯罪的"⟩
theorem rule_7455332e5ef5_26 (x : Evidence) :
    review check_7455332e5ef5_26 x = .criminal ↔ supported check_7455332e5ef5_26 x :=
  supported_iff check_7455332e5ef5_26 x
example : tests check_7455332e5ef5_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1804721f0bae_36 : Rule := ⟨"1804721f0bae_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1804721f0bae_36 (x : Evidence) :
    review check_1804721f0bae_36 x = .follow ↔ supported check_1804721f0bae_36 x :=
  supported_iff check_1804721f0bae_36 x
example : tests check_1804721f0bae_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1804721f0bae_42 : Rule := ⟨"1804721f0bae_42", .criminal, "构成犯罪的"⟩
theorem rule_1804721f0bae_42 (x : Evidence) :
    review check_1804721f0bae_42 x = .criminal ↔ supported check_1804721f0bae_42 x :=
  supported_iff check_1804721f0bae_42 x
example : tests check_1804721f0bae_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b000c7a555cc_21 : Rule := ⟨"b000c7a555cc_21", .criminal, "构成犯罪的"⟩
theorem rule_b000c7a555cc_21 (x : Evidence) :
    review check_b000c7a555cc_21 x = .criminal ↔ supported check_b000c7a555cc_21 x :=
  supported_iff check_b000c7a555cc_21 x
example : tests check_b000c7a555cc_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b000c7a555cc_22 : Rule := ⟨"b000c7a555cc_22", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_b000c7a555cc_22 (x : Evidence) :
    review check_b000c7a555cc_22 x = .follow ↔ supported check_b000c7a555cc_22 x :=
  supported_iff check_b000c7a555cc_22 x
example : tests check_b000c7a555cc_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_31d9dd2d0ee7_37 : Rule := ⟨"31d9dd2d0ee7_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_31d9dd2d0ee7_37 (x : Evidence) :
    review check_31d9dd2d0ee7_37 x = .follow ↔ supported check_31d9dd2d0ee7_37 x :=
  supported_iff check_31d9dd2d0ee7_37 x
example : tests check_31d9dd2d0ee7_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31d9dd2d0ee7_41 : Rule := ⟨"31d9dd2d0ee7_41", .criminal, "构成犯罪的"⟩
theorem rule_31d9dd2d0ee7_41 (x : Evidence) :
    review check_31d9dd2d0ee7_41 x = .criminal ↔ supported check_31d9dd2d0ee7_41 x :=
  supported_iff check_31d9dd2d0ee7_41 x
example : tests check_31d9dd2d0ee7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
