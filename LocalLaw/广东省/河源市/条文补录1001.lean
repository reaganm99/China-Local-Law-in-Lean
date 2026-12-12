import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f33efc3ecf96_44 : Rule := ⟨"f33efc3ecf96_44", .criminal, "构成犯罪的"⟩
theorem rule_f33efc3ecf96_44 (x : Evidence) :
    review check_f33efc3ecf96_44 x = .criminal ↔ supported check_f33efc3ecf96_44 x :=
  supported_iff check_f33efc3ecf96_44 x
example : tests check_f33efc3ecf96_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f33efc3ecf96_46 : Rule := ⟨"f33efc3ecf96_46", .criminal, "构成犯罪的"⟩
theorem rule_f33efc3ecf96_46 (x : Evidence) :
    review check_f33efc3ecf96_46 x = .criminal ↔ supported check_f33efc3ecf96_46 x :=
  supported_iff check_f33efc3ecf96_46 x
example : tests check_f33efc3ecf96_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba3344b437b2_36 : Rule := ⟨"ba3344b437b2_36", .criminal, "构成犯罪的"⟩
theorem rule_ba3344b437b2_36 (x : Evidence) :
    review check_ba3344b437b2_36 x = .criminal ↔ supported check_ba3344b437b2_36 x :=
  supported_iff check_ba3344b437b2_36 x
example : tests check_ba3344b437b2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5f345f5d0d8_27 : Rule := ⟨"e5f345f5d0d8_27", .criminal, "构成犯罪的"⟩
theorem rule_e5f345f5d0d8_27 (x : Evidence) :
    review check_e5f345f5d0d8_27 x = .criminal ↔ supported check_e5f345f5d0d8_27 x :=
  supported_iff check_e5f345f5d0d8_27 x
example : tests check_e5f345f5d0d8_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4e6b0b673cf_29 : Rule := ⟨"d4e6b0b673cf_29", .criminal, "构成犯罪的"⟩
theorem rule_d4e6b0b673cf_29 (x : Evidence) :
    review check_d4e6b0b673cf_29 x = .criminal ↔ supported check_d4e6b0b673cf_29 x :=
  supported_iff check_d4e6b0b673cf_29 x
example : tests check_d4e6b0b673cf_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55b6f8f85cc9_37 : Rule := ⟨"55b6f8f85cc9_37", .criminal, "构成犯罪的"⟩
theorem rule_55b6f8f85cc9_37 (x : Evidence) :
    review check_55b6f8f85cc9_37 x = .criminal ↔ supported check_55b6f8f85cc9_37 x :=
  supported_iff check_55b6f8f85cc9_37 x
example : tests check_55b6f8f85cc9_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d983bd94006_34 : Rule := ⟨"6d983bd94006_34", .criminal, "构成犯罪的"⟩
theorem rule_6d983bd94006_34 (x : Evidence) :
    review check_6d983bd94006_34 x = .criminal ↔ supported check_6d983bd94006_34 x :=
  supported_iff check_6d983bd94006_34 x
example : tests check_6d983bd94006_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d983bd94006_35 : Rule := ⟨"6d983bd94006_35", .criminal, "构成犯罪的"⟩
theorem rule_6d983bd94006_35 (x : Evidence) :
    review check_6d983bd94006_35 x = .criminal ↔ supported check_6d983bd94006_35 x :=
  supported_iff check_6d983bd94006_35 x
example : tests check_6d983bd94006_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3639ae57cd04_42 : Rule := ⟨"3639ae57cd04_42", .criminal, "构成犯罪的"⟩
theorem rule_3639ae57cd04_42 (x : Evidence) :
    review check_3639ae57cd04_42 x = .criminal ↔ supported check_3639ae57cd04_42 x :=
  supported_iff check_3639ae57cd04_42 x
example : tests check_3639ae57cd04_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3639ae57cd04_43 : Rule := ⟨"3639ae57cd04_43", .criminal, "构成犯罪的"⟩
theorem rule_3639ae57cd04_43 (x : Evidence) :
    review check_3639ae57cd04_43 x = .criminal ↔ supported check_3639ae57cd04_43 x :=
  supported_iff check_3639ae57cd04_43 x
example : tests check_3639ae57cd04_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
