import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ca7e241896f9_42 : Rule := ⟨"ca7e241896f9_42", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_ca7e241896f9_42 (x : Evidence) :
    review check_ca7e241896f9_42 x = .follow ↔ supported check_ca7e241896f9_42 x :=
  supported_iff check_ca7e241896f9_42 x
example : tests check_ca7e241896f9_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_aeb4c8f906f4_36 : Rule := ⟨"aeb4c8f906f4_36", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_aeb4c8f906f4_36 (x : Evidence) :
    review check_aeb4c8f906f4_36 x = .follow ↔ supported check_aeb4c8f906f4_36 x :=
  supported_iff check_aeb4c8f906f4_36 x
example : tests check_aeb4c8f906f4_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aeb4c8f906f4_39 : Rule := ⟨"aeb4c8f906f4_39", .criminal, "构成犯罪的"⟩
theorem rule_aeb4c8f906f4_39 (x : Evidence) :
    review check_aeb4c8f906f4_39 x = .criminal ↔ supported check_aeb4c8f906f4_39 x :=
  supported_iff check_aeb4c8f906f4_39 x
example : tests check_aeb4c8f906f4_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2856aecad94c_50 : Rule := ⟨"2856aecad94c_50", .criminal, "构成犯罪的"⟩
theorem rule_2856aecad94c_50 (x : Evidence) :
    review check_2856aecad94c_50 x = .criminal ↔ supported check_2856aecad94c_50 x :=
  supported_iff check_2856aecad94c_50 x
example : tests check_2856aecad94c_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33061315807e_40 : Rule := ⟨"33061315807e_40", .criminal, "构成犯罪的"⟩
theorem rule_33061315807e_40 (x : Evidence) :
    review check_33061315807e_40 x = .criminal ↔ supported check_33061315807e_40 x :=
  supported_iff check_33061315807e_40 x
example : tests check_33061315807e_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33061315807e_43 : Rule := ⟨"33061315807e_43", .criminal, "构成犯罪的"⟩
theorem rule_33061315807e_43 (x : Evidence) :
    review check_33061315807e_43 x = .criminal ↔ supported check_33061315807e_43 x :=
  supported_iff check_33061315807e_43 x
example : tests check_33061315807e_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6692b44af5fb_32 : Rule := ⟨"6692b44af5fb_32", .criminal, "构成犯罪的"⟩
theorem rule_6692b44af5fb_32 (x : Evidence) :
    review check_6692b44af5fb_32 x = .criminal ↔ supported check_6692b44af5fb_32 x :=
  supported_iff check_6692b44af5fb_32 x
example : tests check_6692b44af5fb_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6692b44af5fb_33 : Rule := ⟨"6692b44af5fb_33", .criminal, "构成犯罪的"⟩
theorem rule_6692b44af5fb_33 (x : Evidence) :
    review check_6692b44af5fb_33 x = .criminal ↔ supported check_6692b44af5fb_33 x :=
  supported_iff check_6692b44af5fb_33 x
example : tests check_6692b44af5fb_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6692b44af5fb_34 : Rule := ⟨"6692b44af5fb_34", .criminal, "构成犯罪的"⟩
theorem rule_6692b44af5fb_34 (x : Evidence) :
    review check_6692b44af5fb_34 x = .criminal ↔ supported check_6692b44af5fb_34 x :=
  supported_iff check_6692b44af5fb_34 x
example : tests check_6692b44af5fb_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea0b539ec18d_46 : Rule := ⟨"ea0b539ec18d_46", .criminal, "构成犯罪的"⟩
theorem rule_ea0b539ec18d_46 (x : Evidence) :
    review check_ea0b539ec18d_46 x = .criminal ↔ supported check_ea0b539ec18d_46 x :=
  supported_iff check_ea0b539ec18d_46 x
example : tests check_ea0b539ec18d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_525242599ec7_40 : Rule := ⟨"525242599ec7_40", .criminal, "构成犯罪的"⟩
theorem rule_525242599ec7_40 (x : Evidence) :
    review check_525242599ec7_40 x = .criminal ↔ supported check_525242599ec7_40 x :=
  supported_iff check_525242599ec7_40 x
example : tests check_525242599ec7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_525242599ec7_41 : Rule := ⟨"525242599ec7_41", .criminal, "构成犯罪的"⟩
theorem rule_525242599ec7_41 (x : Evidence) :
    review check_525242599ec7_41 x = .criminal ↔ supported check_525242599ec7_41 x :=
  supported_iff check_525242599ec7_41 x
example : tests check_525242599ec7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8259e09b21f0_43 : Rule := ⟨"8259e09b21f0_43", .criminal, "构成犯罪的"⟩
theorem rule_8259e09b21f0_43 (x : Evidence) :
    review check_8259e09b21f0_43 x = .criminal ↔ supported check_8259e09b21f0_43 x :=
  supported_iff check_8259e09b21f0_43 x
example : tests check_8259e09b21f0_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15f3f914075c_44 : Rule := ⟨"15f3f914075c_44", .criminal, "构成犯罪的"⟩
theorem rule_15f3f914075c_44 (x : Evidence) :
    review check_15f3f914075c_44 x = .criminal ↔ supported check_15f3f914075c_44 x :=
  supported_iff check_15f3f914075c_44 x
example : tests check_15f3f914075c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1da674b2f354_36 : Rule := ⟨"1da674b2f354_36", .criminal, "构成犯罪的"⟩
theorem rule_1da674b2f354_36 (x : Evidence) :
    review check_1da674b2f354_36 x = .criminal ↔ supported check_1da674b2f354_36 x :=
  supported_iff check_1da674b2f354_36 x
example : tests check_1da674b2f354_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第二十三条（节选）　违反本条例的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_8f6298c8bfef_23 : Rule := ⟨"8f6298c8bfef_23", .administrative, "违反本条例的行为，法律、行政法规有处罚规定的"⟩
theorem rule_8f6298c8bfef_23 (x : Evidence) :
    review check_8f6298c8bfef_23 x = .follow ↔ supported check_8f6298c8bfef_23 x :=
  supported_iff check_8f6298c8bfef_23 x
example : tests check_8f6298c8bfef_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98067b9f4748_24 : Rule := ⟨"98067b9f4748_24", .criminal, "构成犯罪的"⟩
theorem rule_98067b9f4748_24 (x : Evidence) :
    review check_98067b9f4748_24 x = .criminal ↔ supported check_98067b9f4748_24 x :=
  supported_iff check_98067b9f4748_24 x
example : tests check_98067b9f4748_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a22419e101fd_33 : Rule := ⟨"a22419e101fd_33", .criminal, "构成犯罪的"⟩
theorem rule_a22419e101fd_33 (x : Evidence) :
    review check_a22419e101fd_33 x = .criminal ↔ supported check_a22419e101fd_33 x :=
  supported_iff check_a22419e101fd_33 x
example : tests check_a22419e101fd_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_a5cdea476cfb_25 : Rule := ⟨"a5cdea476cfb_25", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_a5cdea476cfb_25 (x : Evidence) :
    review check_a5cdea476cfb_25 x = .follow ↔ supported check_a5cdea476cfb_25 x :=
  supported_iff check_a5cdea476cfb_25 x
example : tests check_a5cdea476cfb_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5cdea476cfb_28 : Rule := ⟨"a5cdea476cfb_28", .criminal, "构成犯罪的"⟩
theorem rule_a5cdea476cfb_28 (x : Evidence) :
    review check_a5cdea476cfb_28 x = .criminal ↔ supported check_a5cdea476cfb_28 x :=
  supported_iff check_a5cdea476cfb_28 x
example : tests check_a5cdea476cfb_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10e746c3e530_55 : Rule := ⟨"10e746c3e530_55", .criminal, "构成犯罪的"⟩
theorem rule_10e746c3e530_55 (x : Evidence) :
    review check_10e746c3e530_55 x = .criminal ↔ supported check_10e746c3e530_55 x :=
  supported_iff check_10e746c3e530_55 x
example : tests check_10e746c3e530_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10e746c3e530_56 : Rule := ⟨"10e746c3e530_56", .criminal, "构成犯罪的"⟩
theorem rule_10e746c3e530_56 (x : Evidence) :
    review check_10e746c3e530_56 x = .criminal ↔ supported check_10e746c3e530_56 x :=
  supported_iff check_10e746c3e530_56 x
example : tests check_10e746c3e530_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4379b9a28128_49 : Rule := ⟨"4379b9a28128_49", .criminal, "构成犯罪的"⟩
theorem rule_4379b9a28128_49 (x : Evidence) :
    review check_4379b9a28128_49 x = .criminal ↔ supported check_4379b9a28128_49 x :=
  supported_iff check_4379b9a28128_49 x
example : tests check_4379b9a28128_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4379b9a28128_50 : Rule := ⟨"4379b9a28128_50", .criminal, "构成犯罪的"⟩
theorem rule_4379b9a28128_50 (x : Evidence) :
    review check_4379b9a28128_50 x = .criminal ↔ supported check_4379b9a28128_50 x :=
  supported_iff check_4379b9a28128_50 x
example : tests check_4379b9a28128_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a0c77326696_62 : Rule := ⟨"4a0c77326696_62", .criminal, "构成犯罪的"⟩
theorem rule_4a0c77326696_62 (x : Evidence) :
    review check_4a0c77326696_62 x = .criminal ↔ supported check_4a0c77326696_62 x :=
  supported_iff check_4a0c77326696_62 x
example : tests check_4a0c77326696_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a0c77326696_63 : Rule := ⟨"4a0c77326696_63", .criminal, "构成犯罪的"⟩
theorem rule_4a0c77326696_63 (x : Evidence) :
    review check_4a0c77326696_63 x = .criminal ↔ supported check_4a0c77326696_63 x :=
  supported_iff check_4a0c77326696_63 x
example : tests check_4a0c77326696_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3c20823b84a_69 : Rule := ⟨"f3c20823b84a_69", .criminal, "构成犯罪的"⟩
theorem rule_f3c20823b84a_69 (x : Evidence) :
    review check_f3c20823b84a_69 x = .criminal ↔ supported check_f3c20823b84a_69 x :=
  supported_iff check_f3c20823b84a_69 x
example : tests check_f3c20823b84a_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3c20823b84a_70 : Rule := ⟨"f3c20823b84a_70", .criminal, "构成犯罪的"⟩
theorem rule_f3c20823b84a_70 (x : Evidence) :
    review check_f3c20823b84a_70 x = .criminal ↔ supported check_f3c20823b84a_70 x :=
  supported_iff check_f3c20823b84a_70 x
example : tests check_f3c20823b84a_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21f017c20b8f_27 : Rule := ⟨"21f017c20b8f_27", .criminal, "构成犯罪的"⟩
theorem rule_21f017c20b8f_27 (x : Evidence) :
    review check_21f017c20b8f_27 x = .criminal ↔ supported check_21f017c20b8f_27 x :=
  supported_iff check_21f017c20b8f_27 x
example : tests check_21f017c20b8f_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_21f017c20b8f_28 : Rule := ⟨"21f017c20b8f_28", .criminal, "构成犯罪的"⟩
theorem rule_21f017c20b8f_28 (x : Evidence) :
    review check_21f017c20b8f_28 x = .criminal ↔ supported check_21f017c20b8f_28 x :=
  supported_iff check_21f017c20b8f_28 x
example : tests check_21f017c20b8f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六十一条（节选）　违反本办法规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_06da40a84176_61 : Rule := ⟨"06da40a84176_61", .administrative, "违反本办法规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_06da40a84176_61 (x : Evidence) :
    review check_06da40a84176_61 x = .follow ↔ supported check_06da40a84176_61 x :=
  supported_iff check_06da40a84176_61 x
example : tests check_06da40a84176_61 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfad5a081c20_37 : Rule := ⟨"dfad5a081c20_37", .criminal, "构成犯罪的"⟩
theorem rule_dfad5a081c20_37 (x : Evidence) :
    review check_dfad5a081c20_37 x = .criminal ↔ supported check_dfad5a081c20_37 x :=
  supported_iff check_dfad5a081c20_37 x
example : tests check_dfad5a081c20_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b050fcd417b2_60 : Rule := ⟨"b050fcd417b2_60", .criminal, "构成犯罪的"⟩
theorem rule_b050fcd417b2_60 (x : Evidence) :
    review check_b050fcd417b2_60 x = .criminal ↔ supported check_b050fcd417b2_60 x :=
  supported_iff check_b050fcd417b2_60 x
example : tests check_b050fcd417b2_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b050fcd417b2_61 : Rule := ⟨"b050fcd417b2_61", .criminal, "构成犯罪的"⟩
theorem rule_b050fcd417b2_61 (x : Evidence) :
    review check_b050fcd417b2_61 x = .criminal ↔ supported check_b050fcd417b2_61 x :=
  supported_iff check_b050fcd417b2_61 x
example : tests check_b050fcd417b2_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第六十二条（节选）　违反本办法的其他行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_b050fcd417b2_62 : Rule := ⟨"b050fcd417b2_62", .administrative, "违反本办法的其他行为，法律、行政法规已有规定的"⟩
theorem rule_b050fcd417b2_62 (x : Evidence) :
    review check_b050fcd417b2_62 x = .follow ↔ supported check_b050fcd417b2_62 x :=
  supported_iff check_b050fcd417b2_62 x
example : tests check_b050fcd417b2_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6fb228e6e27c_35 : Rule := ⟨"6fb228e6e27c_35", .criminal, "构成犯罪的"⟩
theorem rule_6fb228e6e27c_35 (x : Evidence) :
    review check_6fb228e6e27c_35 x = .criminal ↔ supported check_6fb228e6e27c_35 x :=
  supported_iff check_6fb228e6e27c_35 x
example : tests check_6fb228e6e27c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第三十一条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c2d07e3a94ca_31 : Rule := ⟨"c2d07e3a94ca_31", .administrative, "违反本办法规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_c2d07e3a94ca_31 (x : Evidence) :
    review check_c2d07e3a94ca_31 x = .follow ↔ supported check_c2d07e3a94ca_31 x :=
  supported_iff check_c2d07e3a94ca_31 x
example : tests check_c2d07e3a94ca_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第四十六条（节选）　违反本办法规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_df3cae04d503_46 : Rule := ⟨"df3cae04d503_46", .regulations, "违反本办法规定的行为，法律、法规有处罚规定的"⟩
theorem rule_df3cae04d503_46 (x : Evidence) :
    review check_df3cae04d503_46 x = .follow ↔ supported check_df3cae04d503_46 x :=
  supported_iff check_df3cae04d503_46 x
example : tests check_df3cae04d503_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第二十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_21a7bf31c675_23 : Rule := ⟨"21a7bf31c675_23", .regulations, "法律、法规另有规定的"⟩
theorem rule_21a7bf31c675_23 (x : Evidence) :
    review check_21a7bf31c675_23 x = .follow ↔ supported check_21a7bf31c675_23 x :=
  supported_iff check_21a7bf31c675_23 x
example : tests check_21a7bf31c675_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a0f29f0a6fec_39 : Rule := ⟨"a0f29f0a6fec_39", .judicial, "构成犯罪的"⟩
theorem rule_a0f29f0a6fec_39 (x : Evidence) :
    review check_a0f29f0a6fec_39 x = .judicial ↔ supported check_a0f29f0a6fec_39 x :=
  supported_iff check_a0f29f0a6fec_39 x
example : tests check_a0f29f0a6fec_39 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第四十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_a0f29f0a6fec_40 : Rule := ⟨"a0f29f0a6fec_40", .judicial, "构成犯罪的"⟩
theorem rule_a0f29f0a6fec_40 (x : Evidence) :
    review check_a0f29f0a6fec_40 x = .judicial ↔ supported check_a0f29f0a6fec_40 x :=
  supported_iff check_a0f29f0a6fec_40 x
example : tests check_a0f29f0a6fec_40 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47495c5b81e5_23 : Rule := ⟨"47495c5b81e5_23", .criminal, "构成犯罪的"⟩
theorem rule_47495c5b81e5_23 (x : Evidence) :
    review check_47495c5b81e5_23 x = .criminal ↔ supported check_47495c5b81e5_23 x :=
  supported_iff check_47495c5b81e5_23 x
example : tests check_47495c5b81e5_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第五十五条（节选）　违反本办法规定的其他行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_c7cf16e358ea_55 : Rule := ⟨"c7cf16e358ea_55", .administrative, "违反本办法规定的其他行为，法律、行政法规有处罚规定的"⟩
theorem rule_c7cf16e358ea_55 (x : Evidence) :
    review check_c7cf16e358ea_55 x = .follow ↔ supported check_c7cf16e358ea_55 x :=
  supported_iff check_c7cf16e358ea_55 x
example : tests check_c7cf16e358ea_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4ff5d87c899_66 : Rule := ⟨"d4ff5d87c899_66", .criminal, "构成犯罪的"⟩
theorem rule_d4ff5d87c899_66 (x : Evidence) :
    review check_d4ff5d87c899_66 x = .criminal ↔ supported check_d4ff5d87c899_66 x :=
  supported_iff check_d4ff5d87c899_66 x
example : tests check_d4ff5d87c899_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37664d9b87a1_39 : Rule := ⟨"37664d9b87a1_39", .criminal, "构成犯罪的"⟩
theorem rule_37664d9b87a1_39 (x : Evidence) :
    review check_37664d9b87a1_39 x = .criminal ↔ supported check_37664d9b87a1_39 x :=
  supported_iff check_37664d9b87a1_39 x
example : tests check_37664d9b87a1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_0466b24a3275_29 : Rule := ⟨"0466b24a3275_29", .judicial, "构成犯罪的"⟩
theorem rule_0466b24a3275_29 (x : Evidence) :
    review check_0466b24a3275_29 x = .judicial ↔ supported check_0466b24a3275_29 x :=
  supported_iff check_0466b24a3275_29 x
example : tests check_0466b24a3275_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第五十四条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_6b7d01b36648_54 : Rule := ⟨"6b7d01b36648_54", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_6b7d01b36648_54 (x : Evidence) :
    review check_6b7d01b36648_54 x = .follow ↔ supported check_6b7d01b36648_54 x :=
  supported_iff check_6b7d01b36648_54 x
example : tests check_6b7d01b36648_54 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b7d01b36648_58 : Rule := ⟨"6b7d01b36648_58", .criminal, "构成犯罪的"⟩
theorem rule_6b7d01b36648_58 (x : Evidence) :
    review check_6b7d01b36648_58 x = .criminal ↔ supported check_6b7d01b36648_58 x :=
  supported_iff check_6b7d01b36648_58 x
example : tests check_6b7d01b36648_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6fcc620bbf9_52 : Rule := ⟨"d6fcc620bbf9_52", .criminal, "构成犯罪的"⟩
theorem rule_d6fcc620bbf9_52 (x : Evidence) :
    review check_d6fcc620bbf9_52 x = .criminal ↔ supported check_d6fcc620bbf9_52 x :=
  supported_iff check_d6fcc620bbf9_52 x
example : tests check_d6fcc620bbf9_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe9300b3a859_32 : Rule := ⟨"fe9300b3a859_32", .criminal, "构成犯罪的"⟩
theorem rule_fe9300b3a859_32 (x : Evidence) :
    review check_fe9300b3a859_32 x = .criminal ↔ supported check_fe9300b3a859_32 x :=
  supported_iff check_fe9300b3a859_32 x
example : tests check_fe9300b3a859_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_73df013f4bfe_48 : Rule := ⟨"73df013f4bfe_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_73df013f4bfe_48 (x : Evidence) :
    review check_73df013f4bfe_48 x = .follow ↔ supported check_73df013f4bfe_48 x :=
  supported_iff check_73df013f4bfe_48 x
example : tests check_73df013f4bfe_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73df013f4bfe_49 : Rule := ⟨"73df013f4bfe_49", .criminal, "构成犯罪的"⟩
theorem rule_73df013f4bfe_49 (x : Evidence) :
    review check_73df013f4bfe_49 x = .criminal ↔ supported check_73df013f4bfe_49 x :=
  supported_iff check_73df013f4bfe_49 x
example : tests check_73df013f4bfe_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a87929740bc3_50 : Rule := ⟨"a87929740bc3_50", .criminal, "构成犯罪的"⟩
theorem rule_a87929740bc3_50 (x : Evidence) :
    review check_a87929740bc3_50 x = .criminal ↔ supported check_a87929740bc3_50 x :=
  supported_iff check_a87929740bc3_50 x
example : tests check_a87929740bc3_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_88d50fc3e043_36 : Rule := ⟨"88d50fc3e043_36", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_88d50fc3e043_36 (x : Evidence) :
    review check_88d50fc3e043_36 x = .follow ↔ supported check_88d50fc3e043_36 x :=
  supported_iff check_88d50fc3e043_36 x
example : tests check_88d50fc3e043_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5ccae2ed23d_30 : Rule := ⟨"a5ccae2ed23d_30", .criminal, "构成犯罪的"⟩
theorem rule_a5ccae2ed23d_30 (x : Evidence) :
    review check_a5ccae2ed23d_30 x = .criminal ↔ supported check_a5ccae2ed23d_30 x :=
  supported_iff check_a5ccae2ed23d_30 x
example : tests check_a5ccae2ed23d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_673cae17021f_40 : Rule := ⟨"673cae17021f_40", .criminal, "构成犯罪的"⟩
theorem rule_673cae17021f_40 (x : Evidence) :
    review check_673cae17021f_40 x = .criminal ↔ supported check_673cae17021f_40 x :=
  supported_iff check_673cae17021f_40 x
example : tests check_673cae17021f_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f407cb3cd8e6_25 : Rule := ⟨"f407cb3cd8e6_25", .criminal, "构成犯罪的"⟩
theorem rule_f407cb3cd8e6_25 (x : Evidence) :
    review check_f407cb3cd8e6_25 x = .criminal ↔ supported check_f407cb3cd8e6_25 x :=
  supported_iff check_f407cb3cd8e6_25 x
example : tests check_f407cb3cd8e6_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_355d2b53d59e_60 : Rule := ⟨"355d2b53d59e_60", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_355d2b53d59e_60 (x : Evidence) :
    review check_355d2b53d59e_60 x = .follow ↔ supported check_355d2b53d59e_60 x :=
  supported_iff check_355d2b53d59e_60 x
example : tests check_355d2b53d59e_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_355d2b53d59e_65 : Rule := ⟨"355d2b53d59e_65", .criminal, "构成犯罪的"⟩
theorem rule_355d2b53d59e_65 (x : Evidence) :
    review check_355d2b53d59e_65 x = .criminal ↔ supported check_355d2b53d59e_65 x :=
  supported_iff check_355d2b53d59e_65 x
example : tests check_355d2b53d59e_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74002ef5e9ea_26 : Rule := ⟨"74002ef5e9ea_26", .criminal, "构成犯罪的"⟩
theorem rule_74002ef5e9ea_26 (x : Evidence) :
    review check_74002ef5e9ea_26 x = .criminal ↔ supported check_74002ef5e9ea_26 x :=
  supported_iff check_74002ef5e9ea_26 x
example : tests check_74002ef5e9ea_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d11045ed66cf_68 : Rule := ⟨"d11045ed66cf_68", .criminal, "构成犯罪的"⟩
theorem rule_d11045ed66cf_68 (x : Evidence) :
    review check_d11045ed66cf_68 x = .criminal ↔ supported check_d11045ed66cf_68 x :=
  supported_iff check_d11045ed66cf_68 x
example : tests check_d11045ed66cf_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f59bb485620d_46 : Rule := ⟨"f59bb485620d_46", .criminal, "构成犯罪的"⟩
theorem rule_f59bb485620d_46 (x : Evidence) :
    review check_f59bb485620d_46 x = .criminal ↔ supported check_f59bb485620d_46 x :=
  supported_iff check_f59bb485620d_46 x
example : tests check_f59bb485620d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f59bb485620d_50 : Rule := ⟨"f59bb485620d_50", .criminal, "构成犯罪的"⟩
theorem rule_f59bb485620d_50 (x : Evidence) :
    review check_f59bb485620d_50 x = .criminal ↔ supported check_f59bb485620d_50 x :=
  supported_iff check_f59bb485620d_50 x
example : tests check_f59bb485620d_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c10d2f0eeb1_36 : Rule := ⟨"0c10d2f0eeb1_36", .criminal, "构成犯罪的"⟩
theorem rule_0c10d2f0eeb1_36 (x : Evidence) :
    review check_0c10d2f0eeb1_36 x = .criminal ↔ supported check_0c10d2f0eeb1_36 x :=
  supported_iff check_0c10d2f0eeb1_36 x
example : tests check_0c10d2f0eeb1_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第六十条（节选）　违反本条例规定，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_06a1ef19c08b_60 : Rule := ⟨"06a1ef19c08b_60", .administrative, "违反本条例规定，法律、行政法规有处罚规定的"⟩
theorem rule_06a1ef19c08b_60 (x : Evidence) :
    review check_06a1ef19c08b_60 x = .follow ↔ supported check_06a1ef19c08b_60 x :=
  supported_iff check_06a1ef19c08b_60 x
example : tests check_06a1ef19c08b_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d4de8d3b67a_32 : Rule := ⟨"5d4de8d3b67a_32", .criminal, "构成犯罪的"⟩
theorem rule_5d4de8d3b67a_32 (x : Evidence) :
    review check_5d4de8d3b67a_32 x = .criminal ↔ supported check_5d4de8d3b67a_32 x :=
  supported_iff check_5d4de8d3b67a_32 x
example : tests check_5d4de8d3b67a_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d4de8d3b67a_33 : Rule := ⟨"5d4de8d3b67a_33", .criminal, "构成犯罪的"⟩
theorem rule_5d4de8d3b67a_33 (x : Evidence) :
    review check_5d4de8d3b67a_33 x = .criminal ↔ supported check_5d4de8d3b67a_33 x :=
  supported_iff check_5d4de8d3b67a_33 x
example : tests check_5d4de8d3b67a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d4de8d3b67a_35 : Rule := ⟨"5d4de8d3b67a_35", .criminal, "构成犯罪的"⟩
theorem rule_5d4de8d3b67a_35 (x : Evidence) :
    review check_5d4de8d3b67a_35 x = .criminal ↔ supported check_5d4de8d3b67a_35 x :=
  supported_iff check_5d4de8d3b67a_35 x
example : tests check_5d4de8d3b67a_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc3f6704bba5_60 : Rule := ⟨"dc3f6704bba5_60", .criminal, "构成犯罪的"⟩
theorem rule_dc3f6704bba5_60 (x : Evidence) :
    review check_dc3f6704bba5_60 x = .criminal ↔ supported check_dc3f6704bba5_60 x :=
  supported_iff check_dc3f6704bba5_60 x
example : tests check_dc3f6704bba5_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ae117306670_24 : Rule := ⟨"0ae117306670_24", .criminal, "构成犯罪的"⟩
theorem rule_0ae117306670_24 (x : Evidence) :
    review check_0ae117306670_24 x = .criminal ↔ supported check_0ae117306670_24 x :=
  supported_iff check_0ae117306670_24 x
example : tests check_0ae117306670_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c62b7ada4f1a_53 : Rule := ⟨"c62b7ada4f1a_53", .criminal, "构成犯罪的"⟩
theorem rule_c62b7ada4f1a_53 (x : Evidence) :
    review check_c62b7ada4f1a_53 x = .criminal ↔ supported check_c62b7ada4f1a_53 x :=
  supported_iff check_c62b7ada4f1a_53 x
example : tests check_c62b7ada4f1a_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c62b7ada4f1a_54 : Rule := ⟨"c62b7ada4f1a_54", .criminal, "构成犯罪的"⟩
theorem rule_c62b7ada4f1a_54 (x : Evidence) :
    review check_c62b7ada4f1a_54 x = .criminal ↔ supported check_c62b7ada4f1a_54 x :=
  supported_iff check_c62b7ada4f1a_54 x
example : tests check_c62b7ada4f1a_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_3b67ee5ada2f_2 : Rule := ⟨"3b67ee5ada2f_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_3b67ee5ada2f_2 (x : Evidence) :
    review check_3b67ee5ada2f_2 x = .follow ↔ supported check_3b67ee5ada2f_2 x :=
  supported_iff check_3b67ee5ada2f_2 x
example : tests check_3b67ee5ada2f_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_90d2ae39de53_34 : Rule := ⟨"90d2ae39de53_34", .criminal, "构成犯罪的"⟩
theorem rule_90d2ae39de53_34 (x : Evidence) :
    review check_90d2ae39de53_34 x = .criminal ↔ supported check_90d2ae39de53_34 x :=
  supported_iff check_90d2ae39de53_34 x
example : tests check_90d2ae39de53_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_138ffd036f79_45 : Rule := ⟨"138ffd036f79_45", .criminal, "构成犯罪的"⟩
theorem rule_138ffd036f79_45 (x : Evidence) :
    review check_138ffd036f79_45 x = .criminal ↔ supported check_138ffd036f79_45 x :=
  supported_iff check_138ffd036f79_45 x
example : tests check_138ffd036f79_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58cc30052bb3_36 : Rule := ⟨"58cc30052bb3_36", .criminal, "构成犯罪的"⟩
theorem rule_58cc30052bb3_36 (x : Evidence) :
    review check_58cc30052bb3_36 x = .criminal ↔ supported check_58cc30052bb3_36 x :=
  supported_iff check_58cc30052bb3_36 x
example : tests check_58cc30052bb3_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
