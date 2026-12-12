import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f3af937d1a9_23 : Rule := ⟨"0f3af937d1a9_23", .criminal, "构成犯罪的"⟩
theorem rule_0f3af937d1a9_23 (x : Evidence) :
    review check_0f3af937d1a9_23 x = .criminal ↔ supported check_0f3af937d1a9_23 x :=
  supported_iff check_0f3af937d1a9_23 x
example : tests check_0f3af937d1a9_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第二十六条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_0562b9d3673a_26 : Rule := ⟨"0562b9d3673a_26", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_0562b9d3673a_26 (x : Evidence) :
    review check_0562b9d3673a_26 x = .follow ↔ supported check_0562b9d3673a_26 x :=
  supported_iff check_0562b9d3673a_26 x
example : tests check_0562b9d3673a_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0562b9d3673a_30 : Rule := ⟨"0562b9d3673a_30", .criminal, "构成犯罪的"⟩
theorem rule_0562b9d3673a_30 (x : Evidence) :
    review check_0562b9d3673a_30 x = .criminal ↔ supported check_0562b9d3673a_30 x :=
  supported_iff check_0562b9d3673a_30 x
example : tests check_0562b9d3673a_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_dca5e18cc380_26 : Rule := ⟨"dca5e18cc380_26", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_dca5e18cc380_26 (x : Evidence) :
    review check_dca5e18cc380_26 x = .follow ↔ supported check_dca5e18cc380_26 x :=
  supported_iff check_dca5e18cc380_26 x
example : tests check_dca5e18cc380_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dca5e18cc380_28 : Rule := ⟨"dca5e18cc380_28", .criminal, "构成犯罪的"⟩
theorem rule_dca5e18cc380_28 (x : Evidence) :
    review check_dca5e18cc380_28 x = .criminal ↔ supported check_dca5e18cc380_28 x :=
  supported_iff check_dca5e18cc380_28 x
example : tests check_dca5e18cc380_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第二十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e7fe43f9acce_27 : Rule := ⟨"e7fe43f9acce_27", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_e7fe43f9acce_27 (x : Evidence) :
    review check_e7fe43f9acce_27 x = .follow ↔ supported check_e7fe43f9acce_27 x :=
  supported_iff check_e7fe43f9acce_27 x
example : tests check_e7fe43f9acce_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7fe43f9acce_32 : Rule := ⟨"e7fe43f9acce_32", .criminal, "构成犯罪的"⟩
theorem rule_e7fe43f9acce_32 (x : Evidence) :
    review check_e7fe43f9acce_32 x = .criminal ↔ supported check_e7fe43f9acce_32 x :=
  supported_iff check_e7fe43f9acce_32 x
example : tests check_e7fe43f9acce_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7fe43f9acce_33 : Rule := ⟨"e7fe43f9acce_33", .criminal, "构成犯罪的"⟩
theorem rule_e7fe43f9acce_33 (x : Evidence) :
    review check_e7fe43f9acce_33 x = .criminal ↔ supported check_e7fe43f9acce_33 x :=
  supported_iff check_e7fe43f9acce_33 x
example : tests check_e7fe43f9acce_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第二十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_17f1a77338db_23 : Rule := ⟨"17f1a77338db_23", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_17f1a77338db_23 (x : Evidence) :
    review check_17f1a77338db_23 x = .follow ↔ supported check_17f1a77338db_23 x :=
  supported_iff check_17f1a77338db_23 x
example : tests check_17f1a77338db_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第二十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_ffc351d45fd7_24 : Rule := ⟨"ffc351d45fd7_24", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_ffc351d45fd7_24 (x : Evidence) :
    review check_ffc351d45fd7_24 x = .follow ↔ supported check_ffc351d45fd7_24 x :=
  supported_iff check_ffc351d45fd7_24 x
example : tests check_ffc351d45fd7_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第二十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d2570a9d85b9_24 : Rule := ⟨"d2570a9d85b9_24", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_d2570a9d85b9_24 (x : Evidence) :
    review check_d2570a9d85b9_24 x = .follow ↔ supported check_d2570a9d85b9_24 x :=
  supported_iff check_d2570a9d85b9_24 x
example : tests check_d2570a9d85b9_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文节选
第十五条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a9c585dd134f_15 : Rule := ⟨"a9c585dd134f_15", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_a9c585dd134f_15 (x : Evidence) :
    review check_a9c585dd134f_15 x = .follow ↔ supported check_a9c585dd134f_15 x :=
  supported_iff check_a9c585dd134f_15 x
example : tests check_a9c585dd134f_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9c585dd134f_16 : Rule := ⟨"a9c585dd134f_16", .criminal, "构成犯罪的"⟩
theorem rule_a9c585dd134f_16 (x : Evidence) :
    review check_a9c585dd134f_16 x = .criminal ↔ supported check_a9c585dd134f_16 x :=
  supported_iff check_a9c585dd134f_16 x
example : tests check_a9c585dd134f_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_52b903b3ab1c_9 : Rule := ⟨"52b903b3ab1c_9", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_52b903b3ab1c_9 (x : Evidence) :
    review check_52b903b3ab1c_9 x = .follow ↔ supported check_52b903b3ab1c_9 x :=
  supported_iff check_52b903b3ab1c_9 x
example : tests check_52b903b3ab1c_9 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52b903b3ab1c_20 : Rule := ⟨"52b903b3ab1c_20", .criminal, "构成犯罪的"⟩
theorem rule_52b903b3ab1c_20 (x : Evidence) :
    review check_52b903b3ab1c_20 x = .criminal ↔ supported check_52b903b3ab1c_20 x :=
  supported_iff check_52b903b3ab1c_20 x
example : tests check_52b903b3ab1c_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_52b903b3ab1c_21 : Rule := ⟨"52b903b3ab1c_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_52b903b3ab1c_21 (x : Evidence) :
    review check_52b903b3ab1c_21 x = .follow ↔ supported check_52b903b3ab1c_21 x :=
  supported_iff check_52b903b3ab1c_21 x
example : tests check_52b903b3ab1c_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_131dc940e8c6_37 : Rule := ⟨"131dc940e8c6_37", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_131dc940e8c6_37 (x : Evidence) :
    review check_131dc940e8c6_37 x = .follow ↔ supported check_131dc940e8c6_37 x :=
  supported_iff check_131dc940e8c6_37 x
example : tests check_131dc940e8c6_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_131dc940e8c6_41 : Rule := ⟨"131dc940e8c6_41", .criminal, "构成犯罪的"⟩
theorem rule_131dc940e8c6_41 (x : Evidence) :
    review check_131dc940e8c6_41 x = .criminal ↔ supported check_131dc940e8c6_41 x :=
  supported_iff check_131dc940e8c6_41 x
example : tests check_131dc940e8c6_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第十九条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_03a2da79ab3e_19 : Rule := ⟨"03a2da79ab3e_19", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_03a2da79ab3e_19 (x : Evidence) :
    review check_03a2da79ab3e_19 x = .follow ↔ supported check_03a2da79ab3e_19 x :=
  supported_iff check_03a2da79ab3e_19 x
example : tests check_03a2da79ab3e_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03a2da79ab3e_21 : Rule := ⟨"03a2da79ab3e_21", .criminal, "构成犯罪的"⟩
theorem rule_03a2da79ab3e_21 (x : Evidence) :
    review check_03a2da79ab3e_21 x = .criminal ↔ supported check_03a2da79ab3e_21 x :=
  supported_iff check_03a2da79ab3e_21 x
example : tests check_03a2da79ab3e_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
