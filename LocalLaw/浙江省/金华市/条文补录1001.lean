import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_801df106f9dd_31 : Rule := ⟨"801df106f9dd_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_801df106f9dd_31 (x : Evidence) :
    review check_801df106f9dd_31 x = .follow ↔ supported check_801df106f9dd_31 x :=
  supported_iff check_801df106f9dd_31 x
example : tests check_801df106f9dd_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bc4afa78558e_21 : Rule := ⟨"bc4afa78558e_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bc4afa78558e_21 (x : Evidence) :
    review check_bc4afa78558e_21 x = .follow ↔ supported check_bc4afa78558e_21 x :=
  supported_iff check_bc4afa78558e_21 x
example : tests check_bc4afa78558e_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
