import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_edf68f6de4a6_25 : Rule := ⟨"edf68f6de4a6_25", .criminal, "构成犯罪的"⟩
theorem rule_edf68f6de4a6_25 (x : Evidence) :
    review check_edf68f6de4a6_25 x = .criminal ↔ supported check_edf68f6de4a6_25 x :=
  supported_iff check_edf68f6de4a6_25 x
example : tests check_edf68f6de4a6_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c63a627c2ee_44 : Rule := ⟨"4c63a627c2ee_44", .criminal, "构成犯罪的"⟩
theorem rule_4c63a627c2ee_44 (x : Evidence) :
    review check_4c63a627c2ee_44 x = .criminal ↔ supported check_4c63a627c2ee_44 x :=
  supported_iff check_4c63a627c2ee_44 x
example : tests check_4c63a627c2ee_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
