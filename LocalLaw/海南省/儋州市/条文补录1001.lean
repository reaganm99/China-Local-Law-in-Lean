import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad6a04e1e67a_33 : Rule := ⟨"ad6a04e1e67a_33", .criminal, "构成犯罪的"⟩
theorem rule_ad6a04e1e67a_33 (x : Evidence) :
    review check_ad6a04e1e67a_33 x = .criminal ↔ supported check_ad6a04e1e67a_33 x :=
  supported_iff check_ad6a04e1e67a_33 x
example : tests check_ad6a04e1e67a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8287cffa24ff_23 : Rule := ⟨"8287cffa24ff_23", .criminal, "构成犯罪的"⟩
theorem rule_8287cffa24ff_23 (x : Evidence) :
    review check_8287cffa24ff_23 x = .criminal ↔ supported check_8287cffa24ff_23 x :=
  supported_iff check_8287cffa24ff_23 x
example : tests check_8287cffa24ff_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8287cffa24ff_25 : Rule := ⟨"8287cffa24ff_25", .criminal, "构成犯罪的"⟩
theorem rule_8287cffa24ff_25 (x : Evidence) :
    review check_8287cffa24ff_25 x = .criminal ↔ supported check_8287cffa24ff_25 x :=
  supported_iff check_8287cffa24ff_25 x
example : tests check_8287cffa24ff_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
