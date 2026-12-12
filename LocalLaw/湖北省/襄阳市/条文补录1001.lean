import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第三十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_afa446c5bbe6_33 : Rule := ⟨"afa446c5bbe6_33", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_afa446c5bbe6_33 (x : Evidence) :
    review check_afa446c5bbe6_33 x = .follow ↔ supported check_afa446c5bbe6_33 x :=
  supported_iff check_afa446c5bbe6_33 x
example : tests check_afa446c5bbe6_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afa446c5bbe6_36 : Rule := ⟨"afa446c5bbe6_36", .criminal, "构成犯罪的"⟩
theorem rule_afa446c5bbe6_36 (x : Evidence) :
    review check_afa446c5bbe6_36 x = .criminal ↔ supported check_afa446c5bbe6_36 x :=
  supported_iff check_afa446c5bbe6_36 x
example : tests check_afa446c5bbe6_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7613adcc27f1_22 : Rule := ⟨"7613adcc27f1_22", .criminal, "构成犯罪的"⟩
theorem rule_7613adcc27f1_22 (x : Evidence) :
    review check_7613adcc27f1_22 x = .criminal ↔ supported check_7613adcc27f1_22 x :=
  supported_iff check_7613adcc27f1_22 x
example : tests check_7613adcc27f1_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7613adcc27f1_23 : Rule := ⟨"7613adcc27f1_23", .criminal, "构成犯罪的"⟩
theorem rule_7613adcc27f1_23 (x : Evidence) :
    review check_7613adcc27f1_23 x = .criminal ↔ supported check_7613adcc27f1_23 x :=
  supported_iff check_7613adcc27f1_23 x
example : tests check_7613adcc27f1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b262f58a21a_26 : Rule := ⟨"3b262f58a21a_26", .criminal, "构成犯罪的"⟩
theorem rule_3b262f58a21a_26 (x : Evidence) :
    review check_3b262f58a21a_26 x = .criminal ↔ supported check_3b262f58a21a_26 x :=
  supported_iff check_3b262f58a21a_26 x
example : tests check_3b262f58a21a_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第二十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3b262f58a21a_27 : Rule := ⟨"3b262f58a21a_27", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_3b262f58a21a_27 (x : Evidence) :
    review check_3b262f58a21a_27 x = .follow ↔ supported check_3b262f58a21a_27 x :=
  supported_iff check_3b262f58a21a_27 x
example : tests check_3b262f58a21a_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第二十一条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定；
法律法规转致
-/
def check_16098b8f2cf0_21 : Rule := ⟨"16098b8f2cf0_21", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_16098b8f2cf0_21 (x : Evidence) :
    review check_16098b8f2cf0_21 x = .follow ↔ supported check_16098b8f2cf0_21 x :=
  supported_iff check_16098b8f2cf0_21 x
example : tests check_16098b8f2cf0_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16098b8f2cf0_24 : Rule := ⟨"16098b8f2cf0_24", .criminal, "构成犯罪的"⟩
theorem rule_16098b8f2cf0_24 (x : Evidence) :
    review check_16098b8f2cf0_24 x = .criminal ↔ supported check_16098b8f2cf0_24 x :=
  supported_iff check_16098b8f2cf0_24 x
example : tests check_16098b8f2cf0_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98cb4917326c_39 : Rule := ⟨"98cb4917326c_39", .criminal, "构成犯罪的"⟩
theorem rule_98cb4917326c_39 (x : Evidence) :
    review check_98cb4917326c_39 x = .criminal ↔ supported check_98cb4917326c_39 x :=
  supported_iff check_98cb4917326c_39 x
example : tests check_98cb4917326c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c79171b821f6_42 : Rule := ⟨"c79171b821f6_42", .criminal, "构成犯罪的"⟩
theorem rule_c79171b821f6_42 (x : Evidence) :
    review check_c79171b821f6_42 x = .criminal ↔ supported check_c79171b821f6_42 x :=
  supported_iff check_c79171b821f6_42 x
example : tests check_c79171b821f6_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67eb48eeb82e_42 : Rule := ⟨"67eb48eeb82e_42", .criminal, "构成犯罪的"⟩
theorem rule_67eb48eeb82e_42 (x : Evidence) :
    review check_67eb48eeb82e_42 x = .criminal ↔ supported check_67eb48eeb82e_42 x :=
  supported_iff check_67eb48eeb82e_42 x
example : tests check_67eb48eeb82e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2abe3c5e78cf_36 : Rule := ⟨"2abe3c5e78cf_36", .criminal, "构成犯罪的"⟩
theorem rule_2abe3c5e78cf_36 (x : Evidence) :
    review check_2abe3c5e78cf_36 x = .criminal ↔ supported check_2abe3c5e78cf_36 x :=
  supported_iff check_2abe3c5e78cf_36 x
example : tests check_2abe3c5e78cf_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第四十九条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_44290cc1c61a_49 : Rule := ⟨"44290cc1c61a_49", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_44290cc1c61a_49 (x : Evidence) :
    review check_44290cc1c61a_49 x = .follow ↔ supported check_44290cc1c61a_49 x :=
  supported_iff check_44290cc1c61a_49 x
example : tests check_44290cc1c61a_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44290cc1c61a_53 : Rule := ⟨"44290cc1c61a_53", .criminal, "构成犯罪的"⟩
theorem rule_44290cc1c61a_53 (x : Evidence) :
    review check_44290cc1c61a_53 x = .criminal ↔ supported check_44290cc1c61a_53 x :=
  supported_iff check_44290cc1c61a_53 x
example : tests check_44290cc1c61a_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc82e1c760da_32 : Rule := ⟨"bc82e1c760da_32", .criminal, "构成犯罪的"⟩
theorem rule_bc82e1c760da_32 (x : Evidence) :
    review check_bc82e1c760da_32 x = .criminal ↔ supported check_bc82e1c760da_32 x :=
  supported_iff check_bc82e1c760da_32 x
example : tests check_bc82e1c760da_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21b60e3b6c96_35 : Rule := ⟨"21b60e3b6c96_35", .criminal, "构成犯罪的"⟩
theorem rule_21b60e3b6c96_35 (x : Evidence) :
    review check_21b60e3b6c96_35 x = .criminal ↔ supported check_21b60e3b6c96_35 x :=
  supported_iff check_21b60e3b6c96_35 x
example : tests check_21b60e3b6c96_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第二十八条（节选）　违反本条例规定，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_43be02072cd9_28 : Rule := ⟨"43be02072cd9_28", .regulations, "违反本条例规定，法律、法规有规定的"⟩
theorem rule_43be02072cd9_28 (x : Evidence) :
    review check_43be02072cd9_28 x = .follow ↔ supported check_43be02072cd9_28 x :=
  supported_iff check_43be02072cd9_28 x
example : tests check_43be02072cd9_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43be02072cd9_31 : Rule := ⟨"43be02072cd9_31", .criminal, "构成犯罪的"⟩
theorem rule_43be02072cd9_31 (x : Evidence) :
    review check_43be02072cd9_31 x = .criminal ↔ supported check_43be02072cd9_31 x :=
  supported_iff check_43be02072cd9_31 x
example : tests check_43be02072cd9_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十六条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_0211900403ca_16 : Rule := ⟨"0211900403ca_16", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_0211900403ca_16 (x : Evidence) :
    review check_0211900403ca_16 x = .follow ↔ supported check_0211900403ca_16 x :=
  supported_iff check_0211900403ca_16 x
example : tests check_0211900403ca_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0211900403ca_18 : Rule := ⟨"0211900403ca_18", .criminal, "构成犯罪的"⟩
theorem rule_0211900403ca_18 (x : Evidence) :
    review check_0211900403ca_18 x = .criminal ↔ supported check_0211900403ca_18 x :=
  supported_iff check_0211900403ca_18 x
example : tests check_0211900403ca_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《襄阳市鱼梁洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3a6efd4de5
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af7edc5a3775_17 : Rule := ⟨"af7edc5a3775_17", .criminal, "构成犯罪的"⟩
theorem rule_af7edc5a3775_17 (x : Evidence) :
    review check_af7edc5a3775_17 x = .criminal ↔ supported check_af7edc5a3775_17 x :=
  supported_iff check_af7edc5a3775_17 x
example : tests check_af7edc5a3775_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
