import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_4e55d11009e5_37 : Rule := ⟨"4e55d11009e5_37", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_4e55d11009e5_37 (x : Evidence) :
    review check_4e55d11009e5_37 x = .follow ↔ supported check_4e55d11009e5_37 x :=
  supported_iff check_4e55d11009e5_37 x
example : tests check_4e55d11009e5_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_aa4f062b9e25_31 : Rule := ⟨"aa4f062b9e25_31", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_aa4f062b9e25_31 (x : Evidence) :
    review check_aa4f062b9e25_31 x = .follow ↔ supported check_aa4f062b9e25_31 x :=
  supported_iff check_aa4f062b9e25_31 x
example : tests check_aa4f062b9e25_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_f8ee2873cc6e_25 : Rule := ⟨"f8ee2873cc6e_25", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_f8ee2873cc6e_25 (x : Evidence) :
    review check_f8ee2873cc6e_25 x = .follow ↔ supported check_f8ee2873cc6e_25 x :=
  supported_iff check_f8ee2873cc6e_25 x
example : tests check_f8ee2873cc6e_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_04718a3f0212_32 : Rule := ⟨"04718a3f0212_32", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_04718a3f0212_32 (x : Evidence) :
    review check_04718a3f0212_32 x = .follow ↔ supported check_04718a3f0212_32 x :=
  supported_iff check_04718a3f0212_32 x
example : tests check_04718a3f0212_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_adebd5adb14a_39 : Rule := ⟨"adebd5adb14a_39", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_adebd5adb14a_39 (x : Evidence) :
    review check_adebd5adb14a_39 x = .follow ↔ supported check_adebd5adb14a_39 x :=
  supported_iff check_adebd5adb14a_39 x
example : tests check_adebd5adb14a_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_d65ba0f938fb_31 : Rule := ⟨"d65ba0f938fb_31", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_d65ba0f938fb_31 (x : Evidence) :
    review check_d65ba0f938fb_31 x = .follow ↔ supported check_d65ba0f938fb_31 x :=
  supported_iff check_d65ba0f938fb_31 x
example : tests check_d65ba0f938fb_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_3a95945bff37_31 : Rule := ⟨"3a95945bff37_31", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_3a95945bff37_31 (x : Evidence) :
    review check_3a95945bff37_31 x = .follow ↔ supported check_3a95945bff37_31 x :=
  supported_iff check_3a95945bff37_31 x
example : tests check_3a95945bff37_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8ecb6571db9f_43 : Rule := ⟨"8ecb6571db9f_43", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8ecb6571db9f_43 (x : Evidence) :
    review check_8ecb6571db9f_43 x = .follow ↔ supported check_8ecb6571db9f_43 x :=
  supported_iff check_8ecb6571db9f_43 x
example : tests check_8ecb6571db9f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a1ac5bac45f4_26 : Rule := ⟨"a1ac5bac45f4_26", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a1ac5bac45f4_26 (x : Evidence) :
    review check_a1ac5bac45f4_26 x = .follow ↔ supported check_a1ac5bac45f4_26 x :=
  supported_iff check_a1ac5bac45f4_26 x
example : tests check_a1ac5bac45f4_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_810167d00c5b_31 : Rule := ⟨"810167d00c5b_31", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_810167d00c5b_31 (x : Evidence) :
    review check_810167d00c5b_31 x = .follow ↔ supported check_810167d00c5b_31 x :=
  supported_iff check_810167d00c5b_31 x
example : tests check_810167d00c5b_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第二十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_fb2863c7aff1_21 : Rule := ⟨"fb2863c7aff1_21", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_fb2863c7aff1_21 (x : Evidence) :
    review check_fb2863c7aff1_21 x = .follow ↔ supported check_fb2863c7aff1_21 x :=
  supported_iff check_fb2863c7aff1_21 x
example : tests check_fb2863c7aff1_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第五十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_93fc3bbf704f_52 : Rule := ⟨"93fc3bbf704f_52", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_93fc3bbf704f_52 (x : Evidence) :
    review check_93fc3bbf704f_52 x = .follow ↔ supported check_93fc3bbf704f_52 x :=
  supported_iff check_93fc3bbf704f_52 x
example : tests check_93fc3bbf704f_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_98f66b22d8a6_25 : Rule := ⟨"98f66b22d8a6_25", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_98f66b22d8a6_25 (x : Evidence) :
    review check_98f66b22d8a6_25 x = .follow ↔ supported check_98f66b22d8a6_25 x :=
  supported_iff check_98f66b22d8a6_25 x
example : tests check_98f66b22d8a6_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
