import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1c557807f48_17 : Rule := ⟨"e1c557807f48_17", .criminal, "构成犯罪的"⟩
theorem rule_e1c557807f48_17 (x : Evidence) :
    review check_e1c557807f48_17 x = .criminal ↔ supported check_e1c557807f48_17 x :=
  supported_iff check_e1c557807f48_17 x
example : tests check_e1c557807f48_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十五条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_328fb01f80c8_25 : Rule := ⟨"328fb01f80c8_25", .statutes, "法律另有规定的"⟩
theorem rule_328fb01f80c8_25 (x : Evidence) :
    review check_328fb01f80c8_25 x = .follow ↔ supported check_328fb01f80c8_25 x :=
  supported_iff check_328fb01f80c8_25 x
example : tests check_328fb01f80c8_25 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ac784f9fbd1_20 : Rule := ⟨"1ac784f9fbd1_20", .criminal, "构成犯罪的"⟩
theorem rule_1ac784f9fbd1_20 (x : Evidence) :
    review check_1ac784f9fbd1_20 x = .criminal ↔ supported check_1ac784f9fbd1_20 x :=
  supported_iff check_1ac784f9fbd1_20 x
example : tests check_1ac784f9fbd1_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59c390957df4_28 : Rule := ⟨"59c390957df4_28", .criminal, "构成犯罪的"⟩
theorem rule_59c390957df4_28 (x : Evidence) :
    review check_59c390957df4_28 x = .criminal ↔ supported check_59c390957df4_28 x :=
  supported_iff check_59c390957df4_28 x
example : tests check_59c390957df4_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_59c390957df4_29 : Rule := ⟨"59c390957df4_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_59c390957df4_29 (x : Evidence) :
    review check_59c390957df4_29 x = .follow ↔ supported check_59c390957df4_29 x :=
  supported_iff check_59c390957df4_29 x
example : tests check_59c390957df4_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_07db8bafcc31_45 : Rule := ⟨"07db8bafcc31_45", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_07db8bafcc31_45 (x : Evidence) :
    review check_07db8bafcc31_45 x = .follow ↔ supported check_07db8bafcc31_45 x :=
  supported_iff check_07db8bafcc31_45 x
example : tests check_07db8bafcc31_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9043f43d9c55_25 : Rule := ⟨"9043f43d9c55_25", .criminal, "构成犯罪的"⟩
theorem rule_9043f43d9c55_25 (x : Evidence) :
    review check_9043f43d9c55_25 x = .criminal ↔ supported check_9043f43d9c55_25 x :=
  supported_iff check_9043f43d9c55_25 x
example : tests check_9043f43d9c55_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9043f43d9c55_27 : Rule := ⟨"9043f43d9c55_27", .criminal, "构成犯罪的"⟩
theorem rule_9043f43d9c55_27 (x : Evidence) :
    review check_9043f43d9c55_27 x = .criminal ↔ supported check_9043f43d9c55_27 x :=
  supported_iff check_9043f43d9c55_27 x
example : tests check_9043f43d9c55_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c355f97f29f_32 : Rule := ⟨"6c355f97f29f_32", .criminal, "构成犯罪的"⟩
theorem rule_6c355f97f29f_32 (x : Evidence) :
    review check_6c355f97f29f_32 x = .criminal ↔ supported check_6c355f97f29f_32 x :=
  supported_iff check_6c355f97f29f_32 x
example : tests check_6c355f97f29f_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6c355f97f29f_33 : Rule := ⟨"6c355f97f29f_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6c355f97f29f_33 (x : Evidence) :
    review check_6c355f97f29f_33 x = .follow ↔ supported check_6c355f97f29f_33 x :=
  supported_iff check_6c355f97f29f_33 x
example : tests check_6c355f97f29f_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_ce3e65f7da7d_15 : Rule := ⟨"ce3e65f7da7d_15", .regulations, "法律、法规另有规定的"⟩
theorem rule_ce3e65f7da7d_15 (x : Evidence) :
    review check_ce3e65f7da7d_15 x = .follow ↔ supported check_ce3e65f7da7d_15 x :=
  supported_iff check_ce3e65f7da7d_15 x
example : tests check_ce3e65f7da7d_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce3e65f7da7d_33 : Rule := ⟨"ce3e65f7da7d_33", .criminal, "构成犯罪的"⟩
theorem rule_ce3e65f7da7d_33 (x : Evidence) :
    review check_ce3e65f7da7d_33 x = .criminal ↔ supported check_ce3e65f7da7d_33 x :=
  supported_iff check_ce3e65f7da7d_33 x
example : tests check_ce3e65f7da7d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78121957ff9c_35 : Rule := ⟨"78121957ff9c_35", .criminal, "构成犯罪的"⟩
theorem rule_78121957ff9c_35 (x : Evidence) :
    review check_78121957ff9c_35 x = .criminal ↔ supported check_78121957ff9c_35 x :=
  supported_iff check_78121957ff9c_35 x
example : tests check_78121957ff9c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78121957ff9c_36 : Rule := ⟨"78121957ff9c_36", .criminal, "构成犯罪的"⟩
theorem rule_78121957ff9c_36 (x : Evidence) :
    review check_78121957ff9c_36 x = .criminal ↔ supported check_78121957ff9c_36 x :=
  supported_iff check_78121957ff9c_36 x
example : tests check_78121957ff9c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_78121957ff9c_37 : Rule := ⟨"78121957ff9c_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_78121957ff9c_37 (x : Evidence) :
    review check_78121957ff9c_37 x = .follow ↔ supported check_78121957ff9c_37 x :=
  supported_iff check_78121957ff9c_37 x
example : tests check_78121957ff9c_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_52f23aa4c87d_11 : Rule := ⟨"52f23aa4c87d_11", .regulations, "法律、法规另有规定的"⟩
theorem rule_52f23aa4c87d_11 (x : Evidence) :
    review check_52f23aa4c87d_11 x = .follow ↔ supported check_52f23aa4c87d_11 x :=
  supported_iff check_52f23aa4c87d_11 x
example : tests check_52f23aa4c87d_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62594e7cd1ca_38 : Rule := ⟨"62594e7cd1ca_38", .criminal, "构成犯罪的"⟩
theorem rule_62594e7cd1ca_38 (x : Evidence) :
    review check_62594e7cd1ca_38 x = .criminal ↔ supported check_62594e7cd1ca_38 x :=
  supported_iff check_62594e7cd1ca_38 x
example : tests check_62594e7cd1ca_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9f6a70c9f2_10 : Rule := ⟨"8c9f6a70c9f2_10", .criminal, "构成犯罪的"⟩
theorem rule_8c9f6a70c9f2_10 (x : Evidence) :
    review check_8c9f6a70c9f2_10 x = .criminal ↔ supported check_8c9f6a70c9f2_10 x :=
  supported_iff check_8c9f6a70c9f2_10 x
example : tests check_8c9f6a70c9f2_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_108a9d5d5014_34 : Rule := ⟨"108a9d5d5014_34", .criminal, "构成犯罪的"⟩
theorem rule_108a9d5d5014_34 (x : Evidence) :
    review check_108a9d5d5014_34 x = .criminal ↔ supported check_108a9d5d5014_34 x :=
  supported_iff check_108a9d5d5014_34 x
example : tests check_108a9d5d5014_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3915041743a0_34 : Rule := ⟨"3915041743a0_34", .criminal, "构成犯罪的"⟩
theorem rule_3915041743a0_34 (x : Evidence) :
    review check_3915041743a0_34 x = .criminal ↔ supported check_3915041743a0_34 x :=
  supported_iff check_3915041743a0_34 x
example : tests check_3915041743a0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_946d9b13395d_29 : Rule := ⟨"946d9b13395d_29", .criminal, "构成犯罪的"⟩
theorem rule_946d9b13395d_29 (x : Evidence) :
    review check_946d9b13395d_29 x = .criminal ↔ supported check_946d9b13395d_29 x :=
  supported_iff check_946d9b13395d_29 x
example : tests check_946d9b13395d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_a2f3a4273e43_31 : Rule := ⟨"a2f3a4273e43_31", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a2f3a4273e43_31 (x : Evidence) :
    review check_a2f3a4273e43_31 x = .follow ↔ supported check_a2f3a4273e43_31 x :=
  supported_iff check_a2f3a4273e43_31 x
example : tests check_a2f3a4273e43_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8331c10064b1_34 : Rule := ⟨"8331c10064b1_34", .criminal, "构成犯罪的"⟩
theorem rule_8331c10064b1_34 (x : Evidence) :
    review check_8331c10064b1_34 x = .criminal ↔ supported check_8331c10064b1_34 x :=
  supported_iff check_8331c10064b1_34 x
example : tests check_8331c10064b1_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_8331c10064b1_36 : Rule := ⟨"8331c10064b1_36", .regulations, "法律、法规另有规定的"⟩
theorem rule_8331c10064b1_36 (x : Evidence) :
    review check_8331c10064b1_36 x = .follow ↔ supported check_8331c10064b1_36 x :=
  supported_iff check_8331c10064b1_36 x
example : tests check_8331c10064b1_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8331c10064b1_37 : Rule := ⟨"8331c10064b1_37", .criminal, "构成犯罪的"⟩
theorem rule_8331c10064b1_37 (x : Evidence) :
    review check_8331c10064b1_37 x = .criminal ↔ supported check_8331c10064b1_37 x :=
  supported_iff check_8331c10064b1_37 x
example : tests check_8331c10064b1_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7d4b1485ddf_28 : Rule := ⟨"f7d4b1485ddf_28", .criminal, "构成犯罪的"⟩
theorem rule_f7d4b1485ddf_28 (x : Evidence) :
    review check_f7d4b1485ddf_28 x = .criminal ↔ supported check_f7d4b1485ddf_28 x :=
  supported_iff check_f7d4b1485ddf_28 x
example : tests check_f7d4b1485ddf_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f7d4b1485ddf_29 : Rule := ⟨"f7d4b1485ddf_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f7d4b1485ddf_29 (x : Evidence) :
    review check_f7d4b1485ddf_29 x = .follow ↔ supported check_f7d4b1485ddf_29 x :=
  supported_iff check_f7d4b1485ddf_29 x
example : tests check_f7d4b1485ddf_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7faa80535d7c_25 : Rule := ⟨"7faa80535d7c_25", .criminal, "构成犯罪的"⟩
theorem rule_7faa80535d7c_25 (x : Evidence) :
    review check_7faa80535d7c_25 x = .criminal ↔ supported check_7faa80535d7c_25 x :=
  supported_iff check_7faa80535d7c_25 x
example : tests check_7faa80535d7c_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27fbc8545fb0_24 : Rule := ⟨"27fbc8545fb0_24", .criminal, "构成犯罪的"⟩
theorem rule_27fbc8545fb0_24 (x : Evidence) :
    review check_27fbc8545fb0_24 x = .criminal ↔ supported check_27fbc8545fb0_24 x :=
  supported_iff check_27fbc8545fb0_24 x
example : tests check_27fbc8545fb0_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十五条（节选）　违反本规定规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_27fbc8545fb0_25 : Rule := ⟨"27fbc8545fb0_25", .regulations, "违反本规定规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_27fbc8545fb0_25 (x : Evidence) :
    review check_27fbc8545fb0_25 x = .follow ↔ supported check_27fbc8545fb0_25 x :=
  supported_iff check_27fbc8545fb0_25 x
example : tests check_27fbc8545fb0_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee3e9f77467a_41 : Rule := ⟨"ee3e9f77467a_41", .criminal, "构成犯罪的"⟩
theorem rule_ee3e9f77467a_41 (x : Evidence) :
    review check_ee3e9f77467a_41 x = .criminal ↔ supported check_ee3e9f77467a_41 x :=
  supported_iff check_ee3e9f77467a_41 x
example : tests check_ee3e9f77467a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ee3e9f77467a_42 : Rule := ⟨"ee3e9f77467a_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ee3e9f77467a_42 (x : Evidence) :
    review check_ee3e9f77467a_42 x = .follow ↔ supported check_ee3e9f77467a_42 x :=
  supported_iff check_ee3e9f77467a_42 x
example : tests check_ee3e9f77467a_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
原文节选
第十八条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6401aaf6b1db_18 : Rule := ⟨"6401aaf6b1db_18", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6401aaf6b1db_18 (x : Evidence) :
    review check_6401aaf6b1db_18 x = .follow ↔ supported check_6401aaf6b1db_18 x :=
  supported_iff check_6401aaf6b1db_18 x
example : tests check_6401aaf6b1db_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0af7a851c4f7_29 : Rule := ⟨"0af7a851c4f7_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0af7a851c4f7_29 (x : Evidence) :
    review check_0af7a851c4f7_29 x = .follow ↔ supported check_0af7a851c4f7_29 x :=
  supported_iff check_0af7a851c4f7_29 x
example : tests check_0af7a851c4f7_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36bb9d6bc32e_28 : Rule := ⟨"36bb9d6bc32e_28", .criminal, "构成犯罪的"⟩
theorem rule_36bb9d6bc32e_28 (x : Evidence) :
    review check_36bb9d6bc32e_28 x = .criminal ↔ supported check_36bb9d6bc32e_28 x :=
  supported_iff check_36bb9d6bc32e_28 x
example : tests check_36bb9d6bc32e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第二十九条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_36bb9d6bc32e_29 : Rule := ⟨"36bb9d6bc32e_29", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_36bb9d6bc32e_29 (x : Evidence) :
    review check_36bb9d6bc32e_29 x = .follow ↔ supported check_36bb9d6bc32e_29 x :=
  supported_iff check_36bb9d6bc32e_29 x
example : tests check_36bb9d6bc32e_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b54be59c4c1_24 : Rule := ⟨"3b54be59c4c1_24", .criminal, "构成犯罪的"⟩
theorem rule_3b54be59c4c1_24 (x : Evidence) :
    review check_3b54be59c4c1_24 x = .criminal ↔ supported check_3b54be59c4c1_24 x :=
  supported_iff check_3b54be59c4c1_24 x
example : tests check_3b54be59c4c1_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
