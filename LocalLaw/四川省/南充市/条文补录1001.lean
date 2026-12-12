import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca9bca9bef45_30 : Rule := ⟨"ca9bca9bef45_30", .criminal, "构成犯罪的"⟩
theorem rule_ca9bca9bef45_30 (x : Evidence) :
    review check_ca9bca9bef45_30 x = .criminal ↔ supported check_ca9bca9bef45_30 x :=
  supported_iff check_ca9bca9bef45_30 x
example : tests check_ca9bca9bef45_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b4f180cab7f_37 : Rule := ⟨"4b4f180cab7f_37", .criminal, "构成犯罪的"⟩
theorem rule_4b4f180cab7f_37 (x : Evidence) :
    review check_4b4f180cab7f_37 x = .criminal ↔ supported check_4b4f180cab7f_37 x :=
  supported_iff check_4b4f180cab7f_37 x
example : tests check_4b4f180cab7f_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76e0923632b9_34 : Rule := ⟨"76e0923632b9_34", .criminal, "构成犯罪的"⟩
theorem rule_76e0923632b9_34 (x : Evidence) :
    review check_76e0923632b9_34 x = .criminal ↔ supported check_76e0923632b9_34 x :=
  supported_iff check_76e0923632b9_34 x
example : tests check_76e0923632b9_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_76e0923632b9_35 : Rule := ⟨"76e0923632b9_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_76e0923632b9_35 (x : Evidence) :
    review check_76e0923632b9_35 x = .follow ↔ supported check_76e0923632b9_35 x :=
  supported_iff check_76e0923632b9_35 x
example : tests check_76e0923632b9_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cff42ec3936d_56 : Rule := ⟨"cff42ec3936d_56", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cff42ec3936d_56 (x : Evidence) :
    review check_cff42ec3936d_56 x = .follow ↔ supported check_cff42ec3936d_56 x :=
  supported_iff check_cff42ec3936d_56 x
example : tests check_cff42ec3936d_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cff42ec3936d_62 : Rule := ⟨"cff42ec3936d_62", .criminal, "构成犯罪的"⟩
theorem rule_cff42ec3936d_62 (x : Evidence) :
    review check_cff42ec3936d_62 x = .criminal ↔ supported check_cff42ec3936d_62 x :=
  supported_iff check_cff42ec3936d_62 x
example : tests check_cff42ec3936d_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6e3f3fc1d996_35 : Rule := ⟨"6e3f3fc1d996_35", .criminal, "构成犯罪的"⟩
theorem rule_6e3f3fc1d996_35 (x : Evidence) :
    review check_6e3f3fc1d996_35 x = .criminal ↔ supported check_6e3f3fc1d996_35 x :=
  supported_iff check_6e3f3fc1d996_35 x
example : tests check_6e3f3fc1d996_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_421bb1e539e8_49 : Rule := ⟨"421bb1e539e8_49", .criminal, "构成犯罪的"⟩
theorem rule_421bb1e539e8_49 (x : Evidence) :
    review check_421bb1e539e8_49 x = .criminal ↔ supported check_421bb1e539e8_49 x :=
  supported_iff check_421bb1e539e8_49 x
example : tests check_421bb1e539e8_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_421bb1e539e8_50 : Rule := ⟨"421bb1e539e8_50", .criminal, "构成犯罪的"⟩
theorem rule_421bb1e539e8_50 (x : Evidence) :
    review check_421bb1e539e8_50 x = .criminal ↔ supported check_421bb1e539e8_50 x :=
  supported_iff check_421bb1e539e8_50 x
example : tests check_421bb1e539e8_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_421bb1e539e8_51 : Rule := ⟨"421bb1e539e8_51", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_421bb1e539e8_51 (x : Evidence) :
    review check_421bb1e539e8_51 x = .follow ↔ supported check_421bb1e539e8_51 x :=
  supported_iff check_421bb1e539e8_51 x
example : tests check_421bb1e539e8_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8d200477b451_36 : Rule := ⟨"8d200477b451_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8d200477b451_36 (x : Evidence) :
    review check_8d200477b451_36 x = .follow ↔ supported check_8d200477b451_36 x :=
  supported_iff check_8d200477b451_36 x
example : tests check_8d200477b451_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2e0867b974c7_24 : Rule := ⟨"2e0867b974c7_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2e0867b974c7_24 (x : Evidence) :
    review check_2e0867b974c7_24 x = .follow ↔ supported check_2e0867b974c7_24 x :=
  supported_iff check_2e0867b974c7_24 x
example : tests check_2e0867b974c7_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e0867b974c7_25 : Rule := ⟨"2e0867b974c7_25", .criminal, "构成犯罪的"⟩
theorem rule_2e0867b974c7_25 (x : Evidence) :
    review check_2e0867b974c7_25 x = .criminal ↔ supported check_2e0867b974c7_25 x :=
  supported_iff check_2e0867b974c7_25 x
example : tests check_2e0867b974c7_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc50e20508c1_40 : Rule := ⟨"fc50e20508c1_40", .criminal, "构成犯罪的"⟩
theorem rule_fc50e20508c1_40 (x : Evidence) :
    review check_fc50e20508c1_40 x = .criminal ↔ supported check_fc50e20508c1_40 x :=
  supported_iff check_fc50e20508c1_40 x
example : tests check_fc50e20508c1_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc50e20508c1_41 : Rule := ⟨"fc50e20508c1_41", .criminal, "构成犯罪的"⟩
theorem rule_fc50e20508c1_41 (x : Evidence) :
    review check_fc50e20508c1_41 x = .criminal ↔ supported check_fc50e20508c1_41 x :=
  supported_iff check_fc50e20508c1_41 x
example : tests check_fc50e20508c1_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
