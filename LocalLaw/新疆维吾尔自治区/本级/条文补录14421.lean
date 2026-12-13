import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b4a4ddc488d_18 : Rule := ⟨"9b4a4ddc488d_18", .criminal, "构成犯罪的"⟩
theorem rule_9b4a4ddc488d_18 (x : Evidence) :
    review check_9b4a4ddc488d_18 x = .criminal ↔ supported check_9b4a4ddc488d_18 x :=
  supported_iff check_9b4a4ddc488d_18 x
example : tests check_9b4a4ddc488d_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_379f0cf36cae_21 : Rule := ⟨"379f0cf36cae_21", .criminal, "构成犯罪的"⟩
theorem rule_379f0cf36cae_21 (x : Evidence) :
    review check_379f0cf36cae_21 x = .criminal ↔ supported check_379f0cf36cae_21 x :=
  supported_iff check_379f0cf36cae_21 x
example : tests check_379f0cf36cae_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9287342dd5f6_44 : Rule := ⟨"9287342dd5f6_44", .criminal, "构成犯罪的"⟩
theorem rule_9287342dd5f6_44 (x : Evidence) :
    review check_9287342dd5f6_44 x = .criminal ↔ supported check_9287342dd5f6_44 x :=
  supported_iff check_9287342dd5f6_44 x
example : tests check_9287342dd5f6_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9287342dd5f6_45 : Rule := ⟨"9287342dd5f6_45", .criminal, "构成犯罪的"⟩
theorem rule_9287342dd5f6_45 (x : Evidence) :
    review check_9287342dd5f6_45 x = .criminal ↔ supported check_9287342dd5f6_45 x :=
  supported_iff check_9287342dd5f6_45 x
example : tests check_9287342dd5f6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9287342dd5f6_46 : Rule := ⟨"9287342dd5f6_46", .criminal, "构成犯罪的"⟩
theorem rule_9287342dd5f6_46 (x : Evidence) :
    review check_9287342dd5f6_46 x = .criminal ↔ supported check_9287342dd5f6_46 x :=
  supported_iff check_9287342dd5f6_46 x
example : tests check_9287342dd5f6_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
