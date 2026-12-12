import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d395759dc42_33 : Rule := ⟨"1d395759dc42_33", .criminal, "构成犯罪的"⟩
theorem rule_1d395759dc42_33 (x : Evidence) :
    review check_1d395759dc42_33 x = .criminal ↔ supported check_1d395759dc42_33 x :=
  supported_iff check_1d395759dc42_33 x
example : tests check_1d395759dc42_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d395759dc42_34 : Rule := ⟨"1d395759dc42_34", .criminal, "构成犯罪的"⟩
theorem rule_1d395759dc42_34 (x : Evidence) :
    review check_1d395759dc42_34 x = .criminal ↔ supported check_1d395759dc42_34 x :=
  supported_iff check_1d395759dc42_34 x
example : tests check_1d395759dc42_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d2cb3a6c9dc7_50 : Rule := ⟨"d2cb3a6c9dc7_50", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_d2cb3a6c9dc7_50 (x : Evidence) :
    review check_d2cb3a6c9dc7_50 x = .follow ↔ supported check_d2cb3a6c9dc7_50 x :=
  supported_iff check_d2cb3a6c9dc7_50 x
example : tests check_d2cb3a6c9dc7_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78057e6cea68_35 : Rule := ⟨"78057e6cea68_35", .criminal, "构成犯罪的"⟩
theorem rule_78057e6cea68_35 (x : Evidence) :
    review check_78057e6cea68_35 x = .criminal ↔ supported check_78057e6cea68_35 x :=
  supported_iff check_78057e6cea68_35 x
example : tests check_78057e6cea68_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第三十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_78057e6cea68_36 : Rule := ⟨"78057e6cea68_36", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_78057e6cea68_36 (x : Evidence) :
    review check_78057e6cea68_36 x = .follow ↔ supported check_78057e6cea68_36 x :=
  supported_iff check_78057e6cea68_36 x
example : tests check_78057e6cea68_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_750efd66a66d_53 : Rule := ⟨"750efd66a66d_53", .criminal, "构成犯罪的"⟩
theorem rule_750efd66a66d_53 (x : Evidence) :
    review check_750efd66a66d_53 x = .criminal ↔ supported check_750efd66a66d_53 x :=
  supported_iff check_750efd66a66d_53 x
example : tests check_750efd66a66d_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fadb820f5d6d_55 : Rule := ⟨"fadb820f5d6d_55", .criminal, "构成犯罪的"⟩
theorem rule_fadb820f5d6d_55 (x : Evidence) :
    review check_fadb820f5d6d_55 x = .criminal ↔ supported check_fadb820f5d6d_55 x :=
  supported_iff check_fadb820f5d6d_55 x
example : tests check_fadb820f5d6d_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9457914818a_29 : Rule := ⟨"d9457914818a_29", .criminal, "构成犯罪的"⟩
theorem rule_d9457914818a_29 (x : Evidence) :
    review check_d9457914818a_29 x = .criminal ↔ supported check_d9457914818a_29 x :=
  supported_iff check_d9457914818a_29 x
example : tests check_d9457914818a_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a89886fb643f_33 : Rule := ⟨"a89886fb643f_33", .criminal, "构成犯罪的"⟩
theorem rule_a89886fb643f_33 (x : Evidence) :
    review check_a89886fb643f_33 x = .criminal ↔ supported check_a89886fb643f_33 x :=
  supported_iff check_a89886fb643f_33 x
example : tests check_a89886fb643f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_dfb7c87b5ac0_15 : Rule := ⟨"dfb7c87b5ac0_15", .criminal, "构成犯罪的"⟩
theorem rule_dfb7c87b5ac0_15 (x : Evidence) :
    review check_dfb7c87b5ac0_15 x = .criminal ↔ supported check_dfb7c87b5ac0_15 x :=
  supported_iff check_dfb7c87b5ac0_15 x
example : tests check_dfb7c87b5ac0_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9d13e4a2565_24 : Rule := ⟨"d9d13e4a2565_24", .criminal, "构成犯罪的"⟩
theorem rule_d9d13e4a2565_24 (x : Evidence) :
    review check_d9d13e4a2565_24 x = .criminal ↔ supported check_d9d13e4a2565_24 x :=
  supported_iff check_d9d13e4a2565_24 x
example : tests check_d9d13e4a2565_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
