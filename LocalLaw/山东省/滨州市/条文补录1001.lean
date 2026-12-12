import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04e56690c44c_30 : Rule := ⟨"04e56690c44c_30", .criminal, "构成犯罪的"⟩
theorem rule_04e56690c44c_30 (x : Evidence) :
    review check_04e56690c44c_30 x = .criminal ↔ supported check_04e56690c44c_30 x :=
  supported_iff check_04e56690c44c_30 x
example : tests check_04e56690c44c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa8180bf238a_43 : Rule := ⟨"fa8180bf238a_43", .criminal, "构成犯罪的"⟩
theorem rule_fa8180bf238a_43 (x : Evidence) :
    review check_fa8180bf238a_43 x = .criminal ↔ supported check_fa8180bf238a_43 x :=
  supported_iff check_fa8180bf238a_43 x
example : tests check_fa8180bf238a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a942eebba908_27 : Rule := ⟨"a942eebba908_27", .criminal, "构成犯罪的"⟩
theorem rule_a942eebba908_27 (x : Evidence) :
    review check_a942eebba908_27 x = .criminal ↔ supported check_a942eebba908_27 x :=
  supported_iff check_a942eebba908_27 x
example : tests check_a942eebba908_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7656ce213235_25 : Rule := ⟨"7656ce213235_25", .criminal, "构成犯罪的"⟩
theorem rule_7656ce213235_25 (x : Evidence) :
    review check_7656ce213235_25 x = .criminal ↔ supported check_7656ce213235_25 x :=
  supported_iff check_7656ce213235_25 x
example : tests check_7656ce213235_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e613b7ffa3e3_47 : Rule := ⟨"e613b7ffa3e3_47", .criminal, "构成犯罪的"⟩
theorem rule_e613b7ffa3e3_47 (x : Evidence) :
    review check_e613b7ffa3e3_47 x = .criminal ↔ supported check_e613b7ffa3e3_47 x :=
  supported_iff check_e613b7ffa3e3_47 x
example : tests check_e613b7ffa3e3_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c9ba6bfcf7f_41 : Rule := ⟨"0c9ba6bfcf7f_41", .criminal, "构成犯罪的"⟩
theorem rule_0c9ba6bfcf7f_41 (x : Evidence) :
    review check_0c9ba6bfcf7f_41 x = .criminal ↔ supported check_0c9ba6bfcf7f_41 x :=
  supported_iff check_0c9ba6bfcf7f_41 x
example : tests check_0c9ba6bfcf7f_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2047fc9d98bc_31 : Rule := ⟨"2047fc9d98bc_31", .criminal, "构成犯罪的"⟩
theorem rule_2047fc9d98bc_31 (x : Evidence) :
    review check_2047fc9d98bc_31 x = .criminal ↔ supported check_2047fc9d98bc_31 x :=
  supported_iff check_2047fc9d98bc_31 x
example : tests check_2047fc9d98bc_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2db1b8a357d7_48 : Rule := ⟨"2db1b8a357d7_48", .criminal, "构成犯罪的"⟩
theorem rule_2db1b8a357d7_48 (x : Evidence) :
    review check_2db1b8a357d7_48 x = .criminal ↔ supported check_2db1b8a357d7_48 x :=
  supported_iff check_2db1b8a357d7_48 x
example : tests check_2db1b8a357d7_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1135f33da792_23 : Rule := ⟨"1135f33da792_23", .criminal, "构成犯罪的"⟩
theorem rule_1135f33da792_23 (x : Evidence) :
    review check_1135f33da792_23 x = .criminal ↔ supported check_1135f33da792_23 x :=
  supported_iff check_1135f33da792_23 x
example : tests check_1135f33da792_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_381d90849260_50 : Rule := ⟨"381d90849260_50", .criminal, "构成犯罪的"⟩
theorem rule_381d90849260_50 (x : Evidence) :
    review check_381d90849260_50 x = .criminal ↔ supported check_381d90849260_50 x :=
  supported_iff check_381d90849260_50 x
example : tests check_381d90849260_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f21cdff5701b_40 : Rule := ⟨"f21cdff5701b_40", .criminal, "构成犯罪的"⟩
theorem rule_f21cdff5701b_40 (x : Evidence) :
    review check_f21cdff5701b_40 x = .criminal ↔ supported check_f21cdff5701b_40 x :=
  supported_iff check_f21cdff5701b_40 x
example : tests check_f21cdff5701b_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32e6baa2528e_23 : Rule := ⟨"32e6baa2528e_23", .criminal, "构成犯罪的"⟩
theorem rule_32e6baa2528e_23 (x : Evidence) :
    review check_32e6baa2528e_23 x = .criminal ↔ supported check_32e6baa2528e_23 x :=
  supported_iff check_32e6baa2528e_23 x
example : tests check_32e6baa2528e_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c429629f25af_30 : Rule := ⟨"c429629f25af_30", .criminal, "构成犯罪的"⟩
theorem rule_c429629f25af_30 (x : Evidence) :
    review check_c429629f25af_30 x = .criminal ↔ supported check_c429629f25af_30 x :=
  supported_iff check_c429629f25af_30 x
example : tests check_c429629f25af_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c429629f25af_31 : Rule := ⟨"c429629f25af_31", .criminal, "构成犯罪的"⟩
theorem rule_c429629f25af_31 (x : Evidence) :
    review check_c429629f25af_31 x = .criminal ↔ supported check_c429629f25af_31 x :=
  supported_iff check_c429629f25af_31 x
example : tests check_c429629f25af_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d22a4a909097_19 : Rule := ⟨"d22a4a909097_19", .criminal, "构成犯罪的"⟩
theorem rule_d22a4a909097_19 (x : Evidence) :
    review check_d22a4a909097_19 x = .criminal ↔ supported check_d22a4a909097_19 x :=
  supported_iff check_d22a4a909097_19 x
example : tests check_d22a4a909097_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_292afea25931_34 : Rule := ⟨"292afea25931_34", .criminal, "构成犯罪的"⟩
theorem rule_292afea25931_34 (x : Evidence) :
    review check_292afea25931_34 x = .criminal ↔ supported check_292afea25931_34 x :=
  supported_iff check_292afea25931_34 x
example : tests check_292afea25931_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c22166a9042d_25 : Rule := ⟨"c22166a9042d_25", .criminal, "构成犯罪的"⟩
theorem rule_c22166a9042d_25 (x : Evidence) :
    review check_c22166a9042d_25 x = .criminal ↔ supported check_c22166a9042d_25 x :=
  supported_iff check_c22166a9042d_25 x
example : tests check_c22166a9042d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdce0a67b747_17 : Rule := ⟨"bdce0a67b747_17", .criminal, "构成犯罪的"⟩
theorem rule_bdce0a67b747_17 (x : Evidence) :
    review check_bdce0a67b747_17 x = .criminal ↔ supported check_bdce0a67b747_17 x :=
  supported_iff check_bdce0a67b747_17 x
example : tests check_bdce0a67b747_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
