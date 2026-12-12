import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e40c4a6a930_30 : Rule := ⟨"7e40c4a6a930_30", .criminal, "构成犯罪的"⟩
theorem rule_7e40c4a6a930_30 (x : Evidence) :
    review check_7e40c4a6a930_30 x = .criminal ↔ supported check_7e40c4a6a930_30 x :=
  supported_iff check_7e40c4a6a930_30 x
example : tests check_7e40c4a6a930_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7e40c4a6a930_32 : Rule := ⟨"7e40c4a6a930_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7e40c4a6a930_32 (x : Evidence) :
    review check_7e40c4a6a930_32 x = .follow ↔ supported check_7e40c4a6a930_32 x :=
  supported_iff check_7e40c4a6a930_32 x
example : tests check_7e40c4a6a930_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c26643a69b90_21 : Rule := ⟨"c26643a69b90_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c26643a69b90_21 (x : Evidence) :
    review check_c26643a69b90_21 x = .follow ↔ supported check_c26643a69b90_21 x :=
  supported_iff check_c26643a69b90_21 x
example : tests check_c26643a69b90_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_7f7b2673f39b_26 : Rule := ⟨"7f7b2673f39b_26", .regulations, "违反本条例规定的行为，法律、法规有法律责任规定的"⟩
theorem rule_7f7b2673f39b_26 (x : Evidence) :
    review check_7f7b2673f39b_26 x = .follow ↔ supported check_7f7b2673f39b_26 x :=
  supported_iff check_7f7b2673f39b_26 x
example : tests check_7f7b2673f39b_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_99fabc6ed951_27 : Rule := ⟨"99fabc6ed951_27", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_99fabc6ed951_27 (x : Evidence) :
    review check_99fabc6ed951_27 x = .follow ↔ supported check_99fabc6ed951_27 x :=
  supported_iff check_99fabc6ed951_27 x
example : tests check_99fabc6ed951_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99fabc6ed951_37 : Rule := ⟨"99fabc6ed951_37", .criminal, "构成犯罪的"⟩
theorem rule_99fabc6ed951_37 (x : Evidence) :
    review check_99fabc6ed951_37 x = .criminal ↔ supported check_99fabc6ed951_37 x :=
  supported_iff check_99fabc6ed951_37 x
example : tests check_99fabc6ed951_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9d97705d184e_25 : Rule := ⟨"9d97705d184e_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9d97705d184e_25 (x : Evidence) :
    review check_9d97705d184e_25 x = .follow ↔ supported check_9d97705d184e_25 x :=
  supported_iff check_9d97705d184e_25 x
example : tests check_9d97705d184e_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44f6fcfbfc76_20 : Rule := ⟨"44f6fcfbfc76_20", .criminal, "构成犯罪的"⟩
theorem rule_44f6fcfbfc76_20 (x : Evidence) :
    review check_44f6fcfbfc76_20 x = .criminal ↔ supported check_44f6fcfbfc76_20 x :=
  supported_iff check_44f6fcfbfc76_20 x
example : tests check_44f6fcfbfc76_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_719c4c6a3d9c_25 : Rule := ⟨"719c4c6a3d9c_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_719c4c6a3d9c_25 (x : Evidence) :
    review check_719c4c6a3d9c_25 x = .follow ↔ supported check_719c4c6a3d9c_25 x :=
  supported_iff check_719c4c6a3d9c_25 x
example : tests check_719c4c6a3d9c_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_719c4c6a3d9c_29 : Rule := ⟨"719c4c6a3d9c_29", .criminal, "构成犯罪的"⟩
theorem rule_719c4c6a3d9c_29 (x : Evidence) :
    review check_719c4c6a3d9c_29 x = .criminal ↔ supported check_719c4c6a3d9c_29 x :=
  supported_iff check_719c4c6a3d9c_29 x
example : tests check_719c4c6a3d9c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市经营性露天烧烤管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3
原文节选
第十二条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f55dc3b3a093_12 : Rule := ⟨"f55dc3b3a093_12", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f55dc3b3a093_12 (x : Evidence) :
    review check_f55dc3b3a093_12 x = .follow ↔ supported check_f55dc3b3a093_12 x :=
  supported_iff check_f55dc3b3a093_12 x
example : tests check_f55dc3b3a093_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_775a4520fdea_24 : Rule := ⟨"775a4520fdea_24", .criminal, "构成犯罪的"⟩
theorem rule_775a4520fdea_24 (x : Evidence) :
    review check_775a4520fdea_24 x = .criminal ↔ supported check_775a4520fdea_24 x :=
  supported_iff check_775a4520fdea_24 x
example : tests check_775a4520fdea_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_775a4520fdea_25 : Rule := ⟨"775a4520fdea_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_775a4520fdea_25 (x : Evidence) :
    review check_775a4520fdea_25 x = .follow ↔ supported check_775a4520fdea_25 x :=
  supported_iff check_775a4520fdea_25 x
example : tests check_775a4520fdea_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
