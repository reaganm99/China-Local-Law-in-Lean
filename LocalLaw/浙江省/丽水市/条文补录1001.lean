import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7902e4e621f0_34 : Rule := ⟨"7902e4e621f0_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7902e4e621f0_34 (x : Evidence) :
    review check_7902e4e621f0_34 x = .follow ↔ supported check_7902e4e621f0_34 x :=
  supported_iff check_7902e4e621f0_34 x
example : tests check_7902e4e621f0_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
