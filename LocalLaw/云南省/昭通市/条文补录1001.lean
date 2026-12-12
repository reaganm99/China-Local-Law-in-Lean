import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0acd04453aeb_54 : Rule := ⟨"0acd04453aeb_54", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0acd04453aeb_54 (x : Evidence) :
    review check_0acd04453aeb_54 x = .follow ↔ supported check_0acd04453aeb_54 x :=
  supported_iff check_0acd04453aeb_54 x
example : tests check_0acd04453aeb_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0acd04453aeb_55 : Rule := ⟨"0acd04453aeb_55", .criminal, "构成犯罪的"⟩
theorem rule_0acd04453aeb_55 (x : Evidence) :
    review check_0acd04453aeb_55 x = .criminal ↔ supported check_0acd04453aeb_55 x :=
  supported_iff check_0acd04453aeb_55 x
example : tests check_0acd04453aeb_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_92702e30a3cb_2 : Rule := ⟨"92702e30a3cb_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_92702e30a3cb_2 (x : Evidence) :
    review check_92702e30a3cb_2 x = .follow ↔ supported check_92702e30a3cb_2 x :=
  supported_iff check_92702e30a3cb_2 x
example : tests check_92702e30a3cb_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92702e30a3cb_17 : Rule := ⟨"92702e30a3cb_17", .criminal, "构成犯罪的"⟩
theorem rule_92702e30a3cb_17 (x : Evidence) :
    review check_92702e30a3cb_17 x = .criminal ↔ supported check_92702e30a3cb_17 x :=
  supported_iff check_92702e30a3cb_17 x
example : tests check_92702e30a3cb_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa9499f38c15_27 : Rule := ⟨"fa9499f38c15_27", .criminal, "构成犯罪的"⟩
theorem rule_fa9499f38c15_27 (x : Evidence) :
    review check_fa9499f38c15_27 x = .criminal ↔ supported check_fa9499f38c15_27 x :=
  supported_iff check_fa9499f38c15_27 x
example : tests check_fa9499f38c15_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dadf61f4a22f_32 : Rule := ⟨"dadf61f4a22f_32", .criminal, "构成犯罪的"⟩
theorem rule_dadf61f4a22f_32 (x : Evidence) :
    review check_dadf61f4a22f_32 x = .criminal ↔ supported check_dadf61f4a22f_32 x :=
  supported_iff check_dadf61f4a22f_32 x
example : tests check_dadf61f4a22f_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dadf61f4a22f_33 : Rule := ⟨"dadf61f4a22f_33", .criminal, "构成犯罪的"⟩
theorem rule_dadf61f4a22f_33 (x : Evidence) :
    review check_dadf61f4a22f_33 x = .criminal ↔ supported check_dadf61f4a22f_33 x :=
  supported_iff check_dadf61f4a22f_33 x
example : tests check_dadf61f4a22f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
