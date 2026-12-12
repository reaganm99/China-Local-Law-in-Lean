import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4d157941a6c_44 : Rule := ⟨"b4d157941a6c_44", .criminal, "构成犯罪的"⟩
theorem rule_b4d157941a6c_44 (x : Evidence) :
    review check_b4d157941a6c_44 x = .criminal ↔ supported check_b4d157941a6c_44 x :=
  supported_iff check_b4d157941a6c_44 x
example : tests check_b4d157941a6c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a1d8e80f35b_30 : Rule := ⟨"5a1d8e80f35b_30", .criminal, "构成犯罪的"⟩
theorem rule_5a1d8e80f35b_30 (x : Evidence) :
    review check_5a1d8e80f35b_30 x = .criminal ↔ supported check_5a1d8e80f35b_30 x :=
  supported_iff check_5a1d8e80f35b_30 x
example : tests check_5a1d8e80f35b_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第三十八条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_80c65d310abd_38 : Rule := ⟨"80c65d310abd_38", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_80c65d310abd_38 (x : Evidence) :
    review check_80c65d310abd_38 x = .follow ↔ supported check_80c65d310abd_38 x :=
  supported_iff check_80c65d310abd_38 x
example : tests check_80c65d310abd_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f05aa59b9a07_21 : Rule := ⟨"f05aa59b9a07_21", .criminal, "构成犯罪的"⟩
theorem rule_f05aa59b9a07_21 (x : Evidence) :
    review check_f05aa59b9a07_21 x = .criminal ↔ supported check_f05aa59b9a07_21 x :=
  supported_iff check_f05aa59b9a07_21 x
example : tests check_f05aa59b9a07_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f05aa59b9a07_27 : Rule := ⟨"f05aa59b9a07_27", .criminal, "构成犯罪的"⟩
theorem rule_f05aa59b9a07_27 (x : Evidence) :
    review check_f05aa59b9a07_27 x = .criminal ↔ supported check_f05aa59b9a07_27 x :=
  supported_iff check_f05aa59b9a07_27 x
example : tests check_f05aa59b9a07_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe9b8ebaac3c_43 : Rule := ⟨"fe9b8ebaac3c_43", .criminal, "构成犯罪的"⟩
theorem rule_fe9b8ebaac3c_43 (x : Evidence) :
    review check_fe9b8ebaac3c_43 x = .criminal ↔ supported check_fe9b8ebaac3c_43 x :=
  supported_iff check_fe9b8ebaac3c_43 x
example : tests check_fe9b8ebaac3c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34e1cbc683f0_30 : Rule := ⟨"34e1cbc683f0_30", .criminal, "构成犯罪的"⟩
theorem rule_34e1cbc683f0_30 (x : Evidence) :
    review check_34e1cbc683f0_30 x = .criminal ↔ supported check_34e1cbc683f0_30 x :=
  supported_iff check_34e1cbc683f0_30 x
example : tests check_34e1cbc683f0_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34e1cbc683f0_31 : Rule := ⟨"34e1cbc683f0_31", .criminal, "构成犯罪的"⟩
theorem rule_34e1cbc683f0_31 (x : Evidence) :
    review check_34e1cbc683f0_31 x = .criminal ↔ supported check_34e1cbc683f0_31 x :=
  supported_iff check_34e1cbc683f0_31 x
example : tests check_34e1cbc683f0_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f181d0377f91_57 : Rule := ⟨"f181d0377f91_57", .criminal, "构成犯罪的"⟩
theorem rule_f181d0377f91_57 (x : Evidence) :
    review check_f181d0377f91_57 x = .criminal ↔ supported check_f181d0377f91_57 x :=
  supported_iff check_f181d0377f91_57 x
example : tests check_f181d0377f91_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21bfd8a7fbb4_34 : Rule := ⟨"21bfd8a7fbb4_34", .criminal, "构成犯罪的"⟩
theorem rule_21bfd8a7fbb4_34 (x : Evidence) :
    review check_21bfd8a7fbb4_34 x = .criminal ↔ supported check_21bfd8a7fbb4_34 x :=
  supported_iff check_21bfd8a7fbb4_34 x
example : tests check_21bfd8a7fbb4_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_256c269c871b_42 : Rule := ⟨"256c269c871b_42", .criminal, "构成犯罪的"⟩
theorem rule_256c269c871b_42 (x : Evidence) :
    review check_256c269c871b_42 x = .criminal ↔ supported check_256c269c871b_42 x :=
  supported_iff check_256c269c871b_42 x
example : tests check_256c269c871b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14e16e130e0d_48 : Rule := ⟨"14e16e130e0d_48", .criminal, "构成犯罪的"⟩
theorem rule_14e16e130e0d_48 (x : Evidence) :
    review check_14e16e130e0d_48 x = .criminal ↔ supported check_14e16e130e0d_48 x :=
  supported_iff check_14e16e130e0d_48 x
example : tests check_14e16e130e0d_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe77a4f81f68_33 : Rule := ⟨"fe77a4f81f68_33", .criminal, "构成犯罪的"⟩
theorem rule_fe77a4f81f68_33 (x : Evidence) :
    review check_fe77a4f81f68_33 x = .criminal ↔ supported check_fe77a4f81f68_33 x :=
  supported_iff check_fe77a4f81f68_33 x
example : tests check_fe77a4f81f68_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe77a4f81f68_34 : Rule := ⟨"fe77a4f81f68_34", .criminal, "构成犯罪的"⟩
theorem rule_fe77a4f81f68_34 (x : Evidence) :
    review check_fe77a4f81f68_34 x = .criminal ↔ supported check_fe77a4f81f68_34 x :=
  supported_iff check_fe77a4f81f68_34 x
example : tests check_fe77a4f81f68_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
