import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d8e580e6f49d_47 : Rule := ⟨"d8e580e6f49d_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d8e580e6f49d_47 (x : Evidence) :
    review check_d8e580e6f49d_47 x = .follow ↔ supported check_d8e580e6f49d_47 x :=
  supported_iff check_d8e580e6f49d_47 x
example : tests check_d8e580e6f49d_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_861956b7227f_36 : Rule := ⟨"861956b7227f_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_861956b7227f_36 (x : Evidence) :
    review check_861956b7227f_36 x = .follow ↔ supported check_861956b7227f_36 x :=
  supported_iff check_861956b7227f_36 x
example : tests check_861956b7227f_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76ff025e8a28_56 : Rule := ⟨"76ff025e8a28_56", .criminal, "构成犯罪的"⟩
theorem rule_76ff025e8a28_56 (x : Evidence) :
    review check_76ff025e8a28_56 x = .criminal ↔ supported check_76ff025e8a28_56 x :=
  supported_iff check_76ff025e8a28_56 x
example : tests check_76ff025e8a28_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c754e6bd564d_25 : Rule := ⟨"c754e6bd564d_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c754e6bd564d_25 (x : Evidence) :
    review check_c754e6bd564d_25 x = .follow ↔ supported check_c754e6bd564d_25 x :=
  supported_iff check_c754e6bd564d_25 x
example : tests check_c754e6bd564d_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c754e6bd564d_30 : Rule := ⟨"c754e6bd564d_30", .criminal, "构成犯罪的"⟩
theorem rule_c754e6bd564d_30 (x : Evidence) :
    review check_c754e6bd564d_30 x = .criminal ↔ supported check_c754e6bd564d_30 x :=
  supported_iff check_c754e6bd564d_30 x
example : tests check_c754e6bd564d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8c227f46cd81_39 : Rule := ⟨"8c227f46cd81_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8c227f46cd81_39 (x : Evidence) :
    review check_8c227f46cd81_39 x = .follow ↔ supported check_8c227f46cd81_39 x :=
  supported_iff check_8c227f46cd81_39 x
example : tests check_8c227f46cd81_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
