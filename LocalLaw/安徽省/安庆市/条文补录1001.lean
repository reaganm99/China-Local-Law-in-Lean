import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f379102c28b8_26 : Rule := ⟨"f379102c28b8_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f379102c28b8_26 (x : Evidence) :
    review check_f379102c28b8_26 x = .follow ↔ supported check_f379102c28b8_26 x :=
  supported_iff check_f379102c28b8_26 x
example : tests check_f379102c28b8_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7cdc6358b6c6_44 : Rule := ⟨"7cdc6358b6c6_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7cdc6358b6c6_44 (x : Evidence) :
    review check_7cdc6358b6c6_44 x = .follow ↔ supported check_7cdc6358b6c6_44 x :=
  supported_iff check_7cdc6358b6c6_44 x
example : tests check_7cdc6358b6c6_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_1e79e6de61e2_27 : Rule := ⟨"1e79e6de61e2_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1e79e6de61e2_27 (x : Evidence) :
    review check_1e79e6de61e2_27 x = .follow ↔ supported check_1e79e6de61e2_27 x :=
  supported_iff check_1e79e6de61e2_27 x
example : tests check_1e79e6de61e2_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_469875f9e9c1_33 : Rule := ⟨"469875f9e9c1_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_469875f9e9c1_33 (x : Evidence) :
    review check_469875f9e9c1_33 x = .follow ↔ supported check_469875f9e9c1_33 x :=
  supported_iff check_469875f9e9c1_33 x
example : tests check_469875f9e9c1_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_469875f9e9c1_36 : Rule := ⟨"469875f9e9c1_36", .criminal, "构成犯罪的"⟩
theorem rule_469875f9e9c1_36 (x : Evidence) :
    review check_469875f9e9c1_36 x = .criminal ↔ supported check_469875f9e9c1_36 x :=
  supported_iff check_469875f9e9c1_36 x
example : tests check_469875f9e9c1_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_0c9fa7fb8606_25 : Rule := ⟨"0c9fa7fb8606_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0c9fa7fb8606_25 (x : Evidence) :
    review check_0c9fa7fb8606_25 x = .follow ↔ supported check_0c9fa7fb8606_25 x :=
  supported_iff check_0c9fa7fb8606_25 x
example : tests check_0c9fa7fb8606_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e048c72abd64_42 : Rule := ⟨"e048c72abd64_42", .criminal, "构成犯罪的"⟩
theorem rule_e048c72abd64_42 (x : Evidence) :
    review check_e048c72abd64_42 x = .criminal ↔ supported check_e048c72abd64_42 x :=
  supported_iff check_e048c72abd64_42 x
example : tests check_e048c72abd64_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e048c72abd64_49 : Rule := ⟨"e048c72abd64_49", .criminal, "构成犯罪的"⟩
theorem rule_e048c72abd64_49 (x : Evidence) :
    review check_e048c72abd64_49 x = .criminal ↔ supported check_e048c72abd64_49 x :=
  supported_iff check_e048c72abd64_49 x
example : tests check_e048c72abd64_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_1477b432ceba_43 : Rule := ⟨"1477b432ceba_43", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_1477b432ceba_43 (x : Evidence) :
    review check_1477b432ceba_43 x = .follow ↔ supported check_1477b432ceba_43 x :=
  supported_iff check_1477b432ceba_43 x
example : tests check_1477b432ceba_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85609d084b91_41 : Rule := ⟨"85609d084b91_41", .criminal, "构成犯罪的"⟩
theorem rule_85609d084b91_41 (x : Evidence) :
    review check_85609d084b91_41 x = .criminal ↔ supported check_85609d084b91_41 x :=
  supported_iff check_85609d084b91_41 x
example : tests check_85609d084b91_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2460bbe74fb5_34 : Rule := ⟨"2460bbe74fb5_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2460bbe74fb5_34 (x : Evidence) :
    review check_2460bbe74fb5_34 x = .follow ↔ supported check_2460bbe74fb5_34 x :=
  supported_iff check_2460bbe74fb5_34 x
example : tests check_2460bbe74fb5_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定；
法律行政法规转致
-/
def check_610e69c3c7a6_28 : Rule := ⟨"610e69c3c7a6_28", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_610e69c3c7a6_28 (x : Evidence) :
    review check_610e69c3c7a6_28 x = .follow ↔ supported check_610e69c3c7a6_28 x :=
  supported_iff check_610e69c3c7a6_28 x
example : tests check_610e69c3c7a6_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_07686a825c98_21 : Rule := ⟨"07686a825c98_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_07686a825c98_21 (x : Evidence) :
    review check_07686a825c98_21 x = .follow ↔ supported check_07686a825c98_21 x :=
  supported_iff check_07686a825c98_21 x
example : tests check_07686a825c98_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d08131d3167d_42 : Rule := ⟨"d08131d3167d_42", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_d08131d3167d_42 (x : Evidence) :
    review check_d08131d3167d_42 x = .follow ↔ supported check_d08131d3167d_42 x :=
  supported_iff check_d08131d3167d_42 x
example : tests check_d08131d3167d_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd76dc0af5b4_29 : Rule := ⟨"fd76dc0af5b4_29", .criminal, "构成犯罪的"⟩
theorem rule_fd76dc0af5b4_29 (x : Evidence) :
    review check_fd76dc0af5b4_29 x = .criminal ↔ supported check_fd76dc0af5b4_29 x :=
  supported_iff check_fd76dc0af5b4_29 x
example : tests check_fd76dc0af5b4_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_fd76dc0af5b4_31 : Rule := ⟨"fd76dc0af5b4_31", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fd76dc0af5b4_31 (x : Evidence) :
    review check_fd76dc0af5b4_31 x = .follow ↔ supported check_fd76dc0af5b4_31 x :=
  supported_iff check_fd76dc0af5b4_31 x
example : tests check_fd76dc0af5b4_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规另有处罚规定的，从其规定；
法律法规转致
-/
def check_e3b24f71ce2e_22 : Rule := ⟨"e3b24f71ce2e_22", .regulations, "违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_e3b24f71ce2e_22 (x : Evidence) :
    review check_e3b24f71ce2e_22 x = .follow ↔ supported check_e3b24f71ce2e_22 x :=
  supported_iff check_e3b24f71ce2e_22 x
example : tests check_e3b24f71ce2e_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
