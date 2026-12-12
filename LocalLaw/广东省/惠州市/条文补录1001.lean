import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_88a671645e71_29 : Rule := ⟨"88a671645e71_29", .criminal, "构成犯罪的"⟩
theorem rule_88a671645e71_29 (x : Evidence) :
    review check_88a671645e71_29 x = .criminal ↔ supported check_88a671645e71_29 x :=
  supported_iff check_88a671645e71_29 x
example : tests check_88a671645e71_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43dc1652ebf3_26 : Rule := ⟨"43dc1652ebf3_26", .criminal, "构成犯罪的"⟩
theorem rule_43dc1652ebf3_26 (x : Evidence) :
    review check_43dc1652ebf3_26 x = .criminal ↔ supported check_43dc1652ebf3_26 x :=
  supported_iff check_43dc1652ebf3_26 x
example : tests check_43dc1652ebf3_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_827649f3ef20_20 : Rule := ⟨"827649f3ef20_20", .criminal, "构成犯罪的"⟩
theorem rule_827649f3ef20_20 (x : Evidence) :
    review check_827649f3ef20_20 x = .criminal ↔ supported check_827649f3ef20_20 x :=
  supported_iff check_827649f3ef20_20 x
example : tests check_827649f3ef20_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_827649f3ef20_21 : Rule := ⟨"827649f3ef20_21", .criminal, "构成犯罪的"⟩
theorem rule_827649f3ef20_21 (x : Evidence) :
    review check_827649f3ef20_21 x = .criminal ↔ supported check_827649f3ef20_21 x :=
  supported_iff check_827649f3ef20_21 x
example : tests check_827649f3ef20_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f0eb137315d_38 : Rule := ⟨"2f0eb137315d_38", .criminal, "构成犯罪的"⟩
theorem rule_2f0eb137315d_38 (x : Evidence) :
    review check_2f0eb137315d_38 x = .criminal ↔ supported check_2f0eb137315d_38 x :=
  supported_iff check_2f0eb137315d_38 x
example : tests check_2f0eb137315d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
