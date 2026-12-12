import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a90b009dca9_36 : Rule := ⟨"3a90b009dca9_36", .criminal, "构成犯罪的"⟩
theorem rule_3a90b009dca9_36 (x : Evidence) :
    review check_3a90b009dca9_36 x = .criminal ↔ supported check_3a90b009dca9_36 x :=
  supported_iff check_3a90b009dca9_36 x
example : tests check_3a90b009dca9_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_3a90b009dca9_39 : Rule := ⟨"3a90b009dca9_39", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_3a90b009dca9_39 (x : Evidence) :
    review check_3a90b009dca9_39 x = .follow ↔ supported check_3a90b009dca9_39 x :=
  supported_iff check_3a90b009dca9_39 x
example : tests check_3a90b009dca9_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d5eaad957ba_32 : Rule := ⟨"4d5eaad957ba_32", .criminal, "构成犯罪的"⟩
theorem rule_4d5eaad957ba_32 (x : Evidence) :
    review check_4d5eaad957ba_32 x = .criminal ↔ supported check_4d5eaad957ba_32 x :=
  supported_iff check_4d5eaad957ba_32 x
example : tests check_4d5eaad957ba_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bd86154a2e1_29 : Rule := ⟨"8bd86154a2e1_29", .criminal, "构成犯罪的"⟩
theorem rule_8bd86154a2e1_29 (x : Evidence) :
    review check_8bd86154a2e1_29 x = .criminal ↔ supported check_8bd86154a2e1_29 x :=
  supported_iff check_8bd86154a2e1_29 x
example : tests check_8bd86154a2e1_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cde8c0d8a177_43 : Rule := ⟨"cde8c0d8a177_43", .criminal, "构成犯罪的"⟩
theorem rule_cde8c0d8a177_43 (x : Evidence) :
    review check_cde8c0d8a177_43 x = .criminal ↔ supported check_cde8c0d8a177_43 x :=
  supported_iff check_cde8c0d8a177_43 x
example : tests check_cde8c0d8a177_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6aecc2db863b_24 : Rule := ⟨"6aecc2db863b_24", .criminal, "构成犯罪的"⟩
theorem rule_6aecc2db863b_24 (x : Evidence) :
    review check_6aecc2db863b_24 x = .criminal ↔ supported check_6aecc2db863b_24 x :=
  supported_iff check_6aecc2db863b_24 x
example : tests check_6aecc2db863b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第三十三条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6aecc2db863b_33 : Rule := ⟨"6aecc2db863b_33", .regulations, "对违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_6aecc2db863b_33 (x : Evidence) :
    review check_6aecc2db863b_33 x = .follow ↔ supported check_6aecc2db863b_33 x :=
  supported_iff check_6aecc2db863b_33 x
example : tests check_6aecc2db863b_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e2179c0ff4c_28 : Rule := ⟨"0e2179c0ff4c_28", .criminal, "构成犯罪的"⟩
theorem rule_0e2179c0ff4c_28 (x : Evidence) :
    review check_0e2179c0ff4c_28 x = .criminal ↔ supported check_0e2179c0ff4c_28 x :=
  supported_iff check_0e2179c0ff4c_28 x
example : tests check_0e2179c0ff4c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_ac6330a8d3fd_24 : Rule := ⟨"ac6330a8d3fd_24", .regulations, "违反本条例规定的其他行为，法律、法规另有规定的"⟩
theorem rule_ac6330a8d3fd_24 (x : Evidence) :
    review check_ac6330a8d3fd_24 x = .follow ↔ supported check_ac6330a8d3fd_24 x :=
  supported_iff check_ac6330a8d3fd_24 x
example : tests check_ac6330a8d3fd_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f63ef00251ed_38 : Rule := ⟨"f63ef00251ed_38", .criminal, "构成犯罪的"⟩
theorem rule_f63ef00251ed_38 (x : Evidence) :
    review check_f63ef00251ed_38 x = .criminal ↔ supported check_f63ef00251ed_38 x :=
  supported_iff check_f63ef00251ed_38 x
example : tests check_f63ef00251ed_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c421be4ed2c_31 : Rule := ⟨"6c421be4ed2c_31", .criminal, "构成犯罪的"⟩
theorem rule_6c421be4ed2c_31 (x : Evidence) :
    review check_6c421be4ed2c_31 x = .criminal ↔ supported check_6c421be4ed2c_31 x :=
  supported_iff check_6c421be4ed2c_31 x
example : tests check_6c421be4ed2c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c421be4ed2c_35 : Rule := ⟨"6c421be4ed2c_35", .criminal, "构成犯罪的"⟩
theorem rule_6c421be4ed2c_35 (x : Evidence) :
    review check_6c421be4ed2c_35 x = .criminal ↔ supported check_6c421be4ed2c_35 x :=
  supported_iff check_6c421be4ed2c_35 x
example : tests check_6c421be4ed2c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c421be4ed2c_36 : Rule := ⟨"6c421be4ed2c_36", .criminal, "构成犯罪的"⟩
theorem rule_6c421be4ed2c_36 (x : Evidence) :
    review check_6c421be4ed2c_36 x = .criminal ↔ supported check_6c421be4ed2c_36 x :=
  supported_iff check_6c421be4ed2c_36 x
example : tests check_6c421be4ed2c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7715a93d7ca0_33 : Rule := ⟨"7715a93d7ca0_33", .criminal, "构成犯罪的"⟩
theorem rule_7715a93d7ca0_33 (x : Evidence) :
    review check_7715a93d7ca0_33 x = .criminal ↔ supported check_7715a93d7ca0_33 x :=
  supported_iff check_7715a93d7ca0_33 x
example : tests check_7715a93d7ca0_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_b1d9a93b99b6_31 : Rule := ⟨"b1d9a93b99b6_31", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_b1d9a93b99b6_31 (x : Evidence) :
    review check_b1d9a93b99b6_31 x = .follow ↔ supported check_b1d9a93b99b6_31 x :=
  supported_iff check_b1d9a93b99b6_31 x
example : tests check_b1d9a93b99b6_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aab4eb1745e5_23 : Rule := ⟨"aab4eb1745e5_23", .criminal, "构成犯罪的"⟩
theorem rule_aab4eb1745e5_23 (x : Evidence) :
    review check_aab4eb1745e5_23 x = .criminal ↔ supported check_aab4eb1745e5_23 x :=
  supported_iff check_aab4eb1745e5_23 x
example : tests check_aab4eb1745e5_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aab4eb1745e5_27 : Rule := ⟨"aab4eb1745e5_27", .criminal, "构成犯罪的"⟩
theorem rule_aab4eb1745e5_27 (x : Evidence) :
    review check_aab4eb1745e5_27 x = .criminal ↔ supported check_aab4eb1745e5_27 x :=
  supported_iff check_aab4eb1745e5_27 x
example : tests check_aab4eb1745e5_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_aab4eb1745e5_28 : Rule := ⟨"aab4eb1745e5_28", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_aab4eb1745e5_28 (x : Evidence) :
    review check_aab4eb1745e5_28 x = .follow ↔ supported check_aab4eb1745e5_28 x :=
  supported_iff check_aab4eb1745e5_28 x
example : tests check_aab4eb1745e5_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9bfc578c8ab_35 : Rule := ⟨"c9bfc578c8ab_35", .criminal, "构成犯罪的"⟩
theorem rule_c9bfc578c8ab_35 (x : Evidence) :
    review check_c9bfc578c8ab_35 x = .criminal ↔ supported check_c9bfc578c8ab_35 x :=
  supported_iff check_c9bfc578c8ab_35 x
example : tests check_c9bfc578c8ab_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a026e843f07_26 : Rule := ⟨"3a026e843f07_26", .criminal, "构成犯罪的"⟩
theorem rule_3a026e843f07_26 (x : Evidence) :
    review check_3a026e843f07_26 x = .criminal ↔ supported check_3a026e843f07_26 x :=
  supported_iff check_3a026e843f07_26 x
example : tests check_3a026e843f07_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第二十一条（节选）　违反本规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_ca3c3155b874_21 : Rule := ⟨"ca3c3155b874_21", .regulations, "违反本规定的行为，法律、法规已有规定的"⟩
theorem rule_ca3c3155b874_21 (x : Evidence) :
    review check_ca3c3155b874_21 x = .follow ↔ supported check_ca3c3155b874_21 x :=
  supported_iff check_ca3c3155b874_21 x
example : tests check_ca3c3155b874_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
