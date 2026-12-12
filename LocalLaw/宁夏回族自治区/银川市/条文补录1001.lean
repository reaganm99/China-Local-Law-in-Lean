import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_913ff38b5243_26 : Rule := ⟨"913ff38b5243_26", .criminal, "构成犯罪的"⟩
theorem rule_913ff38b5243_26 (x : Evidence) :
    review check_913ff38b5243_26 x = .criminal ↔ supported check_913ff38b5243_26 x :=
  supported_iff check_913ff38b5243_26 x
example : tests check_913ff38b5243_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_77ce52110c66_29 : Rule := ⟨"77ce52110c66_29", .judicial, "构成犯罪的"⟩
theorem rule_77ce52110c66_29 (x : Evidence) :
    review check_77ce52110c66_29 x = .judicial ↔ supported check_77ce52110c66_29 x :=
  supported_iff check_77ce52110c66_29 x
example : tests check_77ce52110c66_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00995239f6f3_37 : Rule := ⟨"00995239f6f3_37", .criminal, "构成犯罪的"⟩
theorem rule_00995239f6f3_37 (x : Evidence) :
    review check_00995239f6f3_37 x = .criminal ↔ supported check_00995239f6f3_37 x :=
  supported_iff check_00995239f6f3_37 x
example : tests check_00995239f6f3_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00995239f6f3_40 : Rule := ⟨"00995239f6f3_40", .criminal, "构成犯罪的"⟩
theorem rule_00995239f6f3_40 (x : Evidence) :
    review check_00995239f6f3_40 x = .criminal ↔ supported check_00995239f6f3_40 x :=
  supported_iff check_00995239f6f3_40 x
example : tests check_00995239f6f3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed070bb04c60_49 : Rule := ⟨"ed070bb04c60_49", .criminal, "构成犯罪的"⟩
theorem rule_ed070bb04c60_49 (x : Evidence) :
    review check_ed070bb04c60_49 x = .criminal ↔ supported check_ed070bb04c60_49 x :=
  supported_iff check_ed070bb04c60_49 x
example : tests check_ed070bb04c60_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_4e84499d2e10_43 : Rule := ⟨"4e84499d2e10_43", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_4e84499d2e10_43 (x : Evidence) :
    review check_4e84499d2e10_43 x = .follow ↔ supported check_4e84499d2e10_43 x :=
  supported_iff check_4e84499d2e10_43 x
example : tests check_4e84499d2e10_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4e84499d2e10_44 : Rule := ⟨"4e84499d2e10_44", .criminal, "构成犯罪的"⟩
theorem rule_4e84499d2e10_44 (x : Evidence) :
    review check_4e84499d2e10_44 x = .criminal ↔ supported check_4e84499d2e10_44 x :=
  supported_iff check_4e84499d2e10_44 x
example : tests check_4e84499d2e10_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba9a56074b51_14 : Rule := ⟨"ba9a56074b51_14", .criminal, "构成犯罪的"⟩
theorem rule_ba9a56074b51_14 (x : Evidence) :
    review check_ba9a56074b51_14 x = .criminal ↔ supported check_ba9a56074b51_14 x :=
  supported_iff check_ba9a56074b51_14 x
example : tests check_ba9a56074b51_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_136b1c01fea5_35 : Rule := ⟨"136b1c01fea5_35", .criminal, "构成犯罪的"⟩
theorem rule_136b1c01fea5_35 (x : Evidence) :
    review check_136b1c01fea5_35 x = .criminal ↔ supported check_136b1c01fea5_35 x :=
  supported_iff check_136b1c01fea5_35 x
example : tests check_136b1c01fea5_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16373920787c_43 : Rule := ⟨"16373920787c_43", .criminal, "构成犯罪的"⟩
theorem rule_16373920787c_43 (x : Evidence) :
    review check_16373920787c_43 x = .criminal ↔ supported check_16373920787c_43 x :=
  supported_iff check_16373920787c_43 x
example : tests check_16373920787c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4e0bfa237bb_33 : Rule := ⟨"c4e0bfa237bb_33", .criminal, "构成犯罪的"⟩
theorem rule_c4e0bfa237bb_33 (x : Evidence) :
    review check_c4e0bfa237bb_33 x = .criminal ↔ supported check_c4e0bfa237bb_33 x :=
  supported_iff check_c4e0bfa237bb_33 x
example : tests check_c4e0bfa237bb_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4e0bfa237bb_36 : Rule := ⟨"c4e0bfa237bb_36", .criminal, "构成犯罪的"⟩
theorem rule_c4e0bfa237bb_36 (x : Evidence) :
    review check_c4e0bfa237bb_36 x = .criminal ↔ supported check_c4e0bfa237bb_36 x :=
  supported_iff check_c4e0bfa237bb_36 x
example : tests check_c4e0bfa237bb_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c0619fd4103b_33 : Rule := ⟨"c0619fd4103b_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c0619fd4103b_33 (x : Evidence) :
    review check_c0619fd4103b_33 x = .follow ↔ supported check_c0619fd4103b_33 x :=
  supported_iff check_c0619fd4103b_33 x
example : tests check_c0619fd4103b_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43ae04c9d50b_25 : Rule := ⟨"43ae04c9d50b_25", .criminal, "构成犯罪的"⟩
theorem rule_43ae04c9d50b_25 (x : Evidence) :
    review check_43ae04c9d50b_25 x = .criminal ↔ supported check_43ae04c9d50b_25 x :=
  supported_iff check_43ae04c9d50b_25 x
example : tests check_43ae04c9d50b_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42b2fb308f78_33 : Rule := ⟨"42b2fb308f78_33", .criminal, "构成犯罪的"⟩
theorem rule_42b2fb308f78_33 (x : Evidence) :
    review check_42b2fb308f78_33 x = .criminal ↔ supported check_42b2fb308f78_33 x :=
  supported_iff check_42b2fb308f78_33 x
example : tests check_42b2fb308f78_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7643bc850a98_42 : Rule := ⟨"7643bc850a98_42", .criminal, "构成犯罪的"⟩
theorem rule_7643bc850a98_42 (x : Evidence) :
    review check_7643bc850a98_42 x = .criminal ↔ supported check_7643bc850a98_42 x :=
  supported_iff check_7643bc850a98_42 x
example : tests check_7643bc850a98_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8cff48f3701_29 : Rule := ⟨"c8cff48f3701_29", .criminal, "构成犯罪的"⟩
theorem rule_c8cff48f3701_29 (x : Evidence) :
    review check_c8cff48f3701_29 x = .criminal ↔ supported check_c8cff48f3701_29 x :=
  supported_iff check_c8cff48f3701_29 x
example : tests check_c8cff48f3701_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_919a965d6b6f_34 : Rule := ⟨"919a965d6b6f_34", .criminal, "构成犯罪的"⟩
theorem rule_919a965d6b6f_34 (x : Evidence) :
    review check_919a965d6b6f_34 x = .criminal ↔ supported check_919a965d6b6f_34 x :=
  supported_iff check_919a965d6b6f_34 x
example : tests check_919a965d6b6f_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_919a965d6b6f_35 : Rule := ⟨"919a965d6b6f_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_919a965d6b6f_35 (x : Evidence) :
    review check_919a965d6b6f_35 x = .follow ↔ supported check_919a965d6b6f_35 x :=
  supported_iff check_919a965d6b6f_35 x
example : tests check_919a965d6b6f_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a474c6cf8a8_22 : Rule := ⟨"9a474c6cf8a8_22", .criminal, "构成犯罪的"⟩
theorem rule_9a474c6cf8a8_22 (x : Evidence) :
    review check_9a474c6cf8a8_22 x = .criminal ↔ supported check_9a474c6cf8a8_22 x :=
  supported_iff check_9a474c6cf8a8_22 x
example : tests check_9a474c6cf8a8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9a474c6cf8a8_23 : Rule := ⟨"9a474c6cf8a8_23", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_9a474c6cf8a8_23 (x : Evidence) :
    review check_9a474c6cf8a8_23 x = .follow ↔ supported check_9a474c6cf8a8_23 x :=
  supported_iff check_9a474c6cf8a8_23 x
example : tests check_9a474c6cf8a8_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3559e3e08d8_17 : Rule := ⟨"d3559e3e08d8_17", .criminal, "构成犯罪的"⟩
theorem rule_d3559e3e08d8_17 (x : Evidence) :
    review check_d3559e3e08d8_17 x = .criminal ↔ supported check_d3559e3e08d8_17 x :=
  supported_iff check_d3559e3e08d8_17 x
example : tests check_d3559e3e08d8_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第四十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bf4c1a855f11_45 : Rule := ⟨"bf4c1a855f11_45", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_bf4c1a855f11_45 (x : Evidence) :
    review check_bf4c1a855f11_45 x = .follow ↔ supported check_bf4c1a855f11_45 x :=
  supported_iff check_bf4c1a855f11_45 x
example : tests check_bf4c1a855f11_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_254ddd4837d0_28 : Rule := ⟨"254ddd4837d0_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_254ddd4837d0_28 (x : Evidence) :
    review check_254ddd4837d0_28 x = .follow ↔ supported check_254ddd4837d0_28 x :=
  supported_iff check_254ddd4837d0_28 x
example : tests check_254ddd4837d0_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_254ddd4837d0_34 : Rule := ⟨"254ddd4837d0_34", .criminal, "构成犯罪的"⟩
theorem rule_254ddd4837d0_34 (x : Evidence) :
    review check_254ddd4837d0_34 x = .criminal ↔ supported check_254ddd4837d0_34 x :=
  supported_iff check_254ddd4837d0_34 x
example : tests check_254ddd4837d0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a9044e63150_42 : Rule := ⟨"7a9044e63150_42", .criminal, "构成犯罪的"⟩
theorem rule_7a9044e63150_42 (x : Evidence) :
    review check_7a9044e63150_42 x = .criminal ↔ supported check_7a9044e63150_42 x :=
  supported_iff check_7a9044e63150_42 x
example : tests check_7a9044e63150_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ceb8cde86d1_23 : Rule := ⟨"8ceb8cde86d1_23", .criminal, "构成犯罪的"⟩
theorem rule_8ceb8cde86d1_23 (x : Evidence) :
    review check_8ceb8cde86d1_23 x = .criminal ↔ supported check_8ceb8cde86d1_23 x :=
  supported_iff check_8ceb8cde86d1_23 x
example : tests check_8ceb8cde86d1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5bef903a226_33 : Rule := ⟨"a5bef903a226_33", .criminal, "构成犯罪的"⟩
theorem rule_a5bef903a226_33 (x : Evidence) :
    review check_a5bef903a226_33 x = .criminal ↔ supported check_a5bef903a226_33 x :=
  supported_iff check_a5bef903a226_33 x
example : tests check_a5bef903a226_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8cd96b0ebe2_32 : Rule := ⟨"c8cd96b0ebe2_32", .criminal, "构成犯罪的"⟩
theorem rule_c8cd96b0ebe2_32 (x : Evidence) :
    review check_c8cd96b0ebe2_32 x = .criminal ↔ supported check_c8cd96b0ebe2_32 x :=
  supported_iff check_c8cd96b0ebe2_32 x
example : tests check_c8cd96b0ebe2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8cd96b0ebe2_34 : Rule := ⟨"c8cd96b0ebe2_34", .criminal, "构成犯罪的"⟩
theorem rule_c8cd96b0ebe2_34 (x : Evidence) :
    review check_c8cd96b0ebe2_34 x = .criminal ↔ supported check_c8cd96b0ebe2_34 x :=
  supported_iff check_c8cd96b0ebe2_34 x
example : tests check_c8cd96b0ebe2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8cd96b0ebe2_36 : Rule := ⟨"c8cd96b0ebe2_36", .criminal, "构成犯罪的"⟩
theorem rule_c8cd96b0ebe2_36 (x : Evidence) :
    review check_c8cd96b0ebe2_36 x = .criminal ↔ supported check_c8cd96b0ebe2_36 x :=
  supported_iff check_c8cd96b0ebe2_36 x
example : tests check_c8cd96b0ebe2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_92b08fe211a7_40 : Rule := ⟨"92b08fe211a7_40", .criminal, "构成犯罪的"⟩
theorem rule_92b08fe211a7_40 (x : Evidence) :
    review check_92b08fe211a7_40 x = .criminal ↔ supported check_92b08fe211a7_40 x :=
  supported_iff check_92b08fe211a7_40 x
example : tests check_92b08fe211a7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a952116babf_49 : Rule := ⟨"7a952116babf_49", .criminal, "构成犯罪的"⟩
theorem rule_7a952116babf_49 (x : Evidence) :
    review check_7a952116babf_49 x = .criminal ↔ supported check_7a952116babf_49 x :=
  supported_iff check_7a952116babf_49 x
example : tests check_7a952116babf_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7a952116babf_50 : Rule := ⟨"7a952116babf_50", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7a952116babf_50 (x : Evidence) :
    review check_7a952116babf_50 x = .follow ↔ supported check_7a952116babf_50 x :=
  supported_iff check_7a952116babf_50 x
example : tests check_7a952116babf_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d73bede9706_29 : Rule := ⟨"3d73bede9706_29", .criminal, "构成犯罪的"⟩
theorem rule_3d73bede9706_29 (x : Evidence) :
    review check_3d73bede9706_29 x = .criminal ↔ supported check_3d73bede9706_29 x :=
  supported_iff check_3d73bede9706_29 x
example : tests check_3d73bede9706_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d73bede9706_30 : Rule := ⟨"3d73bede9706_30", .criminal, "构成犯罪的"⟩
theorem rule_3d73bede9706_30 (x : Evidence) :
    review check_3d73bede9706_30 x = .criminal ↔ supported check_3d73bede9706_30 x :=
  supported_iff check_3d73bede9706_30 x
example : tests check_3d73bede9706_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_874ad26f884a_45 : Rule := ⟨"874ad26f884a_45", .criminal, "构成犯罪的"⟩
theorem rule_874ad26f884a_45 (x : Evidence) :
    review check_874ad26f884a_45 x = .criminal ↔ supported check_874ad26f884a_45 x :=
  supported_iff check_874ad26f884a_45 x
example : tests check_874ad26f884a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第五十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_874ad26f884a_51 : Rule := ⟨"874ad26f884a_51", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_874ad26f884a_51 (x : Evidence) :
    review check_874ad26f884a_51 x = .follow ↔ supported check_874ad26f884a_51 x :=
  supported_iff check_874ad26f884a_51 x
example : tests check_874ad26f884a_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c722dd296872_70 : Rule := ⟨"c722dd296872_70", .criminal, "构成犯罪的"⟩
theorem rule_c722dd296872_70 (x : Evidence) :
    review check_c722dd296872_70 x = .criminal ↔ supported check_c722dd296872_70 x :=
  supported_iff check_c722dd296872_70 x
example : tests check_c722dd296872_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c722dd296872_73 : Rule := ⟨"c722dd296872_73", .criminal, "构成犯罪的"⟩
theorem rule_c722dd296872_73 (x : Evidence) :
    review check_c722dd296872_73 x = .criminal ↔ supported check_c722dd296872_73 x :=
  supported_iff check_c722dd296872_73 x
example : tests check_c722dd296872_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2ca310dfe2c6_50 : Rule := ⟨"2ca310dfe2c6_50", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_2ca310dfe2c6_50 (x : Evidence) :
    review check_2ca310dfe2c6_50 x = .follow ↔ supported check_2ca310dfe2c6_50 x :=
  supported_iff check_2ca310dfe2c6_50 x
example : tests check_2ca310dfe2c6_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ca310dfe2c6_51 : Rule := ⟨"2ca310dfe2c6_51", .criminal, "构成犯罪的"⟩
theorem rule_2ca310dfe2c6_51 (x : Evidence) :
    review check_2ca310dfe2c6_51 x = .criminal ↔ supported check_2ca310dfe2c6_51 x :=
  supported_iff check_2ca310dfe2c6_51 x
example : tests check_2ca310dfe2c6_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d1210f9f77a_36 : Rule := ⟨"5d1210f9f77a_36", .criminal, "构成犯罪的"⟩
theorem rule_5d1210f9f77a_36 (x : Evidence) :
    review check_5d1210f9f77a_36 x = .criminal ↔ supported check_5d1210f9f77a_36 x :=
  supported_iff check_5d1210f9f77a_36 x
example : tests check_5d1210f9f77a_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0214f6837fd9_30 : Rule := ⟨"0214f6837fd9_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0214f6837fd9_30 (x : Evidence) :
    review check_0214f6837fd9_30 x = .follow ↔ supported check_0214f6837fd9_30 x :=
  supported_iff check_0214f6837fd9_30 x
example : tests check_0214f6837fd9_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0214f6837fd9_31 : Rule := ⟨"0214f6837fd9_31", .criminal, "构成犯罪的"⟩
theorem rule_0214f6837fd9_31 (x : Evidence) :
    review check_0214f6837fd9_31 x = .criminal ↔ supported check_0214f6837fd9_31 x :=
  supported_iff check_0214f6837fd9_31 x
example : tests check_0214f6837fd9_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00cc04e32c86_25 : Rule := ⟨"00cc04e32c86_25", .criminal, "构成犯罪的"⟩
theorem rule_00cc04e32c86_25 (x : Evidence) :
    review check_00cc04e32c86_25 x = .criminal ↔ supported check_00cc04e32c86_25 x :=
  supported_iff check_00cc04e32c86_25 x
example : tests check_00cc04e32c86_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00cc04e32c86_26 : Rule := ⟨"00cc04e32c86_26", .criminal, "构成犯罪的"⟩
theorem rule_00cc04e32c86_26 (x : Evidence) :
    review check_00cc04e32c86_26 x = .criminal ↔ supported check_00cc04e32c86_26 x :=
  supported_iff check_00cc04e32c86_26 x
example : tests check_00cc04e32c86_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2057fc132fb9_26 : Rule := ⟨"2057fc132fb9_26", .criminal, "构成犯罪的"⟩
theorem rule_2057fc132fb9_26 (x : Evidence) :
    review check_2057fc132fb9_26 x = .criminal ↔ supported check_2057fc132fb9_26 x :=
  supported_iff check_2057fc132fb9_26 x
example : tests check_2057fc132fb9_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ce036b029e1f_30 : Rule := ⟨"ce036b029e1f_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ce036b029e1f_30 (x : Evidence) :
    review check_ce036b029e1f_30 x = .follow ↔ supported check_ce036b029e1f_30 x :=
  supported_iff check_ce036b029e1f_30 x
example : tests check_ce036b029e1f_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce036b029e1f_31 : Rule := ⟨"ce036b029e1f_31", .criminal, "构成犯罪的"⟩
theorem rule_ce036b029e1f_31 (x : Evidence) :
    review check_ce036b029e1f_31 x = .criminal ↔ supported check_ce036b029e1f_31 x :=
  supported_iff check_ce036b029e1f_31 x
example : tests check_ce036b029e1f_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_c05034812ede_28 : Rule := ⟨"c05034812ede_28", .judicial, "构成犯罪的"⟩
theorem rule_c05034812ede_28 (x : Evidence) :
    review check_c05034812ede_28 x = .judicial ↔ supported check_c05034812ede_28 x :=
  supported_iff check_c05034812ede_28 x
example : tests check_c05034812ede_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
原文节选
第十九条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_ca49136fdf95_19 : Rule := ⟨"ca49136fdf95_19", .criminal, "构成犯罪的"⟩
theorem rule_ca49136fdf95_19 (x : Evidence) :
    review check_ca49136fdf95_19 x = .criminal ↔ supported check_ca49136fdf95_19 x :=
  supported_iff check_ca49136fdf95_19 x
example : tests check_ca49136fdf95_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9ae426393193_26 : Rule := ⟨"9ae426393193_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9ae426393193_26 (x : Evidence) :
    review check_9ae426393193_26 x = .follow ↔ supported check_9ae426393193_26 x :=
  supported_iff check_9ae426393193_26 x
example : tests check_9ae426393193_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第二十条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_d8d1d272783e_20 : Rule := ⟨"d8d1d272783e_20", .judicial, "构成犯罪的"⟩
theorem rule_d8d1d272783e_20 (x : Evidence) :
    review check_d8d1d272783e_20 x = .judicial ↔ supported check_d8d1d272783e_20 x :=
  supported_iff check_d8d1d272783e_20 x
example : tests check_d8d1d272783e_20 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
