import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_75ab04cb9e41_35 : Rule := ⟨"75ab04cb9e41_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_75ab04cb9e41_35 (x : Evidence) :
    review check_75ab04cb9e41_35 x = .follow ↔ supported check_75ab04cb9e41_35 x :=
  supported_iff check_75ab04cb9e41_35 x
example : tests check_75ab04cb9e41_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d593e3ad18e_53 : Rule := ⟨"3d593e3ad18e_53", .criminal, "构成犯罪的"⟩
theorem rule_3d593e3ad18e_53 (x : Evidence) :
    review check_3d593e3ad18e_53 x = .criminal ↔ supported check_3d593e3ad18e_53 x :=
  supported_iff check_3d593e3ad18e_53 x
example : tests check_3d593e3ad18e_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e94d9ca5beb4_63 : Rule := ⟨"e94d9ca5beb4_63", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e94d9ca5beb4_63 (x : Evidence) :
    review check_e94d9ca5beb4_63 x = .follow ↔ supported check_e94d9ca5beb4_63 x :=
  supported_iff check_e94d9ca5beb4_63 x
example : tests check_e94d9ca5beb4_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ab7482024a3_44 : Rule := ⟨"5ab7482024a3_44", .criminal, "构成犯罪的"⟩
theorem rule_5ab7482024a3_44 (x : Evidence) :
    review check_5ab7482024a3_44 x = .criminal ↔ supported check_5ab7482024a3_44 x :=
  supported_iff check_5ab7482024a3_44 x
example : tests check_5ab7482024a3_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_97d3876da6a5_57 : Rule := ⟨"97d3876da6a5_57", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_97d3876da6a5_57 (x : Evidence) :
    review check_97d3876da6a5_57 x = .follow ↔ supported check_97d3876da6a5_57 x :=
  supported_iff check_97d3876da6a5_57 x
example : tests check_97d3876da6a5_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97d3876da6a5_65 : Rule := ⟨"97d3876da6a5_65", .criminal, "构成犯罪的"⟩
theorem rule_97d3876da6a5_65 (x : Evidence) :
    review check_97d3876da6a5_65 x = .criminal ↔ supported check_97d3876da6a5_65 x :=
  supported_iff check_97d3876da6a5_65 x
example : tests check_97d3876da6a5_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_35ace803d647_28 : Rule := ⟨"35ace803d647_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_35ace803d647_28 (x : Evidence) :
    review check_35ace803d647_28 x = .follow ↔ supported check_35ace803d647_28 x :=
  supported_iff check_35ace803d647_28 x
example : tests check_35ace803d647_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35ace803d647_32 : Rule := ⟨"35ace803d647_32", .criminal, "构成犯罪的"⟩
theorem rule_35ace803d647_32 (x : Evidence) :
    review check_35ace803d647_32 x = .criminal ↔ supported check_35ace803d647_32 x :=
  supported_iff check_35ace803d647_32 x
example : tests check_35ace803d647_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第七十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f8d46ccd85fa_74 : Rule := ⟨"f8d46ccd85fa_74", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f8d46ccd85fa_74 (x : Evidence) :
    review check_f8d46ccd85fa_74 x = .follow ↔ supported check_f8d46ccd85fa_74 x :=
  supported_iff check_f8d46ccd85fa_74 x
example : tests check_f8d46ccd85fa_74 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_004236776583_45 : Rule := ⟨"004236776583_45", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_004236776583_45 (x : Evidence) :
    review check_004236776583_45 x = .follow ↔ supported check_004236776583_45 x :=
  supported_iff check_004236776583_45 x
example : tests check_004236776583_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1b8df62c3d2f_31 : Rule := ⟨"1b8df62c3d2f_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1b8df62c3d2f_31 (x : Evidence) :
    review check_1b8df62c3d2f_31 x = .follow ↔ supported check_1b8df62c3d2f_31 x :=
  supported_iff check_1b8df62c3d2f_31 x
example : tests check_1b8df62c3d2f_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
