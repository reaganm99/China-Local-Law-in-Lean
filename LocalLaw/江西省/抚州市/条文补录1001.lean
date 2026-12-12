import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b54dc849111_45 : Rule := ⟨"2b54dc849111_45", .criminal, "构成犯罪的"⟩
theorem rule_2b54dc849111_45 (x : Evidence) :
    review check_2b54dc849111_45 x = .criminal ↔ supported check_2b54dc849111_45 x :=
  supported_iff check_2b54dc849111_45 x
example : tests check_2b54dc849111_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa826f46ec5b_27 : Rule := ⟨"fa826f46ec5b_27", .criminal, "构成犯罪的"⟩
theorem rule_fa826f46ec5b_27 (x : Evidence) :
    review check_fa826f46ec5b_27 x = .criminal ↔ supported check_fa826f46ec5b_27 x :=
  supported_iff check_fa826f46ec5b_27 x
example : tests check_fa826f46ec5b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fa826f46ec5b_28 : Rule := ⟨"fa826f46ec5b_28", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_fa826f46ec5b_28 (x : Evidence) :
    review check_fa826f46ec5b_28 x = .follow ↔ supported check_fa826f46ec5b_28 x :=
  supported_iff check_fa826f46ec5b_28 x
example : tests check_fa826f46ec5b_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa826f46ec5b_29 : Rule := ⟨"fa826f46ec5b_29", .criminal, "构成犯罪的"⟩
theorem rule_fa826f46ec5b_29 (x : Evidence) :
    review check_fa826f46ec5b_29 x = .criminal ↔ supported check_fa826f46ec5b_29 x :=
  supported_iff check_fa826f46ec5b_29 x
example : tests check_fa826f46ec5b_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
