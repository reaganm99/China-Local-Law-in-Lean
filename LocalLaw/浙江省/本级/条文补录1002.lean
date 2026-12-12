import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第二十四条（节选）　违反本规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d3d79a263e8a_24 : Rule := ⟨"d3d79a263e8a_24", .administrative, "违反本规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d3d79a263e8a_24 (x : Evidence) :
    review check_d3d79a263e8a_24 x = .follow ↔ supported check_d3d79a263e8a_24 x :=
  supported_iff check_d3d79a263e8a_24 x
example : tests check_d3d79a263e8a_24 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4dca232a2ed6_40 : Rule := ⟨"4dca232a2ed6_40", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_4dca232a2ed6_40 (x : Evidence) :
    review check_4dca232a2ed6_40 x = .follow ↔ supported check_4dca232a2ed6_40 x :=
  supported_iff check_4dca232a2ed6_40 x
example : tests check_4dca232a2ed6_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
