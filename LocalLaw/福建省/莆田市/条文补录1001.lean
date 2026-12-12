import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ead69f0e87cd_23 : Rule := ⟨"ead69f0e87cd_23", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ead69f0e87cd_23 (x : Evidence) :
    review check_ead69f0e87cd_23 x = .follow ↔ supported check_ead69f0e87cd_23 x :=
  supported_iff check_ead69f0e87cd_23 x
example : tests check_ead69f0e87cd_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_13d559671429_29 : Rule := ⟨"13d559671429_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_13d559671429_29 (x : Evidence) :
    review check_13d559671429_29 x = .follow ↔ supported check_13d559671429_29 x :=
  supported_iff check_13d559671429_29 x
example : tests check_13d559671429_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13d559671429_31 : Rule := ⟨"13d559671429_31", .criminal, "构成犯罪的"⟩
theorem rule_13d559671429_31 (x : Evidence) :
    review check_13d559671429_31 x = .criminal ↔ supported check_13d559671429_31 x :=
  supported_iff check_13d559671429_31 x
example : tests check_13d559671429_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eed03bb2e2ef_42 : Rule := ⟨"eed03bb2e2ef_42", .criminal, "构成犯罪的"⟩
theorem rule_eed03bb2e2ef_42 (x : Evidence) :
    review check_eed03bb2e2ef_42 x = .criminal ↔ supported check_eed03bb2e2ef_42 x :=
  supported_iff check_eed03bb2e2ef_42 x
example : tests check_eed03bb2e2ef_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eed03bb2e2ef_43 : Rule := ⟨"eed03bb2e2ef_43", .criminal, "构成犯罪的"⟩
theorem rule_eed03bb2e2ef_43 (x : Evidence) :
    review check_eed03bb2e2ef_43 x = .criminal ↔ supported check_eed03bb2e2ef_43 x :=
  supported_iff check_eed03bb2e2ef_43 x
example : tests check_eed03bb2e2ef_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_af721c0a1854_19 : Rule := ⟨"af721c0a1854_19", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_af721c0a1854_19 (x : Evidence) :
    review check_af721c0a1854_19 x = .follow ↔ supported check_af721c0a1854_19 x :=
  supported_iff check_af721c0a1854_19 x
example : tests check_af721c0a1854_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af721c0a1854_20 : Rule := ⟨"af721c0a1854_20", .criminal, "构成犯罪的"⟩
theorem rule_af721c0a1854_20 (x : Evidence) :
    review check_af721c0a1854_20 x = .criminal ↔ supported check_af721c0a1854_20 x :=
  supported_iff check_af721c0a1854_20 x
example : tests check_af721c0a1854_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_11ff289ebeb2_28 : Rule := ⟨"11ff289ebeb2_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_11ff289ebeb2_28 (x : Evidence) :
    review check_11ff289ebeb2_28 x = .follow ↔ supported check_11ff289ebeb2_28 x :=
  supported_iff check_11ff289ebeb2_28 x
example : tests check_11ff289ebeb2_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f705b891eeef_30 : Rule := ⟨"f705b891eeef_30", .criminal, "构成犯罪的"⟩
theorem rule_f705b891eeef_30 (x : Evidence) :
    review check_f705b891eeef_30 x = .criminal ↔ supported check_f705b891eeef_30 x :=
  supported_iff check_f705b891eeef_30 x
example : tests check_f705b891eeef_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f705b891eeef_31 : Rule := ⟨"f705b891eeef_31", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_f705b891eeef_31 (x : Evidence) :
    review check_f705b891eeef_31 x = .follow ↔ supported check_f705b891eeef_31 x :=
  supported_iff check_f705b891eeef_31 x
example : tests check_f705b891eeef_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d4e72af1d765_25 : Rule := ⟨"d4e72af1d765_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d4e72af1d765_25 (x : Evidence) :
    review check_d4e72af1d765_25 x = .follow ↔ supported check_d4e72af1d765_25 x :=
  supported_iff check_d4e72af1d765_25 x
example : tests check_d4e72af1d765_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cbbd90c03a4a_41 : Rule := ⟨"cbbd90c03a4a_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cbbd90c03a4a_41 (x : Evidence) :
    review check_cbbd90c03a4a_41 x = .follow ↔ supported check_cbbd90c03a4a_41 x :=
  supported_iff check_cbbd90c03a4a_41 x
example : tests check_cbbd90c03a4a_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e0ba4add2a02_44 : Rule := ⟨"e0ba4add2a02_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e0ba4add2a02_44 (x : Evidence) :
    review check_e0ba4add2a02_44 x = .follow ↔ supported check_e0ba4add2a02_44 x :=
  supported_iff check_e0ba4add2a02_44 x
example : tests check_e0ba4add2a02_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0ba4add2a02_50 : Rule := ⟨"e0ba4add2a02_50", .criminal, "构成犯罪的"⟩
theorem rule_e0ba4add2a02_50 (x : Evidence) :
    review check_e0ba4add2a02_50 x = .criminal ↔ supported check_e0ba4add2a02_50 x :=
  supported_iff check_e0ba4add2a02_50 x
example : tests check_e0ba4add2a02_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_684a47b083b5_34 : Rule := ⟨"684a47b083b5_34", .criminal, "构成犯罪的"⟩
theorem rule_684a47b083b5_34 (x : Evidence) :
    review check_684a47b083b5_34 x = .criminal ↔ supported check_684a47b083b5_34 x :=
  supported_iff check_684a47b083b5_34 x
example : tests check_684a47b083b5_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_684a47b083b5_35 : Rule := ⟨"684a47b083b5_35", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_684a47b083b5_35 (x : Evidence) :
    review check_684a47b083b5_35 x = .follow ↔ supported check_684a47b083b5_35 x :=
  supported_iff check_684a47b083b5_35 x
example : tests check_684a47b083b5_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已经有法律责任规定的，从其规定。
法律法规转致
-/
def check_17ec0f94fb37_18 : Rule := ⟨"17ec0f94fb37_18", .regulations, "违反本条例规定的行为，法律、法规已经有法律责任规定的"⟩
theorem rule_17ec0f94fb37_18 (x : Evidence) :
    review check_17ec0f94fb37_18 x = .follow ↔ supported check_17ec0f94fb37_18 x :=
  supported_iff check_17ec0f94fb37_18 x
example : tests check_17ec0f94fb37_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
