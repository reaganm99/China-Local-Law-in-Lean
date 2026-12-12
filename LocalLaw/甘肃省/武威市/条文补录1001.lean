import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9203c805ef7_21 : Rule := ⟨"f9203c805ef7_21", .criminal, "构成犯罪的"⟩
theorem rule_f9203c805ef7_21 (x : Evidence) :
    review check_f9203c805ef7_21 x = .criminal ↔ supported check_f9203c805ef7_21 x :=
  supported_iff check_f9203c805ef7_21 x
example : tests check_f9203c805ef7_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ab6886f219c_38 : Rule := ⟨"4ab6886f219c_38", .criminal, "构成犯罪的"⟩
theorem rule_4ab6886f219c_38 (x : Evidence) :
    review check_4ab6886f219c_38 x = .criminal ↔ supported check_4ab6886f219c_38 x :=
  supported_iff check_4ab6886f219c_38 x
example : tests check_4ab6886f219c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ab6886f219c_41 : Rule := ⟨"4ab6886f219c_41", .criminal, "构成犯罪的"⟩
theorem rule_4ab6886f219c_41 (x : Evidence) :
    review check_4ab6886f219c_41 x = .criminal ↔ supported check_4ab6886f219c_41 x :=
  supported_iff check_4ab6886f219c_41 x
example : tests check_4ab6886f219c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ab6886f219c_42 : Rule := ⟨"4ab6886f219c_42", .criminal, "构成犯罪的"⟩
theorem rule_4ab6886f219c_42 (x : Evidence) :
    review check_4ab6886f219c_42 x = .criminal ↔ supported check_4ab6886f219c_42 x :=
  supported_iff check_4ab6886f219c_42 x
example : tests check_4ab6886f219c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第六十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ded606e038a1_63 : Rule := ⟨"ded606e038a1_63", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_ded606e038a1_63 (x : Evidence) :
    review check_ded606e038a1_63 x = .follow ↔ supported check_ded606e038a1_63 x :=
  supported_iff check_ded606e038a1_63 x
example : tests check_ded606e038a1_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b3c8297760d_30 : Rule := ⟨"1b3c8297760d_30", .criminal, "构成犯罪的"⟩
theorem rule_1b3c8297760d_30 (x : Evidence) :
    review check_1b3c8297760d_30 x = .criminal ↔ supported check_1b3c8297760d_30 x :=
  supported_iff check_1b3c8297760d_30 x
example : tests check_1b3c8297760d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cffd34ff9a46_21 : Rule := ⟨"cffd34ff9a46_21", .criminal, "构成犯罪的"⟩
theorem rule_cffd34ff9a46_21 (x : Evidence) :
    review check_cffd34ff9a46_21 x = .criminal ↔ supported check_cffd34ff9a46_21 x :=
  supported_iff check_cffd34ff9a46_21 x
example : tests check_cffd34ff9a46_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4522fdc9e03_24 : Rule := ⟨"c4522fdc9e03_24", .criminal, "构成犯罪的"⟩
theorem rule_c4522fdc9e03_24 (x : Evidence) :
    review check_c4522fdc9e03_24 x = .criminal ↔ supported check_c4522fdc9e03_24 x :=
  supported_iff check_c4522fdc9e03_24 x
example : tests check_c4522fdc9e03_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e54edfe860c_47 : Rule := ⟨"4e54edfe860c_47", .criminal, "构成犯罪的"⟩
theorem rule_4e54edfe860c_47 (x : Evidence) :
    review check_4e54edfe860c_47 x = .criminal ↔ supported check_4e54edfe860c_47 x :=
  supported_iff check_4e54edfe860c_47 x
example : tests check_4e54edfe860c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4e54edfe860c_48 : Rule := ⟨"4e54edfe860c_48", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_4e54edfe860c_48 (x : Evidence) :
    review check_4e54edfe860c_48 x = .follow ↔ supported check_4e54edfe860c_48 x :=
  supported_iff check_4e54edfe860c_48 x
example : tests check_4e54edfe860c_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39c0eee88c4c_39 : Rule := ⟨"39c0eee88c4c_39", .criminal, "构成犯罪的"⟩
theorem rule_39c0eee88c4c_39 (x : Evidence) :
    review check_39c0eee88c4c_39 x = .criminal ↔ supported check_39c0eee88c4c_39 x :=
  supported_iff check_39c0eee88c4c_39 x
example : tests check_39c0eee88c4c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
