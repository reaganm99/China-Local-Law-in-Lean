import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第二十二条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_68ce973a0821_22 : Rule := ⟨"68ce973a0821_22", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_68ce973a0821_22 (x : Evidence) :
    review check_68ce973a0821_22 x = .follow ↔ supported check_68ce973a0821_22 x :=
  supported_iff check_68ce973a0821_22 x
example : tests check_68ce973a0821_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_e150380bf383_25 : Rule := ⟨"e150380bf383_25", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_e150380bf383_25 (x : Evidence) :
    review check_e150380bf383_25 x = .follow ↔ supported check_e150380bf383_25 x :=
  supported_iff check_e150380bf383_25 x
example : tests check_e150380bf383_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_370a73ff2613_35 : Rule := ⟨"370a73ff2613_35", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_370a73ff2613_35 (x : Evidence) :
    review check_370a73ff2613_35 x = .follow ↔ supported check_370a73ff2613_35 x :=
  supported_iff check_370a73ff2613_35 x
example : tests check_370a73ff2613_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_df16c6745c49_46 : Rule := ⟨"df16c6745c49_46", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_df16c6745c49_46 (x : Evidence) :
    review check_df16c6745c49_46 x = .follow ↔ supported check_df16c6745c49_46 x :=
  supported_iff check_df16c6745c49_46 x
example : tests check_df16c6745c49_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_1967c8443af3_29 : Rule := ⟨"1967c8443af3_29", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_1967c8443af3_29 (x : Evidence) :
    review check_1967c8443af3_29 x = .follow ↔ supported check_1967c8443af3_29 x :=
  supported_iff check_1967c8443af3_29 x
example : tests check_1967c8443af3_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_772b33a82ed0_42 : Rule := ⟨"772b33a82ed0_42", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_772b33a82ed0_42 (x : Evidence) :
    review check_772b33a82ed0_42 x = .follow ↔ supported check_772b33a82ed0_42 x :=
  supported_iff check_772b33a82ed0_42 x
example : tests check_772b33a82ed0_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_39885dfe01e3_44 : Rule := ⟨"39885dfe01e3_44", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_39885dfe01e3_44 (x : Evidence) :
    review check_39885dfe01e3_44 x = .follow ↔ supported check_39885dfe01e3_44 x :=
  supported_iff check_39885dfe01e3_44 x
example : tests check_39885dfe01e3_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_e478f5c14a75_31 : Rule := ⟨"e478f5c14a75_31", .regulations, "违反本条例规定的其他行为，法律、法规有规定的"⟩
theorem rule_e478f5c14a75_31 (x : Evidence) :
    review check_e478f5c14a75_31 x = .follow ↔ supported check_e478f5c14a75_31 x :=
  supported_iff check_e478f5c14a75_31 x
example : tests check_e478f5c14a75_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_057b76f6d51c_37 : Rule := ⟨"057b76f6d51c_37", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_057b76f6d51c_37 (x : Evidence) :
    review check_057b76f6d51c_37 x = .follow ↔ supported check_057b76f6d51c_37 x :=
  supported_iff check_057b76f6d51c_37 x
example : tests check_057b76f6d51c_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_d6174c76a2a0_28 : Rule := ⟨"d6174c76a2a0_28", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_d6174c76a2a0_28 (x : Evidence) :
    review check_d6174c76a2a0_28 x = .follow ↔ supported check_d6174c76a2a0_28 x :=
  supported_iff check_d6174c76a2a0_28 x
example : tests check_d6174c76a2a0_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
