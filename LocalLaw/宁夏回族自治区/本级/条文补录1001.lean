import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14ccc0c73646_79 : Rule := ⟨"14ccc0c73646_79", .criminal, "构成犯罪的"⟩
theorem rule_14ccc0c73646_79 (x : Evidence) :
    review check_14ccc0c73646_79 x = .criminal ↔ supported check_14ccc0c73646_79 x :=
  supported_iff check_14ccc0c73646_79 x
example : tests check_14ccc0c73646_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_719fa6e5c2d3_80 : Rule := ⟨"719fa6e5c2d3_80", .criminal, "构成犯罪的"⟩
theorem rule_719fa6e5c2d3_80 (x : Evidence) :
    review check_719fa6e5c2d3_80 x = .criminal ↔ supported check_719fa6e5c2d3_80 x :=
  supported_iff check_719fa6e5c2d3_80 x
example : tests check_719fa6e5c2d3_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第八十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_719fa6e5c2d3_81 : Rule := ⟨"719fa6e5c2d3_81", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_719fa6e5c2d3_81 (x : Evidence) :
    review check_719fa6e5c2d3_81 x = .follow ↔ supported check_719fa6e5c2d3_81 x :=
  supported_iff check_719fa6e5c2d3_81 x
example : tests check_719fa6e5c2d3_81 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
