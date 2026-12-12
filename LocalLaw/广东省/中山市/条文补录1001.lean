import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第五十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_29b4573f3cc0_56 : Rule := ⟨"29b4573f3cc0_56", .regulations, "法律、法规另有规定的"⟩
theorem rule_29b4573f3cc0_56 (x : Evidence) :
    review check_29b4573f3cc0_56 x = .follow ↔ supported check_29b4573f3cc0_56 x :=
  supported_iff check_29b4573f3cc0_56 x
example : tests check_29b4573f3cc0_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16538e860a12_45 : Rule := ⟨"16538e860a12_45", .criminal, "构成犯罪的"⟩
theorem rule_16538e860a12_45 (x : Evidence) :
    review check_16538e860a12_45 x = .criminal ↔ supported check_16538e860a12_45 x :=
  supported_iff check_16538e860a12_45 x
example : tests check_16538e860a12_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第二十四条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_1d254aee1dd1_24 : Rule := ⟨"1d254aee1dd1_24", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_1d254aee1dd1_24 (x : Evidence) :
    review check_1d254aee1dd1_24 x = .follow ↔ supported check_1d254aee1dd1_24 x :=
  supported_iff check_1d254aee1dd1_24 x
example : tests check_1d254aee1dd1_24 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_946b43d36635_22 : Rule := ⟨"946b43d36635_22", .criminal, "构成犯罪的"⟩
theorem rule_946b43d36635_22 (x : Evidence) :
    review check_946b43d36635_22 x = .criminal ↔ supported check_946b43d36635_22 x :=
  supported_iff check_946b43d36635_22 x
example : tests check_946b43d36635_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
