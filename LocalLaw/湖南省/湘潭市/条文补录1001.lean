import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文节选
第十三条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c987b08b0e09_13 : Rule := ⟨"c987b08b0e09_13", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c987b08b0e09_13 (x : Evidence) :
    review check_c987b08b0e09_13 x = .follow ↔ supported check_c987b08b0e09_13 x :=
  supported_iff check_c987b08b0e09_13 x
example : tests check_c987b08b0e09_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
原文节选
第七条（节选）　违反本规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_dbb88ad2360d_7 : Rule := ⟨"dbb88ad2360d_7", .regulations, "违反本规定的行为，法律、法规有处罚规定的"⟩
theorem rule_dbb88ad2360d_7 (x : Evidence) :
    review check_dbb88ad2360d_7 x = .follow ↔ supported check_dbb88ad2360d_7 x :=
  supported_iff check_dbb88ad2360d_7 x
example : tests check_dbb88ad2360d_7 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第四十二条（节选）　违反本条例的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_082a4fa46c50_42 : Rule := ⟨"082a4fa46c50_42", .regulations, "违反本条例的行为，法律、法规已有规定的"⟩
theorem rule_082a4fa46c50_42 (x : Evidence) :
    review check_082a4fa46c50_42 x = .follow ↔ supported check_082a4fa46c50_42 x :=
  supported_iff check_082a4fa46c50_42 x
example : tests check_082a4fa46c50_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d06fbeb054ee_25 : Rule := ⟨"d06fbeb054ee_25", .criminal, "构成犯罪的"⟩
theorem rule_d06fbeb054ee_25 (x : Evidence) :
    review check_d06fbeb054ee_25 x = .criminal ↔ supported check_d06fbeb054ee_25 x :=
  supported_iff check_d06fbeb054ee_25 x
example : tests check_d06fbeb054ee_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文节选
第十六条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cd34bf5e2784_16 : Rule := ⟨"cd34bf5e2784_16", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cd34bf5e2784_16 (x : Evidence) :
    review check_cd34bf5e2784_16 x = .follow ↔ supported check_cd34bf5e2784_16 x :=
  supported_iff check_cd34bf5e2784_16 x
example : tests check_cd34bf5e2784_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
