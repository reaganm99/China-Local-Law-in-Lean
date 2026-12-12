import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a498fa4a2b5b_39 : Rule := ⟨"a498fa4a2b5b_39", .criminal, "构成犯罪的"⟩
theorem rule_a498fa4a2b5b_39 (x : Evidence) :
    review check_a498fa4a2b5b_39 x = .criminal ↔ supported check_a498fa4a2b5b_39 x :=
  supported_iff check_a498fa4a2b5b_39 x
example : tests check_a498fa4a2b5b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32af51031136_40 : Rule := ⟨"32af51031136_40", .criminal, "构成犯罪的"⟩
theorem rule_32af51031136_40 (x : Evidence) :
    review check_32af51031136_40 x = .criminal ↔ supported check_32af51031136_40 x :=
  supported_iff check_32af51031136_40 x
example : tests check_32af51031136_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_472b7fc01d59_31 : Rule := ⟨"472b7fc01d59_31", .criminal, "构成犯罪的"⟩
theorem rule_472b7fc01d59_31 (x : Evidence) :
    review check_472b7fc01d59_31 x = .criminal ↔ supported check_472b7fc01d59_31 x :=
  supported_iff check_472b7fc01d59_31 x
example : tests check_472b7fc01d59_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa4beb8c4c6f_16 : Rule := ⟨"aa4beb8c4c6f_16", .criminal, "构成犯罪的"⟩
theorem rule_aa4beb8c4c6f_16 (x : Evidence) :
    review check_aa4beb8c4c6f_16 x = .criminal ↔ supported check_aa4beb8c4c6f_16 x :=
  supported_iff check_aa4beb8c4c6f_16 x
example : tests check_aa4beb8c4c6f_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9ee6ca36ba4_39 : Rule := ⟨"a9ee6ca36ba4_39", .criminal, "构成犯罪的"⟩
theorem rule_a9ee6ca36ba4_39 (x : Evidence) :
    review check_a9ee6ca36ba4_39 x = .criminal ↔ supported check_a9ee6ca36ba4_39 x :=
  supported_iff check_a9ee6ca36ba4_39 x
example : tests check_a9ee6ca36ba4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
