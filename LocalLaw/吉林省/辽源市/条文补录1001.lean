import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_b3804afb5945_31 : Rule := ⟨"b3804afb5945_31", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_b3804afb5945_31 (x : Evidence) :
    review check_b3804afb5945_31 x = .follow ↔ supported check_b3804afb5945_31 x :=
  supported_iff check_b3804afb5945_31 x
example : tests check_b3804afb5945_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_81363e7a7b78_41 : Rule := ⟨"81363e7a7b78_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_81363e7a7b78_41 (x : Evidence) :
    review check_81363e7a7b78_41 x = .follow ↔ supported check_81363e7a7b78_41 x :=
  supported_iff check_81363e7a7b78_41 x
example : tests check_81363e7a7b78_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
