import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3302dcfc62a_48 : Rule := ⟨"c3302dcfc62a_48", .criminal, "构成犯罪的"⟩
theorem rule_c3302dcfc62a_48 (x : Evidence) :
    review check_c3302dcfc62a_48 x = .criminal ↔ supported check_c3302dcfc62a_48 x :=
  supported_iff check_c3302dcfc62a_48 x
example : tests check_c3302dcfc62a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e23b1d2ad508_19 : Rule := ⟨"e23b1d2ad508_19", .criminal, "构成犯罪的"⟩
theorem rule_e23b1d2ad508_19 (x : Evidence) :
    review check_e23b1d2ad508_19 x = .criminal ↔ supported check_e23b1d2ad508_19 x :=
  supported_iff check_e23b1d2ad508_19 x
example : tests check_e23b1d2ad508_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e5821c84c33_41 : Rule := ⟨"5e5821c84c33_41", .criminal, "构成犯罪的"⟩
theorem rule_5e5821c84c33_41 (x : Evidence) :
    review check_5e5821c84c33_41 x = .criminal ↔ supported check_5e5821c84c33_41 x :=
  supported_iff check_5e5821c84c33_41 x
example : tests check_5e5821c84c33_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_219fd1f3191a_30 : Rule := ⟨"219fd1f3191a_30", .criminal, "构成犯罪的"⟩
theorem rule_219fd1f3191a_30 (x : Evidence) :
    review check_219fd1f3191a_30 x = .criminal ↔ supported check_219fd1f3191a_30 x :=
  supported_iff check_219fd1f3191a_30 x
example : tests check_219fd1f3191a_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f521d3dd0251_32 : Rule := ⟨"f521d3dd0251_32", .criminal, "构成犯罪的"⟩
theorem rule_f521d3dd0251_32 (x : Evidence) :
    review check_f521d3dd0251_32 x = .criminal ↔ supported check_f521d3dd0251_32 x :=
  supported_iff check_f521d3dd0251_32 x
example : tests check_f521d3dd0251_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57ba10c74ad3_40 : Rule := ⟨"57ba10c74ad3_40", .criminal, "构成犯罪的"⟩
theorem rule_57ba10c74ad3_40 (x : Evidence) :
    review check_57ba10c74ad3_40 x = .criminal ↔ supported check_57ba10c74ad3_40 x :=
  supported_iff check_57ba10c74ad3_40 x
example : tests check_57ba10c74ad3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e3948ef8961_38 : Rule := ⟨"8e3948ef8961_38", .criminal, "构成犯罪的"⟩
theorem rule_8e3948ef8961_38 (x : Evidence) :
    review check_8e3948ef8961_38 x = .criminal ↔ supported check_8e3948ef8961_38 x :=
  supported_iff check_8e3948ef8961_38 x
example : tests check_8e3948ef8961_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_913cf19ad073_31 : Rule := ⟨"913cf19ad073_31", .criminal, "构成犯罪的"⟩
theorem rule_913cf19ad073_31 (x : Evidence) :
    review check_913cf19ad073_31 x = .criminal ↔ supported check_913cf19ad073_31 x :=
  supported_iff check_913cf19ad073_31 x
example : tests check_913cf19ad073_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
