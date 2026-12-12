import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_fce4dcc2ca80_28 : Rule := ⟨"fce4dcc2ca80_28", .criminal, "构成犯罪的"⟩
theorem rule_fce4dcc2ca80_28 (x : Evidence) :
    review check_fce4dcc2ca80_28 x = .criminal ↔ supported check_fce4dcc2ca80_28 x :=
  supported_iff check_fce4dcc2ca80_28 x
example : tests check_fce4dcc2ca80_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fce4dcc2ca80_29 : Rule := ⟨"fce4dcc2ca80_29", .criminal, "构成犯罪的"⟩
theorem rule_fce4dcc2ca80_29 (x : Evidence) :
    review check_fce4dcc2ca80_29 x = .criminal ↔ supported check_fce4dcc2ca80_29 x :=
  supported_iff check_fce4dcc2ca80_29 x
example : tests check_fce4dcc2ca80_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_20e99a3c1324_33 : Rule := ⟨"20e99a3c1324_33", .criminal, "构成犯罪的"⟩
theorem rule_20e99a3c1324_33 (x : Evidence) :
    review check_20e99a3c1324_33 x = .criminal ↔ supported check_20e99a3c1324_33 x :=
  supported_iff check_20e99a3c1324_33 x
example : tests check_20e99a3c1324_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a75f9036b285_26 : Rule := ⟨"a75f9036b285_26", .criminal, "构成犯罪的"⟩
theorem rule_a75f9036b285_26 (x : Evidence) :
    review check_a75f9036b285_26 x = .criminal ↔ supported check_a75f9036b285_26 x :=
  supported_iff check_a75f9036b285_26 x
example : tests check_a75f9036b285_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_35b2af2797c6_25 : Rule := ⟨"35b2af2797c6_25", .regulations, "法律、法规另有规定的"⟩
theorem rule_35b2af2797c6_25 (x : Evidence) :
    review check_35b2af2797c6_25 x = .follow ↔ supported check_35b2af2797c6_25 x :=
  supported_iff check_35b2af2797c6_25 x
example : tests check_35b2af2797c6_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二十九条（节选）　违反本条例的其他行为，法律、法规已有行政处罚规定的，从其规定。
法律法规转致
-/
def check_324d4842daa0_29 : Rule := ⟨"324d4842daa0_29", .regulations, "违反本条例的其他行为，法律、法规已有行政处罚规定的"⟩
theorem rule_324d4842daa0_29 (x : Evidence) :
    review check_324d4842daa0_29 x = .follow ↔ supported check_324d4842daa0_29 x :=
  supported_iff check_324d4842daa0_29 x
example : tests check_324d4842daa0_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
