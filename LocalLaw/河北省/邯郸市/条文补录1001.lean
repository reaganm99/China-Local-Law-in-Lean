import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16727c12d46f_27 : Rule := ⟨"16727c12d46f_27", .criminal, "构成犯罪的"⟩
theorem rule_16727c12d46f_27 (x : Evidence) :
    review check_16727c12d46f_27 x = .criminal ↔ supported check_16727c12d46f_27 x :=
  supported_iff check_16727c12d46f_27 x
example : tests check_16727c12d46f_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa176c358cbc_39 : Rule := ⟨"fa176c358cbc_39", .criminal, "构成犯罪的"⟩
theorem rule_fa176c358cbc_39 (x : Evidence) :
    review check_fa176c358cbc_39 x = .criminal ↔ supported check_fa176c358cbc_39 x :=
  supported_iff check_fa176c358cbc_39 x
example : tests check_fa176c358cbc_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0c5a083d1f8_47 : Rule := ⟨"f0c5a083d1f8_47", .criminal, "构成犯罪的"⟩
theorem rule_f0c5a083d1f8_47 (x : Evidence) :
    review check_f0c5a083d1f8_47 x = .criminal ↔ supported check_f0c5a083d1f8_47 x :=
  supported_iff check_f0c5a083d1f8_47 x
example : tests check_f0c5a083d1f8_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1639ddf492bc_35 : Rule := ⟨"1639ddf492bc_35", .criminal, "构成犯罪的"⟩
theorem rule_1639ddf492bc_35 (x : Evidence) :
    review check_1639ddf492bc_35 x = .criminal ↔ supported check_1639ddf492bc_35 x :=
  supported_iff check_1639ddf492bc_35 x
example : tests check_1639ddf492bc_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1639ddf492bc_36 : Rule := ⟨"1639ddf492bc_36", .criminal, "构成犯罪的"⟩
theorem rule_1639ddf492bc_36 (x : Evidence) :
    review check_1639ddf492bc_36 x = .criminal ↔ supported check_1639ddf492bc_36 x :=
  supported_iff check_1639ddf492bc_36 x
example : tests check_1639ddf492bc_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1639ddf492bc_37 : Rule := ⟨"1639ddf492bc_37", .criminal, "构成犯罪的"⟩
theorem rule_1639ddf492bc_37 (x : Evidence) :
    review check_1639ddf492bc_37 x = .criminal ↔ supported check_1639ddf492bc_37 x :=
  supported_iff check_1639ddf492bc_37 x
example : tests check_1639ddf492bc_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_057d1334abd3_24 : Rule := ⟨"057d1334abd3_24", .criminal, "构成犯罪的"⟩
theorem rule_057d1334abd3_24 (x : Evidence) :
    review check_057d1334abd3_24 x = .criminal ↔ supported check_057d1334abd3_24 x :=
  supported_iff check_057d1334abd3_24 x
example : tests check_057d1334abd3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_057d1334abd3_25 : Rule := ⟨"057d1334abd3_25", .criminal, "构成犯罪的"⟩
theorem rule_057d1334abd3_25 (x : Evidence) :
    review check_057d1334abd3_25 x = .criminal ↔ supported check_057d1334abd3_25 x :=
  supported_iff check_057d1334abd3_25 x
example : tests check_057d1334abd3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5fa0ed35a9c_24 : Rule := ⟨"b5fa0ed35a9c_24", .criminal, "构成犯罪的"⟩
theorem rule_b5fa0ed35a9c_24 (x : Evidence) :
    review check_b5fa0ed35a9c_24 x = .criminal ↔ supported check_b5fa0ed35a9c_24 x :=
  supported_iff check_b5fa0ed35a9c_24 x
example : tests check_b5fa0ed35a9c_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a968ed3179a0_45 : Rule := ⟨"a968ed3179a0_45", .criminal, "构成犯罪的"⟩
theorem rule_a968ed3179a0_45 (x : Evidence) :
    review check_a968ed3179a0_45 x = .criminal ↔ supported check_a968ed3179a0_45 x :=
  supported_iff check_a968ed3179a0_45 x
example : tests check_a968ed3179a0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a968ed3179a0_47 : Rule := ⟨"a968ed3179a0_47", .criminal, "构成犯罪的"⟩
theorem rule_a968ed3179a0_47 (x : Evidence) :
    review check_a968ed3179a0_47 x = .criminal ↔ supported check_a968ed3179a0_47 x :=
  supported_iff check_a968ed3179a0_47 x
example : tests check_a968ed3179a0_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市市政设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5357dddde63f_51 : Rule := ⟨"5357dddde63f_51", .criminal, "构成犯罪的"⟩
theorem rule_5357dddde63f_51 (x : Evidence) :
    review check_5357dddde63f_51 x = .criminal ↔ supported check_5357dddde63f_51 x :=
  supported_iff check_5357dddde63f_51 x
example : tests check_5357dddde63f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57bc783eebab_26 : Rule := ⟨"57bc783eebab_26", .criminal, "构成犯罪的"⟩
theorem rule_57bc783eebab_26 (x : Evidence) :
    review check_57bc783eebab_26 x = .criminal ↔ supported check_57bc783eebab_26 x :=
  supported_iff check_57bc783eebab_26 x
example : tests check_57bc783eebab_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市新型墙体材料与建筑保温材料促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c5832d1aa36_17 : Rule := ⟨"7c5832d1aa36_17", .criminal, "构成犯罪的"⟩
theorem rule_7c5832d1aa36_17 (x : Evidence) :
    review check_7c5832d1aa36_17 x = .criminal ↔ supported check_7c5832d1aa36_17 x :=
  supported_iff check_7c5832d1aa36_17 x
example : tests check_7c5832d1aa36_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1b305a135e4_26 : Rule := ⟨"f1b305a135e4_26", .criminal, "构成犯罪的"⟩
theorem rule_f1b305a135e4_26 (x : Evidence) :
    review check_f1b305a135e4_26 x = .criminal ↔ supported check_f1b305a135e4_26 x :=
  supported_iff check_f1b305a135e4_26 x
example : tests check_f1b305a135e4_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_77b68d9072af_30 : Rule := ⟨"77b68d9072af_30", .criminal, "构成犯罪的"⟩
theorem rule_77b68d9072af_30 (x : Evidence) :
    review check_77b68d9072af_30 x = .criminal ↔ supported check_77b68d9072af_30 x :=
  supported_iff check_77b68d9072af_30 x
example : tests check_77b68d9072af_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27c0784fdc5b_20 : Rule := ⟨"27c0784fdc5b_20", .criminal, "构成犯罪的"⟩
theorem rule_27c0784fdc5b_20 (x : Evidence) :
    review check_27c0784fdc5b_20 x = .criminal ↔ supported check_27c0784fdc5b_20 x :=
  supported_iff check_27c0784fdc5b_20 x
example : tests check_27c0784fdc5b_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市消防车通道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27c0784fdc5b_22 : Rule := ⟨"27c0784fdc5b_22", .criminal, "构成犯罪的"⟩
theorem rule_27c0784fdc5b_22 (x : Evidence) :
    review check_27c0784fdc5b_22 x = .criminal ↔ supported check_27c0784fdc5b_22 x :=
  supported_iff check_27c0784fdc5b_22 x
example : tests check_27c0784fdc5b_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f146e5a771be_38 : Rule := ⟨"f146e5a771be_38", .criminal, "构成犯罪的"⟩
theorem rule_f146e5a771be_38 (x : Evidence) :
    review check_f146e5a771be_38 x = .criminal ↔ supported check_f146e5a771be_38 x :=
  supported_iff check_f146e5a771be_38 x
example : tests check_f146e5a771be_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f146e5a771be_39 : Rule := ⟨"f146e5a771be_39", .criminal, "构成犯罪的"⟩
theorem rule_f146e5a771be_39 (x : Evidence) :
    review check_f146e5a771be_39 x = .criminal ↔ supported check_f146e5a771be_39 x :=
  supported_iff check_f146e5a771be_39 x
example : tests check_f146e5a771be_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25cd46befd3f_21 : Rule := ⟨"25cd46befd3f_21", .criminal, "构成犯罪的"⟩
theorem rule_25cd46befd3f_21 (x : Evidence) :
    review check_25cd46befd3f_21 x = .criminal ↔ supported check_25cd46befd3f_21 x :=
  supported_iff check_25cd46befd3f_21 x
example : tests check_25cd46befd3f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25cd46befd3f_22 : Rule := ⟨"25cd46befd3f_22", .criminal, "构成犯罪的"⟩
theorem rule_25cd46befd3f_22 (x : Evidence) :
    review check_25cd46befd3f_22 x = .criminal ↔ supported check_25cd46befd3f_22 x :=
  supported_iff check_25cd46befd3f_22 x
example : tests check_25cd46befd3f_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市烈士纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25cd46befd3f_23 : Rule := ⟨"25cd46befd3f_23", .criminal, "构成犯罪的"⟩
theorem rule_25cd46befd3f_23 (x : Evidence) :
    review check_25cd46befd3f_23 x = .criminal ↔ supported check_25cd46befd3f_23 x :=
  supported_iff check_25cd46befd3f_23 x
example : tests check_25cd46befd3f_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2e797ab5d2c_52 : Rule := ⟨"d2e797ab5d2c_52", .criminal, "构成犯罪的"⟩
theorem rule_d2e797ab5d2c_52 (x : Evidence) :
    review check_d2e797ab5d2c_52 x = .criminal ↔ supported check_d2e797ab5d2c_52 x :=
  supported_iff check_d2e797ab5d2c_52 x
example : tests check_d2e797ab5d2c_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第五十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d2e797ab5d2c_54 : Rule := ⟨"d2e797ab5d2c_54", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d2e797ab5d2c_54 (x : Evidence) :
    review check_d2e797ab5d2c_54 x = .follow ↔ supported check_d2e797ab5d2c_54 x :=
  supported_iff check_d2e797ab5d2c_54 x
example : tests check_d2e797ab5d2c_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_780e22bf05d0_18 : Rule := ⟨"780e22bf05d0_18", .criminal, "构成犯罪的"⟩
theorem rule_780e22bf05d0_18 (x : Evidence) :
    review check_780e22bf05d0_18 x = .criminal ↔ supported check_780e22bf05d0_18 x :=
  supported_iff check_780e22bf05d0_18 x
example : tests check_780e22bf05d0_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市电动自行车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_780e22bf05d0_22 : Rule := ⟨"780e22bf05d0_22", .criminal, "构成犯罪的"⟩
theorem rule_780e22bf05d0_22 (x : Evidence) :
    review check_780e22bf05d0_22 x = .criminal ↔ supported check_780e22bf05d0_22 x :=
  supported_iff check_780e22bf05d0_22 x
example : tests check_780e22bf05d0_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3dc80683c58_32 : Rule := ⟨"d3dc80683c58_32", .criminal, "构成犯罪的"⟩
theorem rule_d3dc80683c58_32 (x : Evidence) :
    review check_d3dc80683c58_32 x = .criminal ↔ supported check_d3dc80683c58_32 x :=
  supported_iff check_d3dc80683c58_32 x
example : tests check_d3dc80683c58_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3dc80683c58_33 : Rule := ⟨"d3dc80683c58_33", .criminal, "构成犯罪的"⟩
theorem rule_d3dc80683c58_33 (x : Evidence) :
    review check_d3dc80683c58_33 x = .criminal ↔ supported check_d3dc80683c58_33 x :=
  supported_iff check_d3dc80683c58_33 x
example : tests check_d3dc80683c58_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68c7473b2872_21 : Rule := ⟨"68c7473b2872_21", .criminal, "构成犯罪的"⟩
theorem rule_68c7473b2872_21 (x : Evidence) :
    review check_68c7473b2872_21 x = .criminal ↔ supported check_68c7473b2872_21 x :=
  supported_iff check_68c7473b2872_21 x
example : tests check_68c7473b2872_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邯郸市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2870ed6439a8_33 : Rule := ⟨"2870ed6439a8_33", .criminal, "构成犯罪的"⟩
theorem rule_2870ed6439a8_33 (x : Evidence) :
    review check_2870ed6439a8_33 x = .criminal ↔ supported check_2870ed6439a8_33 x :=
  supported_iff check_2870ed6439a8_33 x
example : tests check_2870ed6439a8_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
