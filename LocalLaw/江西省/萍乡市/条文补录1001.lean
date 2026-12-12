import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8af785fc3947_49 : Rule := ⟨"8af785fc3947_49", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8af785fc3947_49 (x : Evidence) :
    review check_8af785fc3947_49 x = .follow ↔ supported check_8af785fc3947_49 x :=
  supported_iff check_8af785fc3947_49 x
example : tests check_8af785fc3947_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2555d66fe92e_29 : Rule := ⟨"2555d66fe92e_29", .criminal, "构成犯罪的"⟩
theorem rule_2555d66fe92e_29 (x : Evidence) :
    review check_2555d66fe92e_29 x = .criminal ↔ supported check_2555d66fe92e_29 x :=
  supported_iff check_2555d66fe92e_29 x
example : tests check_2555d66fe92e_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
