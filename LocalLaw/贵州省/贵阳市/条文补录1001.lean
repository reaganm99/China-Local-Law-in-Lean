import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_ced654bb83db_37 : Rule := ⟨"ced654bb83db_37", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_ced654bb83db_37 (x : Evidence) :
    review check_ced654bb83db_37 x = .follow ↔ supported check_ced654bb83db_37 x :=
  supported_iff check_ced654bb83db_37 x
example : tests check_ced654bb83db_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第三十条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_c803c10c221d_30 : Rule := ⟨"c803c10c221d_30", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_c803c10c221d_30 (x : Evidence) :
    review check_c803c10c221d_30 x = .follow ↔ supported check_c803c10c221d_30 x :=
  supported_iff check_c803c10c221d_30 x
example : tests check_c803c10c221d_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_a64842f22181_31 : Rule := ⟨"a64842f22181_31", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_a64842f22181_31 (x : Evidence) :
    review check_a64842f22181_31 x = .follow ↔ supported check_a64842f22181_31 x :=
  supported_iff check_a64842f22181_31 x
example : tests check_a64842f22181_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_bb6772669a0f_31 : Rule := ⟨"bb6772669a0f_31", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_bb6772669a0f_31 (x : Evidence) :
    review check_bb6772669a0f_31 x = .follow ↔ supported check_bb6772669a0f_31 x :=
  supported_iff check_bb6772669a0f_31 x
example : tests check_bb6772669a0f_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_5d5472d2cef0_25 : Rule := ⟨"5d5472d2cef0_25", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_5d5472d2cef0_25 (x : Evidence) :
    review check_5d5472d2cef0_25 x = .follow ↔ supported check_5d5472d2cef0_25 x :=
  supported_iff check_5d5472d2cef0_25 x
example : tests check_5d5472d2cef0_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_6f5108229b78_41 : Rule := ⟨"6f5108229b78_41", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_6f5108229b78_41 (x : Evidence) :
    review check_6f5108229b78_41 x = .follow ↔ supported check_6f5108229b78_41 x :=
  supported_iff check_6f5108229b78_41 x
example : tests check_6f5108229b78_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第三十四条（节选）　违反本规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_2ff558437581_34 : Rule := ⟨"2ff558437581_34", .regulations, "违反本规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_2ff558437581_34 (x : Evidence) :
    review check_2ff558437581_34 x = .follow ↔ supported check_2ff558437581_34 x :=
  supported_iff check_2ff558437581_34 x
example : tests check_2ff558437581_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第五十六条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_eb030e4753ed_56 : Rule := ⟨"eb030e4753ed_56", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_eb030e4753ed_56 (x : Evidence) :
    review check_eb030e4753ed_56 x = .follow ↔ supported check_eb030e4753ed_56 x :=
  supported_iff check_eb030e4753ed_56 x
example : tests check_eb030e4753ed_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_36189ff49cb2_48 : Rule := ⟨"36189ff49cb2_48", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_36189ff49cb2_48 (x : Evidence) :
    review check_36189ff49cb2_48 x = .follow ↔ supported check_36189ff49cb2_48 x :=
  supported_iff check_36189ff49cb2_48 x
example : tests check_36189ff49cb2_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_2e9920133357_48 : Rule := ⟨"2e9920133357_48", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_2e9920133357_48 (x : Evidence) :
    review check_2e9920133357_48 x = .follow ↔ supported check_2e9920133357_48 x :=
  supported_iff check_2e9920133357_48 x
example : tests check_2e9920133357_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第四十四条（节选）　违反本办法规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_660c78b131a2_44 : Rule := ⟨"660c78b131a2_44", .regulations, "违反本办法规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_660c78b131a2_44 (x : Evidence) :
    review check_660c78b131a2_44 x = .follow ↔ supported check_660c78b131a2_44 x :=
  supported_iff check_660c78b131a2_44 x
example : tests check_660c78b131a2_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三十七条（节选）　违反本规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_cc57744a5e67_37 : Rule := ⟨"cc57744a5e67_37", .regulations, "违反本规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_cc57744a5e67_37 (x : Evidence) :
    review check_cc57744a5e67_37 x = .follow ↔ supported check_cc57744a5e67_37 x :=
  supported_iff check_cc57744a5e67_37 x
example : tests check_cc57744a5e67_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第三十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_ff29260a9f8b_39 : Rule := ⟨"ff29260a9f8b_39", .regulations, "法律、法规另有规定的"⟩
theorem rule_ff29260a9f8b_39 (x : Evidence) :
    review check_ff29260a9f8b_39 x = .follow ↔ supported check_ff29260a9f8b_39 x :=
  supported_iff check_ff29260a9f8b_39 x
example : tests check_ff29260a9f8b_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_97601d8be6a2_32 : Rule := ⟨"97601d8be6a2_32", .regulations, "违反本条例规定的其他行为，法律、法规有处罚规定的"⟩
theorem rule_97601d8be6a2_32 (x : Evidence) :
    review check_97601d8be6a2_32 x = .follow ↔ supported check_97601d8be6a2_32 x :=
  supported_iff check_97601d8be6a2_32 x
example : tests check_97601d8be6a2_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
