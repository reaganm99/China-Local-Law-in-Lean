import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a2992bc77491_32 : Rule := ⟨"a2992bc77491_32", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a2992bc77491_32 (x : Evidence) :
    review check_a2992bc77491_32 x = .follow ↔ supported check_a2992bc77491_32 x :=
  supported_iff check_a2992bc77491_32 x
example : tests check_a2992bc77491_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ec73b1adfc24_31 : Rule := ⟨"ec73b1adfc24_31", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_ec73b1adfc24_31 (x : Evidence) :
    review check_ec73b1adfc24_31 x = .follow ↔ supported check_ec73b1adfc24_31 x :=
  supported_iff check_ec73b1adfc24_31 x
example : tests check_ec73b1adfc24_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_00e1b4ab477f_27 : Rule := ⟨"00e1b4ab477f_27", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_00e1b4ab477f_27 (x : Evidence) :
    review check_00e1b4ab477f_27 x = .follow ↔ supported check_00e1b4ab477f_27 x :=
  supported_iff check_00e1b4ab477f_27 x
example : tests check_00e1b4ab477f_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_16409ff17925_24 : Rule := ⟨"16409ff17925_24", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_16409ff17925_24 (x : Evidence) :
    review check_16409ff17925_24 x = .follow ↔ supported check_16409ff17925_24 x :=
  supported_iff check_16409ff17925_24 x
example : tests check_16409ff17925_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第五十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_2022ca70e534_53 : Rule := ⟨"2022ca70e534_53", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_2022ca70e534_53 (x : Evidence) :
    review check_2022ca70e534_53 x = .follow ↔ supported check_2022ca70e534_53 x :=
  supported_iff check_2022ca70e534_53 x
example : tests check_2022ca70e534_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_04dc8b47d38f_26 : Rule := ⟨"04dc8b47d38f_26", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_04dc8b47d38f_26 (x : Evidence) :
    review check_04dc8b47d38f_26 x = .follow ↔ supported check_04dc8b47d38f_26 x :=
  supported_iff check_04dc8b47d38f_26 x
example : tests check_04dc8b47d38f_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5ffff0f50957_38 : Rule := ⟨"5ffff0f50957_38", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5ffff0f50957_38 (x : Evidence) :
    review check_5ffff0f50957_38 x = .follow ↔ supported check_5ffff0f50957_38 x :=
  supported_iff check_5ffff0f50957_38 x
example : tests check_5ffff0f50957_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8818c79ee13a_35 : Rule := ⟨"8818c79ee13a_35", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8818c79ee13a_35 (x : Evidence) :
    review check_8818c79ee13a_35 x = .follow ↔ supported check_8818c79ee13a_35 x :=
  supported_iff check_8818c79ee13a_35 x
example : tests check_8818c79ee13a_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4000e221409e_43 : Rule := ⟨"4000e221409e_43", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_4000e221409e_43 (x : Evidence) :
    review check_4000e221409e_43 x = .follow ↔ supported check_4000e221409e_43 x :=
  supported_iff check_4000e221409e_43 x
example : tests check_4000e221409e_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fa3347508eea_31 : Rule := ⟨"fa3347508eea_31", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_fa3347508eea_31 (x : Evidence) :
    review check_fa3347508eea_31 x = .follow ↔ supported check_fa3347508eea_31 x :=
  supported_iff check_fa3347508eea_31 x
example : tests check_fa3347508eea_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_b1a783e046e3_40 : Rule := ⟨"b1a783e046e3_40", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_b1a783e046e3_40 (x : Evidence) :
    review check_b1a783e046e3_40 x = .follow ↔ supported check_b1a783e046e3_40 x :=
  supported_iff check_b1a783e046e3_40 x
example : tests check_b1a783e046e3_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8682d7e20e7c_43 : Rule := ⟨"8682d7e20e7c_43", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8682d7e20e7c_43 (x : Evidence) :
    review check_8682d7e20e7c_43 x = .follow ↔ supported check_8682d7e20e7c_43 x :=
  supported_iff check_8682d7e20e7c_43 x
example : tests check_8682d7e20e7c_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_3ce9f09745cc_40 : Rule := ⟨"3ce9f09745cc_40", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_3ce9f09745cc_40 (x : Evidence) :
    review check_3ce9f09745cc_40 x = .follow ↔ supported check_3ce9f09745cc_40 x :=
  supported_iff check_3ce9f09745cc_40 x
example : tests check_3ce9f09745cc_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e99eeb57e1a8_27 : Rule := ⟨"e99eeb57e1a8_27", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e99eeb57e1a8_27 (x : Evidence) :
    review check_e99eeb57e1a8_27 x = .follow ↔ supported check_e99eeb57e1a8_27 x :=
  supported_iff check_e99eeb57e1a8_27 x
example : tests check_e99eeb57e1a8_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_cf28c853c3ef_33 : Rule := ⟨"cf28c853c3ef_33", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_cf28c853c3ef_33 (x : Evidence) :
    review check_cf28c853c3ef_33 x = .follow ↔ supported check_cf28c853c3ef_33 x :=
  supported_iff check_cf28c853c3ef_33 x
example : tests check_cf28c853c3ef_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_b7b60aeb3e06_22 : Rule := ⟨"b7b60aeb3e06_22", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_b7b60aeb3e06_22 (x : Evidence) :
    review check_b7b60aeb3e06_22 x = .follow ↔ supported check_b7b60aeb3e06_22 x :=
  supported_iff check_b7b60aeb3e06_22 x
example : tests check_b7b60aeb3e06_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
