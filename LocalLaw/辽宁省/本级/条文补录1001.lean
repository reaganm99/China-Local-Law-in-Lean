import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0021bdbda01c_36 : Rule := ⟨"0021bdbda01c_36", .criminal, "构成犯罪的"⟩
theorem rule_0021bdbda01c_36 (x : Evidence) :
    review check_0021bdbda01c_36 x = .criminal ↔ supported check_0021bdbda01c_36 x :=
  supported_iff check_0021bdbda01c_36 x
example : tests check_0021bdbda01c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16a55e2d1ea0_36 : Rule := ⟨"16a55e2d1ea0_36", .criminal, "构成犯罪的"⟩
theorem rule_16a55e2d1ea0_36 (x : Evidence) :
    review check_16a55e2d1ea0_36 x = .criminal ↔ supported check_16a55e2d1ea0_36 x :=
  supported_iff check_16a55e2d1ea0_36 x
example : tests check_16a55e2d1ea0_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第六十条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_83c1cf6cfbdb_60 : Rule := ⟨"83c1cf6cfbdb_60", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_83c1cf6cfbdb_60 (x : Evidence) :
    review check_83c1cf6cfbdb_60 x = .follow ↔ supported check_83c1cf6cfbdb_60 x :=
  supported_iff check_83c1cf6cfbdb_60 x
example : tests check_83c1cf6cfbdb_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7dddee3249dd_46 : Rule := ⟨"7dddee3249dd_46", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_7dddee3249dd_46 (x : Evidence) :
    review check_7dddee3249dd_46 x = .follow ↔ supported check_7dddee3249dd_46 x :=
  supported_iff check_7dddee3249dd_46 x
example : tests check_7dddee3249dd_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_74eb9f6ab263_17 : Rule := ⟨"74eb9f6ab263_17", .regulations, "法律、法规另有规定的"⟩
theorem rule_74eb9f6ab263_17 (x : Evidence) :
    review check_74eb9f6ab263_17 x = .follow ↔ supported check_74eb9f6ab263_17 x :=
  supported_iff check_74eb9f6ab263_17 x
example : tests check_74eb9f6ab263_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_74eb9f6ab263_18 : Rule := ⟨"74eb9f6ab263_18", .regulations, "法律、法规另有规定的"⟩
theorem rule_74eb9f6ab263_18 (x : Evidence) :
    review check_74eb9f6ab263_18 x = .follow ↔ supported check_74eb9f6ab263_18 x :=
  supported_iff check_74eb9f6ab263_18 x
example : tests check_74eb9f6ab263_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_74eb9f6ab263_19 : Rule := ⟨"74eb9f6ab263_19", .judicial, "构成犯罪的"⟩
theorem rule_74eb9f6ab263_19 (x : Evidence) :
    review check_74eb9f6ab263_19 x = .judicial ↔ supported check_74eb9f6ab263_19 x :=
  supported_iff check_74eb9f6ab263_19 x
example : tests check_74eb9f6ab263_19 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_74eb9f6ab263_22 : Rule := ⟨"74eb9f6ab263_22", .judicial, "构成犯罪的"⟩
theorem rule_74eb9f6ab263_22 (x : Evidence) :
    review check_74eb9f6ab263_22 x = .judicial ↔ supported check_74eb9f6ab263_22 x :=
  supported_iff check_74eb9f6ab263_22 x
example : tests check_74eb9f6ab263_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_67cfe99e8bb9_37 : Rule := ⟨"67cfe99e8bb9_37", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_67cfe99e8bb9_37 (x : Evidence) :
    review check_67cfe99e8bb9_37 x = .follow ↔ supported check_67cfe99e8bb9_37 x :=
  supported_iff check_67cfe99e8bb9_37 x
example : tests check_67cfe99e8bb9_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_872e9c994410_50 : Rule := ⟨"872e9c994410_50", .criminal, "构成犯罪的"⟩
theorem rule_872e9c994410_50 (x : Evidence) :
    review check_872e9c994410_50 x = .criminal ↔ supported check_872e9c994410_50 x :=
  supported_iff check_872e9c994410_50 x
example : tests check_872e9c994410_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_872e9c994410_52 : Rule := ⟨"872e9c994410_52", .criminal, "构成犯罪的"⟩
theorem rule_872e9c994410_52 (x : Evidence) :
    review check_872e9c994410_52 x = .criminal ↔ supported check_872e9c994410_52 x :=
  supported_iff check_872e9c994410_52 x
example : tests check_872e9c994410_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_88c94f584724_31 : Rule := ⟨"88c94f584724_31", .administrative, "违反本条例规定的行为，法律、行政法规已有规定的"⟩
theorem rule_88c94f584724_31 (x : Evidence) :
    review check_88c94f584724_31 x = .follow ↔ supported check_88c94f584724_31 x :=
  supported_iff check_88c94f584724_31 x
example : tests check_88c94f584724_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8524f5f043c9_38 : Rule := ⟨"8524f5f043c9_38", .criminal, "构成犯罪的"⟩
theorem rule_8524f5f043c9_38 (x : Evidence) :
    review check_8524f5f043c9_38 x = .criminal ↔ supported check_8524f5f043c9_38 x :=
  supported_iff check_8524f5f043c9_38 x
example : tests check_8524f5f043c9_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e126017d3aba_33 : Rule := ⟨"e126017d3aba_33", .criminal, "构成犯罪的"⟩
theorem rule_e126017d3aba_33 (x : Evidence) :
    review check_e126017d3aba_33 x = .criminal ↔ supported check_e126017d3aba_33 x :=
  supported_iff check_e126017d3aba_33 x
example : tests check_e126017d3aba_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e126017d3aba_34 : Rule := ⟨"e126017d3aba_34", .criminal, "构成犯罪的"⟩
theorem rule_e126017d3aba_34 (x : Evidence) :
    review check_e126017d3aba_34 x = .criminal ↔ supported check_e126017d3aba_34 x :=
  supported_iff check_e126017d3aba_34 x
example : tests check_e126017d3aba_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e126017d3aba_35 : Rule := ⟨"e126017d3aba_35", .criminal, "构成犯罪的"⟩
theorem rule_e126017d3aba_35 (x : Evidence) :
    review check_e126017d3aba_35 x = .criminal ↔ supported check_e126017d3aba_35 x :=
  supported_iff check_e126017d3aba_35 x
example : tests check_e126017d3aba_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a79a9060513_41 : Rule := ⟨"5a79a9060513_41", .criminal, "构成犯罪的"⟩
theorem rule_5a79a9060513_41 (x : Evidence) :
    review check_5a79a9060513_41 x = .criminal ↔ supported check_5a79a9060513_41 x :=
  supported_iff check_5a79a9060513_41 x
example : tests check_5a79a9060513_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_484b83c44705_33 : Rule := ⟨"484b83c44705_33", .criminal, "构成犯罪的"⟩
theorem rule_484b83c44705_33 (x : Evidence) :
    review check_484b83c44705_33 x = .criminal ↔ supported check_484b83c44705_33 x :=
  supported_iff check_484b83c44705_33 x
example : tests check_484b83c44705_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_484b83c44705_34 : Rule := ⟨"484b83c44705_34", .criminal, "构成犯罪的"⟩
theorem rule_484b83c44705_34 (x : Evidence) :
    review check_484b83c44705_34 x = .criminal ↔ supported check_484b83c44705_34 x :=
  supported_iff check_484b83c44705_34 x
example : tests check_484b83c44705_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a83ad8cdf931_81 : Rule := ⟨"a83ad8cdf931_81", .criminal, "构成犯罪的"⟩
theorem rule_a83ad8cdf931_81 (x : Evidence) :
    review check_a83ad8cdf931_81 x = .criminal ↔ supported check_a83ad8cdf931_81 x :=
  supported_iff check_a83ad8cdf931_81 x
example : tests check_a83ad8cdf931_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第八十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a83ad8cdf931_82 : Rule := ⟨"a83ad8cdf931_82", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a83ad8cdf931_82 (x : Evidence) :
    review check_a83ad8cdf931_82 x = .follow ↔ supported check_a83ad8cdf931_82 x :=
  supported_iff check_a83ad8cdf931_82 x
example : tests check_a83ad8cdf931_82 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_dd716b4fb974_8 : Rule := ⟨"dd716b4fb974_8", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_dd716b4fb974_8 (x : Evidence) :
    review check_dd716b4fb974_8 x = .follow ↔ supported check_dd716b4fb974_8 x :=
  supported_iff check_dd716b4fb974_8 x
example : tests check_dd716b4fb974_8 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第三十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_dd716b4fb974_35 : Rule := ⟨"dd716b4fb974_35", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_dd716b4fb974_35 (x : Evidence) :
    review check_dd716b4fb974_35 x = .follow ↔ supported check_dd716b4fb974_35 x :=
  supported_iff check_dd716b4fb974_35 x
example : tests check_dd716b4fb974_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd716b4fb974_37 : Rule := ⟨"dd716b4fb974_37", .criminal, "构成犯罪的"⟩
theorem rule_dd716b4fb974_37 (x : Evidence) :
    review check_dd716b4fb974_37 x = .criminal ↔ supported check_dd716b4fb974_37 x :=
  supported_iff check_dd716b4fb974_37 x
example : tests check_dd716b4fb974_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd716b4fb974_38 : Rule := ⟨"dd716b4fb974_38", .criminal, "构成犯罪的"⟩
theorem rule_dd716b4fb974_38 (x : Evidence) :
    review check_dd716b4fb974_38 x = .criminal ↔ supported check_dd716b4fb974_38 x :=
  supported_iff check_dd716b4fb974_38 x
example : tests check_dd716b4fb974_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe950581c609_33 : Rule := ⟨"fe950581c609_33", .criminal, "构成犯罪的"⟩
theorem rule_fe950581c609_33 (x : Evidence) :
    review check_fe950581c609_33 x = .criminal ↔ supported check_fe950581c609_33 x :=
  supported_iff check_fe950581c609_33 x
example : tests check_fe950581c609_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_84f422e01734_40 : Rule := ⟨"84f422e01734_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_84f422e01734_40 (x : Evidence) :
    review check_84f422e01734_40 x = .follow ↔ supported check_84f422e01734_40 x :=
  supported_iff check_84f422e01734_40 x
example : tests check_84f422e01734_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f807ff1a5ba_44 : Rule := ⟨"5f807ff1a5ba_44", .criminal, "构成犯罪的"⟩
theorem rule_5f807ff1a5ba_44 (x : Evidence) :
    review check_5f807ff1a5ba_44 x = .criminal ↔ supported check_5f807ff1a5ba_44 x :=
  supported_iff check_5f807ff1a5ba_44 x
example : tests check_5f807ff1a5ba_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5f807ff1a5ba_49 : Rule := ⟨"5f807ff1a5ba_49", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_5f807ff1a5ba_49 (x : Evidence) :
    review check_5f807ff1a5ba_49 x = .follow ↔ supported check_5f807ff1a5ba_49 x :=
  supported_iff check_5f807ff1a5ba_49 x
example : tests check_5f807ff1a5ba_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7cc887e46a1_32 : Rule := ⟨"d7cc887e46a1_32", .criminal, "构成犯罪的"⟩
theorem rule_d7cc887e46a1_32 (x : Evidence) :
    review check_d7cc887e46a1_32 x = .criminal ↔ supported check_d7cc887e46a1_32 x :=
  supported_iff check_d7cc887e46a1_32 x
example : tests check_d7cc887e46a1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d7cc887e46a1_33 : Rule := ⟨"d7cc887e46a1_33", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d7cc887e46a1_33 (x : Evidence) :
    review check_d7cc887e46a1_33 x = .follow ↔ supported check_d7cc887e46a1_33 x :=
  supported_iff check_d7cc887e46a1_33 x
example : tests check_d7cc887e46a1_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_cbac84cf4eac_17 : Rule := ⟨"cbac84cf4eac_17", .regulations, "法律、法规另有规定的"⟩
theorem rule_cbac84cf4eac_17 (x : Evidence) :
    review check_cbac84cf4eac_17 x = .follow ↔ supported check_cbac84cf4eac_17 x :=
  supported_iff check_cbac84cf4eac_17 x
example : tests check_cbac84cf4eac_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第二十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_cbac84cf4eac_23 : Rule := ⟨"cbac84cf4eac_23", .regulations, "法律、法规另有规定的"⟩
theorem rule_cbac84cf4eac_23 (x : Evidence) :
    review check_cbac84cf4eac_23 x = .follow ↔ supported check_cbac84cf4eac_23 x :=
  supported_iff check_cbac84cf4eac_23 x
example : tests check_cbac84cf4eac_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第六十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4ccffeecb6d9_66 : Rule := ⟨"4ccffeecb6d9_66", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_4ccffeecb6d9_66 (x : Evidence) :
    review check_4ccffeecb6d9_66 x = .follow ↔ supported check_4ccffeecb6d9_66 x :=
  supported_iff check_4ccffeecb6d9_66 x
example : tests check_4ccffeecb6d9_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30a7c90e68c7_28 : Rule := ⟨"30a7c90e68c7_28", .criminal, "构成犯罪的"⟩
theorem rule_30a7c90e68c7_28 (x : Evidence) :
    review check_30a7c90e68c7_28 x = .criminal ↔ supported check_30a7c90e68c7_28 x :=
  supported_iff check_30a7c90e68c7_28 x
example : tests check_30a7c90e68c7_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30a7c90e68c7_30 : Rule := ⟨"30a7c90e68c7_30", .criminal, "构成犯罪的"⟩
theorem rule_30a7c90e68c7_30 (x : Evidence) :
    review check_30a7c90e68c7_30 x = .criminal ↔ supported check_30a7c90e68c7_30 x :=
  supported_iff check_30a7c90e68c7_30 x
example : tests check_30a7c90e68c7_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_cf5fb2bd5728_2 : Rule := ⟨"cf5fb2bd5728_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_cf5fb2bd5728_2 (x : Evidence) :
    review check_cf5fb2bd5728_2 x = .follow ↔ supported check_cf5fb2bd5728_2 x :=
  supported_iff check_cf5fb2bd5728_2 x
example : tests check_cf5fb2bd5728_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5989b6e871b5_27 : Rule := ⟨"5989b6e871b5_27", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5989b6e871b5_27 (x : Evidence) :
    review check_5989b6e871b5_27 x = .follow ↔ supported check_5989b6e871b5_27 x :=
  supported_iff check_5989b6e871b5_27 x
example : tests check_5989b6e871b5_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_94644be9d427_57 : Rule := ⟨"94644be9d427_57", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_94644be9d427_57 (x : Evidence) :
    review check_94644be9d427_57 x = .follow ↔ supported check_94644be9d427_57 x :=
  supported_iff check_94644be9d427_57 x
example : tests check_94644be9d427_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dc80aa549da_46 : Rule := ⟨"6dc80aa549da_46", .criminal, "构成犯罪的"⟩
theorem rule_6dc80aa549da_46 (x : Evidence) :
    review check_6dc80aa549da_46 x = .criminal ↔ supported check_6dc80aa549da_46 x :=
  supported_iff check_6dc80aa549da_46 x
example : tests check_6dc80aa549da_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f03923fd2e64_33 : Rule := ⟨"f03923fd2e64_33", .criminal, "构成犯罪的"⟩
theorem rule_f03923fd2e64_33 (x : Evidence) :
    review check_f03923fd2e64_33 x = .criminal ↔ supported check_f03923fd2e64_33 x :=
  supported_iff check_f03923fd2e64_33 x
example : tests check_f03923fd2e64_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f03923fd2e64_34 : Rule := ⟨"f03923fd2e64_34", .criminal, "构成犯罪的"⟩
theorem rule_f03923fd2e64_34 (x : Evidence) :
    review check_f03923fd2e64_34 x = .criminal ↔ supported check_f03923fd2e64_34 x :=
  supported_iff check_f03923fd2e64_34 x
example : tests check_f03923fd2e64_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cf02a14d973_48 : Rule := ⟨"7cf02a14d973_48", .criminal, "构成犯罪的"⟩
theorem rule_7cf02a14d973_48 (x : Evidence) :
    review check_7cf02a14d973_48 x = .criminal ↔ supported check_7cf02a14d973_48 x :=
  supported_iff check_7cf02a14d973_48 x
example : tests check_7cf02a14d973_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第六十五条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c35d5f74b45e_65 : Rule := ⟨"c35d5f74b45e_65", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c35d5f74b45e_65 (x : Evidence) :
    review check_c35d5f74b45e_65 x = .follow ↔ supported check_c35d5f74b45e_65 x :=
  supported_iff check_c35d5f74b45e_65 x
example : tests check_c35d5f74b45e_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d780a4c143d3_33 : Rule := ⟨"d780a4c143d3_33", .criminal, "构成犯罪的"⟩
theorem rule_d780a4c143d3_33 (x : Evidence) :
    review check_d780a4c143d3_33 x = .criminal ↔ supported check_d780a4c143d3_33 x :=
  supported_iff check_d780a4c143d3_33 x
example : tests check_d780a4c143d3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d780a4c143d3_35 : Rule := ⟨"d780a4c143d3_35", .criminal, "构成犯罪的"⟩
theorem rule_d780a4c143d3_35 (x : Evidence) :
    review check_d780a4c143d3_35 x = .criminal ↔ supported check_d780a4c143d3_35 x :=
  supported_iff check_d780a4c143d3_35 x
example : tests check_d780a4c143d3_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d780a4c143d3_36 : Rule := ⟨"d780a4c143d3_36", .criminal, "构成犯罪的"⟩
theorem rule_d780a4c143d3_36 (x : Evidence) :
    review check_d780a4c143d3_36 x = .criminal ↔ supported check_d780a4c143d3_36 x :=
  supported_iff check_d780a4c143d3_36 x
example : tests check_d780a4c143d3_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d780a4c143d3_37 : Rule := ⟨"d780a4c143d3_37", .criminal, "构成犯罪的"⟩
theorem rule_d780a4c143d3_37 (x : Evidence) :
    review check_d780a4c143d3_37 x = .criminal ↔ supported check_d780a4c143d3_37 x :=
  supported_iff check_d780a4c143d3_37 x
example : tests check_d780a4c143d3_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_444a3ba97230_15 : Rule := ⟨"444a3ba97230_15", .criminal, "构成犯罪的"⟩
theorem rule_444a3ba97230_15 (x : Evidence) :
    review check_444a3ba97230_15 x = .criminal ↔ supported check_444a3ba97230_15 x :=
  supported_iff check_444a3ba97230_15 x
example : tests check_444a3ba97230_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9f258317277_45 : Rule := ⟨"c9f258317277_45", .criminal, "构成犯罪的"⟩
theorem rule_c9f258317277_45 (x : Evidence) :
    review check_c9f258317277_45 x = .criminal ↔ supported check_c9f258317277_45 x :=
  supported_iff check_c9f258317277_45 x
example : tests check_c9f258317277_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_343cf70ce6f5_39 : Rule := ⟨"343cf70ce6f5_39", .criminal, "构成犯罪的"⟩
theorem rule_343cf70ce6f5_39 (x : Evidence) :
    review check_343cf70ce6f5_39 x = .criminal ↔ supported check_343cf70ce6f5_39 x :=
  supported_iff check_343cf70ce6f5_39 x
example : tests check_343cf70ce6f5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_882c7199b59d_37 : Rule := ⟨"882c7199b59d_37", .criminal, "构成犯罪的"⟩
theorem rule_882c7199b59d_37 (x : Evidence) :
    review check_882c7199b59d_37 x = .criminal ↔ supported check_882c7199b59d_37 x :=
  supported_iff check_882c7199b59d_37 x
example : tests check_882c7199b59d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20e410d2e192_23 : Rule := ⟨"20e410d2e192_23", .criminal, "构成犯罪的"⟩
theorem rule_20e410d2e192_23 (x : Evidence) :
    review check_20e410d2e192_23 x = .criminal ↔ supported check_20e410d2e192_23 x :=
  supported_iff check_20e410d2e192_23 x
example : tests check_20e410d2e192_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20e410d2e192_25 : Rule := ⟨"20e410d2e192_25", .criminal, "构成犯罪的"⟩
theorem rule_20e410d2e192_25 (x : Evidence) :
    review check_20e410d2e192_25 x = .criminal ↔ supported check_20e410d2e192_25 x :=
  supported_iff check_20e410d2e192_25 x
example : tests check_20e410d2e192_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f3523a4c652_36 : Rule := ⟨"4f3523a4c652_36", .criminal, "构成犯罪的"⟩
theorem rule_4f3523a4c652_36 (x : Evidence) :
    review check_4f3523a4c652_36 x = .criminal ↔ supported check_4f3523a4c652_36 x :=
  supported_iff check_4f3523a4c652_36 x
example : tests check_4f3523a4c652_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f3523a4c652_37 : Rule := ⟨"4f3523a4c652_37", .criminal, "构成犯罪的"⟩
theorem rule_4f3523a4c652_37 (x : Evidence) :
    review check_4f3523a4c652_37 x = .criminal ↔ supported check_4f3523a4c652_37 x :=
  supported_iff check_4f3523a4c652_37 x
example : tests check_4f3523a4c652_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb6714bc0a13_19 : Rule := ⟨"cb6714bc0a13_19", .criminal, "构成犯罪的"⟩
theorem rule_cb6714bc0a13_19 (x : Evidence) :
    review check_cb6714bc0a13_19 x = .criminal ↔ supported check_cb6714bc0a13_19 x :=
  supported_iff check_cb6714bc0a13_19 x
example : tests check_cb6714bc0a13_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb6714bc0a13_20 : Rule := ⟨"cb6714bc0a13_20", .criminal, "构成犯罪的"⟩
theorem rule_cb6714bc0a13_20 (x : Evidence) :
    review check_cb6714bc0a13_20 x = .criminal ↔ supported check_cb6714bc0a13_20 x :=
  supported_iff check_cb6714bc0a13_20 x
example : tests check_cb6714bc0a13_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb6714bc0a13_21 : Rule := ⟨"cb6714bc0a13_21", .criminal, "构成犯罪的"⟩
theorem rule_cb6714bc0a13_21 (x : Evidence) :
    review check_cb6714bc0a13_21 x = .criminal ↔ supported check_cb6714bc0a13_21 x :=
  supported_iff check_cb6714bc0a13_21 x
example : tests check_cb6714bc0a13_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b7aaf407bf8_57 : Rule := ⟨"8b7aaf407bf8_57", .criminal, "构成犯罪的"⟩
theorem rule_8b7aaf407bf8_57 (x : Evidence) :
    review check_8b7aaf407bf8_57 x = .criminal ↔ supported check_8b7aaf407bf8_57 x :=
  supported_iff check_8b7aaf407bf8_57 x
example : tests check_8b7aaf407bf8_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_031e4642103b_37 : Rule := ⟨"031e4642103b_37", .judicial, "构成犯罪的"⟩
theorem rule_031e4642103b_37 (x : Evidence) :
    review check_031e4642103b_37 x = .judicial ↔ supported check_031e4642103b_37 x :=
  supported_iff check_031e4642103b_37 x
example : tests check_031e4642103b_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74cae7631d21_45 : Rule := ⟨"74cae7631d21_45", .criminal, "构成犯罪的"⟩
theorem rule_74cae7631d21_45 (x : Evidence) :
    review check_74cae7631d21_45 x = .criminal ↔ supported check_74cae7631d21_45 x :=
  supported_iff check_74cae7631d21_45 x
example : tests check_74cae7631d21_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第六十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_88b55be550a7_62 : Rule := ⟨"88b55be550a7_62", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_88b55be550a7_62 (x : Evidence) :
    review check_88b55be550a7_62 x = .follow ↔ supported check_88b55be550a7_62 x :=
  supported_iff check_88b55be550a7_62 x
example : tests check_88b55be550a7_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_08781e342b86_9 : Rule := ⟨"08781e342b86_9", .regulations, "法律、法规另有规定的"⟩
theorem rule_08781e342b86_9 (x : Evidence) :
    review check_08781e342b86_9 x = .follow ↔ supported check_08781e342b86_9 x :=
  supported_iff check_08781e342b86_9 x
example : tests check_08781e342b86_9 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08781e342b86_32 : Rule := ⟨"08781e342b86_32", .criminal, "构成犯罪的"⟩
theorem rule_08781e342b86_32 (x : Evidence) :
    review check_08781e342b86_32 x = .criminal ↔ supported check_08781e342b86_32 x :=
  supported_iff check_08781e342b86_32 x
example : tests check_08781e342b86_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第三十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_af4bfef039e4_37 : Rule := ⟨"af4bfef039e4_37", .judicial, "构成犯罪的"⟩
theorem rule_af4bfef039e4_37 (x : Evidence) :
    review check_af4bfef039e4_37 x = .judicial ↔ supported check_af4bfef039e4_37 x :=
  supported_iff check_af4bfef039e4_37 x
example : tests check_af4bfef039e4_37 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_af4bfef039e4_38 : Rule := ⟨"af4bfef039e4_38", .judicial, "构成犯罪的"⟩
theorem rule_af4bfef039e4_38 (x : Evidence) :
    review check_af4bfef039e4_38 x = .judicial ↔ supported check_af4bfef039e4_38 x :=
  supported_iff check_af4bfef039e4_38 x
example : tests check_af4bfef039e4_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_9b8b0c46fd08_3 : Rule := ⟨"9b8b0c46fd08_3", .regulations, "法律、法规另有规定的"⟩
theorem rule_9b8b0c46fd08_3 (x : Evidence) :
    review check_9b8b0c46fd08_3 x = .follow ↔ supported check_9b8b0c46fd08_3 x :=
  supported_iff check_9b8b0c46fd08_3 x
example : tests check_9b8b0c46fd08_3 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9b8b0c46fd08_38 : Rule := ⟨"9b8b0c46fd08_38", .judicial, "构成犯罪的"⟩
theorem rule_9b8b0c46fd08_38 (x : Evidence) :
    review check_9b8b0c46fd08_38 x = .judicial ↔ supported check_9b8b0c46fd08_38 x :=
  supported_iff check_9b8b0c46fd08_38 x
example : tests check_9b8b0c46fd08_38 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9b8b0c46fd08_39 : Rule := ⟨"9b8b0c46fd08_39", .judicial, "构成犯罪的"⟩
theorem rule_9b8b0c46fd08_39 (x : Evidence) :
    review check_9b8b0c46fd08_39 x = .judicial ↔ supported check_9b8b0c46fd08_39 x :=
  supported_iff check_9b8b0c46fd08_39 x
example : tests check_9b8b0c46fd08_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第四十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9b8b0c46fd08_40 : Rule := ⟨"9b8b0c46fd08_40", .judicial, "构成犯罪的"⟩
theorem rule_9b8b0c46fd08_40 (x : Evidence) :
    review check_9b8b0c46fd08_40 x = .judicial ↔ supported check_9b8b0c46fd08_40 x :=
  supported_iff check_9b8b0c46fd08_40 x
example : tests check_9b8b0c46fd08_40 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9b8b0c46fd08_41 : Rule := ⟨"9b8b0c46fd08_41", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_9b8b0c46fd08_41 (x : Evidence) :
    review check_9b8b0c46fd08_41 x = .follow ↔ supported check_9b8b0c46fd08_41 x :=
  supported_iff check_9b8b0c46fd08_41 x
example : tests check_9b8b0c46fd08_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7edd109c8392_25 : Rule := ⟨"7edd109c8392_25", .criminal, "构成犯罪的"⟩
theorem rule_7edd109c8392_25 (x : Evidence) :
    review check_7edd109c8392_25 x = .criminal ↔ supported check_7edd109c8392_25 x :=
  supported_iff check_7edd109c8392_25 x
example : tests check_7edd109c8392_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7edd109c8392_26 : Rule := ⟨"7edd109c8392_26", .criminal, "构成犯罪的"⟩
theorem rule_7edd109c8392_26 (x : Evidence) :
    review check_7edd109c8392_26 x = .criminal ↔ supported check_7edd109c8392_26 x :=
  supported_iff check_7edd109c8392_26 x
example : tests check_7edd109c8392_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c78eff26d9c_26 : Rule := ⟨"9c78eff26d9c_26", .criminal, "构成犯罪的"⟩
theorem rule_9c78eff26d9c_26 (x : Evidence) :
    review check_9c78eff26d9c_26 x = .criminal ↔ supported check_9c78eff26d9c_26 x :=
  supported_iff check_9c78eff26d9c_26 x
example : tests check_9c78eff26d9c_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c78eff26d9c_27 : Rule := ⟨"9c78eff26d9c_27", .criminal, "构成犯罪的"⟩
theorem rule_9c78eff26d9c_27 (x : Evidence) :
    review check_9c78eff26d9c_27 x = .criminal ↔ supported check_9c78eff26d9c_27 x :=
  supported_iff check_9c78eff26d9c_27 x
example : tests check_9c78eff26d9c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_808fd3eea8c1_21 : Rule := ⟨"808fd3eea8c1_21", .criminal, "构成犯罪的"⟩
theorem rule_808fd3eea8c1_21 (x : Evidence) :
    review check_808fd3eea8c1_21 x = .criminal ↔ supported check_808fd3eea8c1_21 x :=
  supported_iff check_808fd3eea8c1_21 x
example : tests check_808fd3eea8c1_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_808fd3eea8c1_27 : Rule := ⟨"808fd3eea8c1_27", .criminal, "构成犯罪的"⟩
theorem rule_808fd3eea8c1_27 (x : Evidence) :
    review check_808fd3eea8c1_27 x = .criminal ↔ supported check_808fd3eea8c1_27 x :=
  supported_iff check_808fd3eea8c1_27 x
example : tests check_808fd3eea8c1_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20b8f0a91543_40 : Rule := ⟨"20b8f0a91543_40", .criminal, "构成犯罪的"⟩
theorem rule_20b8f0a91543_40 (x : Evidence) :
    review check_20b8f0a91543_40 x = .criminal ↔ supported check_20b8f0a91543_40 x :=
  supported_iff check_20b8f0a91543_40 x
example : tests check_20b8f0a91543_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_6d71afaefa2a_14 : Rule := ⟨"6d71afaefa2a_14", .judicial, "构成犯罪的"⟩
theorem rule_6d71afaefa2a_14 (x : Evidence) :
    review check_6d71afaefa2a_14 x = .judicial ↔ supported check_6d71afaefa2a_14 x :=
  supported_iff check_6d71afaefa2a_14 x
example : tests check_6d71afaefa2a_14 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a57b32c2d1d4_50 : Rule := ⟨"a57b32c2d1d4_50", .criminal, "构成犯罪的"⟩
theorem rule_a57b32c2d1d4_50 (x : Evidence) :
    review check_a57b32c2d1d4_50 x = .criminal ↔ supported check_a57b32c2d1d4_50 x :=
  supported_iff check_a57b32c2d1d4_50 x
example : tests check_a57b32c2d1d4_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d721387f8041_37 : Rule := ⟨"d721387f8041_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d721387f8041_37 (x : Evidence) :
    review check_d721387f8041_37 x = .follow ↔ supported check_d721387f8041_37 x :=
  supported_iff check_d721387f8041_37 x
example : tests check_d721387f8041_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d721387f8041_39 : Rule := ⟨"d721387f8041_39", .criminal, "构成犯罪的"⟩
theorem rule_d721387f8041_39 (x : Evidence) :
    review check_d721387f8041_39 x = .criminal ↔ supported check_d721387f8041_39 x :=
  supported_iff check_d721387f8041_39 x
example : tests check_d721387f8041_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4c371b8f299_46 : Rule := ⟨"e4c371b8f299_46", .criminal, "构成犯罪的"⟩
theorem rule_e4c371b8f299_46 (x : Evidence) :
    review check_e4c371b8f299_46 x = .criminal ↔ supported check_e4c371b8f299_46 x :=
  supported_iff check_e4c371b8f299_46 x
example : tests check_e4c371b8f299_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f86fcfe0080_38 : Rule := ⟨"5f86fcfe0080_38", .criminal, "构成犯罪的"⟩
theorem rule_5f86fcfe0080_38 (x : Evidence) :
    review check_5f86fcfe0080_38 x = .criminal ↔ supported check_5f86fcfe0080_38 x :=
  supported_iff check_5f86fcfe0080_38 x
example : tests check_5f86fcfe0080_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5f86fcfe0080_40 : Rule := ⟨"5f86fcfe0080_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5f86fcfe0080_40 (x : Evidence) :
    review check_5f86fcfe0080_40 x = .follow ↔ supported check_5f86fcfe0080_40 x :=
  supported_iff check_5f86fcfe0080_40 x
example : tests check_5f86fcfe0080_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d78b7c20544_38 : Rule := ⟨"0d78b7c20544_38", .criminal, "构成犯罪的"⟩
theorem rule_0d78b7c20544_38 (x : Evidence) :
    review check_0d78b7c20544_38 x = .criminal ↔ supported check_0d78b7c20544_38 x :=
  supported_iff check_0d78b7c20544_38 x
example : tests check_0d78b7c20544_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_7a9adcfda7c8_50 : Rule := ⟨"7a9adcfda7c8_50", .regulations, "法律、法规另有规定的"⟩
theorem rule_7a9adcfda7c8_50 (x : Evidence) :
    review check_7a9adcfda7c8_50 x = .follow ↔ supported check_7a9adcfda7c8_50 x :=
  supported_iff check_7a9adcfda7c8_50 x
example : tests check_7a9adcfda7c8_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_7a9adcfda7c8_52 : Rule := ⟨"7a9adcfda7c8_52", .regulations, "法律、法规另有规定的"⟩
theorem rule_7a9adcfda7c8_52 (x : Evidence) :
    review check_7a9adcfda7c8_52 x = .follow ↔ supported check_7a9adcfda7c8_52 x :=
  supported_iff check_7a9adcfda7c8_52 x
example : tests check_7a9adcfda7c8_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a9adcfda7c8_56 : Rule := ⟨"7a9adcfda7c8_56", .criminal, "构成犯罪的"⟩
theorem rule_7a9adcfda7c8_56 (x : Evidence) :
    review check_7a9adcfda7c8_56 x = .criminal ↔ supported check_7a9adcfda7c8_56 x :=
  supported_iff check_7a9adcfda7c8_56 x
example : tests check_7a9adcfda7c8_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7de84bb45287_65 : Rule := ⟨"7de84bb45287_65", .criminal, "构成犯罪的"⟩
theorem rule_7de84bb45287_65 (x : Evidence) :
    review check_7de84bb45287_65 x = .criminal ↔ supported check_7de84bb45287_65 x :=
  supported_iff check_7de84bb45287_65 x
example : tests check_7de84bb45287_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a171c15d6162_18 : Rule := ⟨"a171c15d6162_18", .judicial, "构成犯罪的"⟩
theorem rule_a171c15d6162_18 (x : Evidence) :
    review check_a171c15d6162_18 x = .judicial ↔ supported check_a171c15d6162_18 x :=
  supported_iff check_a171c15d6162_18 x
example : tests check_a171c15d6162_18 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第二十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a171c15d6162_20 : Rule := ⟨"a171c15d6162_20", .judicial, "构成犯罪的"⟩
theorem rule_a171c15d6162_20 (x : Evidence) :
    review check_a171c15d6162_20 x = .judicial ↔ supported check_a171c15d6162_20 x :=
  supported_iff check_a171c15d6162_20 x
example : tests check_a171c15d6162_20 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fad915e71b0_25 : Rule := ⟨"1fad915e71b0_25", .criminal, "构成犯罪的"⟩
theorem rule_1fad915e71b0_25 (x : Evidence) :
    review check_1fad915e71b0_25 x = .criminal ↔ supported check_1fad915e71b0_25 x :=
  supported_iff check_1fad915e71b0_25 x
example : tests check_1fad915e71b0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_6749f98a0a72_22 : Rule := ⟨"6749f98a0a72_22", .judicial, "构成犯罪的"⟩
theorem rule_6749f98a0a72_22 (x : Evidence) :
    review check_6749f98a0a72_22 x = .judicial ↔ supported check_6749f98a0a72_22 x :=
  supported_iff check_6749f98a0a72_22 x
example : tests check_6749f98a0a72_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_6749f98a0a72_23 : Rule := ⟨"6749f98a0a72_23", .judicial, "构成犯罪的"⟩
theorem rule_6749f98a0a72_23 (x : Evidence) :
    review check_6749f98a0a72_23 x = .judicial ↔ supported check_6749f98a0a72_23 x :=
  supported_iff check_6749f98a0a72_23 x
example : tests check_6749f98a0a72_23 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第五十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4b4d8eff6f11_51 : Rule := ⟨"4b4d8eff6f11_51", .judicial, "构成犯罪的"⟩
theorem rule_4b4d8eff6f11_51 (x : Evidence) :
    review check_4b4d8eff6f11_51 x = .judicial ↔ supported check_4b4d8eff6f11_51 x :=
  supported_iff check_4b4d8eff6f11_51 x
example : tests check_4b4d8eff6f11_51 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf7631348d3d_40 : Rule := ⟨"bf7631348d3d_40", .criminal, "构成犯罪的"⟩
theorem rule_bf7631348d3d_40 (x : Evidence) :
    review check_bf7631348d3d_40 x = .criminal ↔ supported check_bf7631348d3d_40 x :=
  supported_iff check_bf7631348d3d_40 x
example : tests check_bf7631348d3d_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bf7631348d3d_41 : Rule := ⟨"bf7631348d3d_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_bf7631348d3d_41 (x : Evidence) :
    review check_bf7631348d3d_41 x = .follow ↔ supported check_bf7631348d3d_41 x :=
  supported_iff check_bf7631348d3d_41 x
example : tests check_bf7631348d3d_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80cae21d12f7_37 : Rule := ⟨"80cae21d12f7_37", .criminal, "构成犯罪的"⟩
theorem rule_80cae21d12f7_37 (x : Evidence) :
    review check_80cae21d12f7_37 x = .criminal ↔ supported check_80cae21d12f7_37 x :=
  supported_iff check_80cae21d12f7_37 x
example : tests check_80cae21d12f7_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e67428e3329d_26 : Rule := ⟨"e67428e3329d_26", .criminal, "构成犯罪的"⟩
theorem rule_e67428e3329d_26 (x : Evidence) :
    review check_e67428e3329d_26 x = .criminal ↔ supported check_e67428e3329d_26 x :=
  supported_iff check_e67428e3329d_26 x
example : tests check_e67428e3329d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e67428e3329d_27 : Rule := ⟨"e67428e3329d_27", .criminal, "构成犯罪的"⟩
theorem rule_e67428e3329d_27 (x : Evidence) :
    review check_e67428e3329d_27 x = .criminal ↔ supported check_e67428e3329d_27 x :=
  supported_iff check_e67428e3329d_27 x
example : tests check_e67428e3329d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d324779ffc9_18 : Rule := ⟨"0d324779ffc9_18", .criminal, "构成犯罪的"⟩
theorem rule_0d324779ffc9_18 (x : Evidence) :
    review check_0d324779ffc9_18 x = .criminal ↔ supported check_0d324779ffc9_18 x :=
  supported_iff check_0d324779ffc9_18 x
example : tests check_0d324779ffc9_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0d324779ffc9_20 : Rule := ⟨"0d324779ffc9_20", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0d324779ffc9_20 (x : Evidence) :
    review check_0d324779ffc9_20 x = .follow ↔ supported check_0d324779ffc9_20 x :=
  supported_iff check_0d324779ffc9_20 x
example : tests check_0d324779ffc9_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c717c743a0b1_82 : Rule := ⟨"c717c743a0b1_82", .criminal, "构成犯罪的"⟩
theorem rule_c717c743a0b1_82 (x : Evidence) :
    review check_c717c743a0b1_82 x = .criminal ↔ supported check_c717c743a0b1_82 x :=
  supported_iff check_c717c743a0b1_82 x
example : tests check_c717c743a0b1_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7c453eee350_50 : Rule := ⟨"d7c453eee350_50", .criminal, "构成犯罪的"⟩
theorem rule_d7c453eee350_50 (x : Evidence) :
    review check_d7c453eee350_50 x = .criminal ↔ supported check_d7c453eee350_50 x :=
  supported_iff check_d7c453eee350_50 x
example : tests check_d7c453eee350_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7c453eee350_51 : Rule := ⟨"d7c453eee350_51", .criminal, "构成犯罪的"⟩
theorem rule_d7c453eee350_51 (x : Evidence) :
    review check_d7c453eee350_51 x = .criminal ↔ supported check_d7c453eee350_51 x :=
  supported_iff check_d7c453eee350_51 x
example : tests check_d7c453eee350_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第三十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_28c7987d7db7_38 : Rule := ⟨"28c7987d7db7_38", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_28c7987d7db7_38 (x : Evidence) :
    review check_28c7987d7db7_38 x = .follow ↔ supported check_28c7987d7db7_38 x :=
  supported_iff check_28c7987d7db7_38 x
example : tests check_28c7987d7db7_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95a90ad40c50_44 : Rule := ⟨"95a90ad40c50_44", .criminal, "构成犯罪的"⟩
theorem rule_95a90ad40c50_44 (x : Evidence) :
    review check_95a90ad40c50_44 x = .criminal ↔ supported check_95a90ad40c50_44 x :=
  supported_iff check_95a90ad40c50_44 x
example : tests check_95a90ad40c50_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四十五条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_250f920bf3a6_45 : Rule := ⟨"250f920bf3a6_45", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_250f920bf3a6_45 (x : Evidence) :
    review check_250f920bf3a6_45 x = .follow ↔ supported check_250f920bf3a6_45 x :=
  supported_iff check_250f920bf3a6_45 x
example : tests check_250f920bf3a6_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_250f920bf3a6_47 : Rule := ⟨"250f920bf3a6_47", .criminal, "构成犯罪的"⟩
theorem rule_250f920bf3a6_47 (x : Evidence) :
    review check_250f920bf3a6_47 x = .criminal ↔ supported check_250f920bf3a6_47 x :=
  supported_iff check_250f920bf3a6_47 x
example : tests check_250f920bf3a6_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_250f920bf3a6_48 : Rule := ⟨"250f920bf3a6_48", .criminal, "构成犯罪的"⟩
theorem rule_250f920bf3a6_48 (x : Evidence) :
    review check_250f920bf3a6_48 x = .criminal ↔ supported check_250f920bf3a6_48 x :=
  supported_iff check_250f920bf3a6_48 x
example : tests check_250f920bf3a6_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3003a132e844_28 : Rule := ⟨"3003a132e844_28", .criminal, "构成犯罪的"⟩
theorem rule_3003a132e844_28 (x : Evidence) :
    review check_3003a132e844_28 x = .criminal ↔ supported check_3003a132e844_28 x :=
  supported_iff check_3003a132e844_28 x
example : tests check_3003a132e844_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_4d35f96b8c0c_20 : Rule := ⟨"4d35f96b8c0c_20", .regulations, "法律、法规另有规定的"⟩
theorem rule_4d35f96b8c0c_20 (x : Evidence) :
    review check_4d35f96b8c0c_20 x = .follow ↔ supported check_4d35f96b8c0c_20 x :=
  supported_iff check_4d35f96b8c0c_20 x
example : tests check_4d35f96b8c0c_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d35f96b8c0c_48 : Rule := ⟨"4d35f96b8c0c_48", .criminal, "构成犯罪的"⟩
theorem rule_4d35f96b8c0c_48 (x : Evidence) :
    review check_4d35f96b8c0c_48 x = .criminal ↔ supported check_4d35f96b8c0c_48 x :=
  supported_iff check_4d35f96b8c0c_48 x
example : tests check_4d35f96b8c0c_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_df5549b40c7b_38 : Rule := ⟨"df5549b40c7b_38", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_df5549b40c7b_38 (x : Evidence) :
    review check_df5549b40c7b_38 x = .follow ↔ supported check_df5549b40c7b_38 x :=
  supported_iff check_df5549b40c7b_38 x
example : tests check_df5549b40c7b_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第四十四条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_cb6b65fc9be5_44 : Rule := ⟨"cb6b65fc9be5_44", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_cb6b65fc9be5_44 (x : Evidence) :
    review check_cb6b65fc9be5_44 x = .follow ↔ supported check_cb6b65fc9be5_44 x :=
  supported_iff check_cb6b65fc9be5_44 x
example : tests check_cb6b65fc9be5_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a273af02f0cb_36 : Rule := ⟨"a273af02f0cb_36", .criminal, "构成犯罪的"⟩
theorem rule_a273af02f0cb_36 (x : Evidence) :
    review check_a273af02f0cb_36 x = .criminal ↔ supported check_a273af02f0cb_36 x :=
  supported_iff check_a273af02f0cb_36 x
example : tests check_a273af02f0cb_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02b3454c6206_53 : Rule := ⟨"02b3454c6206_53", .criminal, "构成犯罪的"⟩
theorem rule_02b3454c6206_53 (x : Evidence) :
    review check_02b3454c6206_53 x = .criminal ↔ supported check_02b3454c6206_53 x :=
  supported_iff check_02b3454c6206_53 x
example : tests check_02b3454c6206_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0b24fbeb586_56 : Rule := ⟨"b0b24fbeb586_56", .criminal, "构成犯罪的"⟩
theorem rule_b0b24fbeb586_56 (x : Evidence) :
    review check_b0b24fbeb586_56 x = .criminal ↔ supported check_b0b24fbeb586_56 x :=
  supported_iff check_b0b24fbeb586_56 x
example : tests check_b0b24fbeb586_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第五十七条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_b0b24fbeb586_57 : Rule := ⟨"b0b24fbeb586_57", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_b0b24fbeb586_57 (x : Evidence) :
    review check_b0b24fbeb586_57 x = .follow ↔ supported check_b0b24fbeb586_57 x :=
  supported_iff check_b0b24fbeb586_57 x
example : tests check_b0b24fbeb586_57 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9a21e0286c_47 : Rule := ⟨"8c9a21e0286c_47", .criminal, "构成犯罪的"⟩
theorem rule_8c9a21e0286c_47 (x : Evidence) :
    review check_8c9a21e0286c_47 x = .criminal ↔ supported check_8c9a21e0286c_47 x :=
  supported_iff check_8c9a21e0286c_47 x
example : tests check_8c9a21e0286c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cb89febb3c18_41 : Rule := ⟨"cb89febb3c18_41", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_cb89febb3c18_41 (x : Evidence) :
    review check_cb89febb3c18_41 x = .follow ↔ supported check_cb89febb3c18_41 x :=
  supported_iff check_cb89febb3c18_41 x
example : tests check_cb89febb3c18_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4aae65160395_39 : Rule := ⟨"4aae65160395_39", .criminal, "构成犯罪的"⟩
theorem rule_4aae65160395_39 (x : Evidence) :
    review check_4aae65160395_39 x = .criminal ↔ supported check_4aae65160395_39 x :=
  supported_iff check_4aae65160395_39 x
example : tests check_4aae65160395_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f66d40c6aacc_26 : Rule := ⟨"f66d40c6aacc_26", .criminal, "构成犯罪的"⟩
theorem rule_f66d40c6aacc_26 (x : Evidence) :
    review check_f66d40c6aacc_26 x = .criminal ↔ supported check_f66d40c6aacc_26 x :=
  supported_iff check_f66d40c6aacc_26 x
example : tests check_f66d40c6aacc_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f66d40c6aacc_28 : Rule := ⟨"f66d40c6aacc_28", .criminal, "构成犯罪的"⟩
theorem rule_f66d40c6aacc_28 (x : Evidence) :
    review check_f66d40c6aacc_28 x = .criminal ↔ supported check_f66d40c6aacc_28 x :=
  supported_iff check_f66d40c6aacc_28 x
example : tests check_f66d40c6aacc_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7b27afeea21_40 : Rule := ⟨"f7b27afeea21_40", .criminal, "构成犯罪的"⟩
theorem rule_f7b27afeea21_40 (x : Evidence) :
    review check_f7b27afeea21_40 x = .criminal ↔ supported check_f7b27afeea21_40 x :=
  supported_iff check_f7b27afeea21_40 x
example : tests check_f7b27afeea21_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7b27afeea21_44 : Rule := ⟨"f7b27afeea21_44", .criminal, "构成犯罪的"⟩
theorem rule_f7b27afeea21_44 (x : Evidence) :
    review check_f7b27afeea21_44 x = .criminal ↔ supported check_f7b27afeea21_44 x :=
  supported_iff check_f7b27afeea21_44 x
example : tests check_f7b27afeea21_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a5c9980dd4d_21 : Rule := ⟨"3a5c9980dd4d_21", .criminal, "构成犯罪的"⟩
theorem rule_3a5c9980dd4d_21 (x : Evidence) :
    review check_3a5c9980dd4d_21 x = .criminal ↔ supported check_3a5c9980dd4d_21 x :=
  supported_iff check_3a5c9980dd4d_21 x
example : tests check_3a5c9980dd4d_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a5c9980dd4d_22 : Rule := ⟨"3a5c9980dd4d_22", .criminal, "构成犯罪的"⟩
theorem rule_3a5c9980dd4d_22 (x : Evidence) :
    review check_3a5c9980dd4d_22 x = .criminal ↔ supported check_3a5c9980dd4d_22 x :=
  supported_iff check_3a5c9980dd4d_22 x
example : tests check_3a5c9980dd4d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d06e046d1dc_33 : Rule := ⟨"1d06e046d1dc_33", .criminal, "构成犯罪的"⟩
theorem rule_1d06e046d1dc_33 (x : Evidence) :
    review check_1d06e046d1dc_33 x = .criminal ↔ supported check_1d06e046d1dc_33 x :=
  supported_iff check_1d06e046d1dc_33 x
example : tests check_1d06e046d1dc_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f707828146f_29 : Rule := ⟨"3f707828146f_29", .criminal, "构成犯罪的"⟩
theorem rule_3f707828146f_29 (x : Evidence) :
    review check_3f707828146f_29 x = .criminal ↔ supported check_3f707828146f_29 x :=
  supported_iff check_3f707828146f_29 x
example : tests check_3f707828146f_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3f707828146f_30 : Rule := ⟨"3f707828146f_30", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3f707828146f_30 (x : Evidence) :
    review check_3f707828146f_30 x = .follow ↔ supported check_3f707828146f_30 x :=
  supported_iff check_3f707828146f_30 x
example : tests check_3f707828146f_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d654b16c1caf_43 : Rule := ⟨"d654b16c1caf_43", .criminal, "构成犯罪的"⟩
theorem rule_d654b16c1caf_43 (x : Evidence) :
    review check_d654b16c1caf_43 x = .criminal ↔ supported check_d654b16c1caf_43 x :=
  supported_iff check_d654b16c1caf_43 x
example : tests check_d654b16c1caf_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2465e5b3a339_33 : Rule := ⟨"2465e5b3a339_33", .criminal, "构成犯罪的"⟩
theorem rule_2465e5b3a339_33 (x : Evidence) :
    review check_2465e5b3a339_33 x = .criminal ↔ supported check_2465e5b3a339_33 x :=
  supported_iff check_2465e5b3a339_33 x
example : tests check_2465e5b3a339_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_1310e570443d_48 : Rule := ⟨"1310e570443d_48", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_1310e570443d_48 (x : Evidence) :
    review check_1310e570443d_48 x = .follow ↔ supported check_1310e570443d_48 x :=
  supported_iff check_1310e570443d_48 x
example : tests check_1310e570443d_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8f1a263e830b_37 : Rule := ⟨"8f1a263e830b_37", .criminal, "构成犯罪的"⟩
theorem rule_8f1a263e830b_37 (x : Evidence) :
    review check_8f1a263e830b_37 x = .criminal ↔ supported check_8f1a263e830b_37 x :=
  supported_iff check_8f1a263e830b_37 x
example : tests check_8f1a263e830b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
