import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3a4547c00b5_35 : Rule := ⟨"d3a4547c00b5_35", .criminal, "构成犯罪的"⟩
theorem rule_d3a4547c00b5_35 (x : Evidence) :
    review check_d3a4547c00b5_35 x = .criminal ↔ supported check_d3a4547c00b5_35 x :=
  supported_iff check_d3a4547c00b5_35 x
example : tests check_d3a4547c00b5_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25ba3f7da0ea_69 : Rule := ⟨"25ba3f7da0ea_69", .criminal, "构成犯罪的"⟩
theorem rule_25ba3f7da0ea_69 (x : Evidence) :
    review check_25ba3f7da0ea_69 x = .criminal ↔ supported check_25ba3f7da0ea_69 x :=
  supported_iff check_25ba3f7da0ea_69 x
example : tests check_25ba3f7da0ea_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dc7fcfb8e83_40 : Rule := ⟨"6dc7fcfb8e83_40", .criminal, "构成犯罪的"⟩
theorem rule_6dc7fcfb8e83_40 (x : Evidence) :
    review check_6dc7fcfb8e83_40 x = .criminal ↔ supported check_6dc7fcfb8e83_40 x :=
  supported_iff check_6dc7fcfb8e83_40 x
example : tests check_6dc7fcfb8e83_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
