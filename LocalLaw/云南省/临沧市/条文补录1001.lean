import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48c4a5102875_47 : Rule := ⟨"48c4a5102875_47", .criminal, "构成犯罪的"⟩
theorem rule_48c4a5102875_47 (x : Evidence) :
    review check_48c4a5102875_47 x = .criminal ↔ supported check_48c4a5102875_47 x :=
  supported_iff check_48c4a5102875_47 x
example : tests check_48c4a5102875_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9e8f28ef4ae_25 : Rule := ⟨"b9e8f28ef4ae_25", .criminal, "构成犯罪的"⟩
theorem rule_b9e8f28ef4ae_25 (x : Evidence) :
    review check_b9e8f28ef4ae_25 x = .criminal ↔ supported check_b9e8f28ef4ae_25 x :=
  supported_iff check_b9e8f28ef4ae_25 x
example : tests check_b9e8f28ef4ae_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9e8f28ef4ae_27 : Rule := ⟨"b9e8f28ef4ae_27", .criminal, "构成犯罪的"⟩
theorem rule_b9e8f28ef4ae_27 (x : Evidence) :
    review check_b9e8f28ef4ae_27 x = .criminal ↔ supported check_b9e8f28ef4ae_27 x :=
  supported_iff check_b9e8f28ef4ae_27 x
example : tests check_b9e8f28ef4ae_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ddda9670c42_44 : Rule := ⟨"8ddda9670c42_44", .criminal, "构成犯罪的"⟩
theorem rule_8ddda9670c42_44 (x : Evidence) :
    review check_8ddda9670c42_44 x = .criminal ↔ supported check_8ddda9670c42_44 x :=
  supported_iff check_8ddda9670c42_44 x
example : tests check_8ddda9670c42_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_977cd93c1be2_35 : Rule := ⟨"977cd93c1be2_35", .criminal, "构成犯罪的"⟩
theorem rule_977cd93c1be2_35 (x : Evidence) :
    review check_977cd93c1be2_35 x = .criminal ↔ supported check_977cd93c1be2_35 x :=
  supported_iff check_977cd93c1be2_35 x
example : tests check_977cd93c1be2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_977cd93c1be2_36 : Rule := ⟨"977cd93c1be2_36", .criminal, "构成犯罪的"⟩
theorem rule_977cd93c1be2_36 (x : Evidence) :
    review check_977cd93c1be2_36 x = .criminal ↔ supported check_977cd93c1be2_36 x :=
  supported_iff check_977cd93c1be2_36 x
example : tests check_977cd93c1be2_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3a5fdf284e94_33 : Rule := ⟨"3a5fdf284e94_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3a5fdf284e94_33 (x : Evidence) :
    review check_3a5fdf284e94_33 x = .follow ↔ supported check_3a5fdf284e94_33 x :=
  supported_iff check_3a5fdf284e94_33 x
example : tests check_3a5fdf284e94_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a5fdf284e94_35 : Rule := ⟨"3a5fdf284e94_35", .criminal, "构成犯罪的"⟩
theorem rule_3a5fdf284e94_35 (x : Evidence) :
    review check_3a5fdf284e94_35 x = .criminal ↔ supported check_3a5fdf284e94_35 x :=
  supported_iff check_3a5fdf284e94_35 x
example : tests check_3a5fdf284e94_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a5fdf284e94_36 : Rule := ⟨"3a5fdf284e94_36", .criminal, "构成犯罪的"⟩
theorem rule_3a5fdf284e94_36 (x : Evidence) :
    review check_3a5fdf284e94_36 x = .criminal ↔ supported check_3a5fdf284e94_36 x :=
  supported_iff check_3a5fdf284e94_36 x
example : tests check_3a5fdf284e94_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d735a5fd9fc_23 : Rule := ⟨"6d735a5fd9fc_23", .criminal, "构成犯罪的"⟩
theorem rule_6d735a5fd9fc_23 (x : Evidence) :
    review check_6d735a5fd9fc_23 x = .criminal ↔ supported check_6d735a5fd9fc_23 x :=
  supported_iff check_6d735a5fd9fc_23 x
example : tests check_6d735a5fd9fc_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_6d735a5fd9fc_24 : Rule := ⟨"6d735a5fd9fc_24", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_6d735a5fd9fc_24 (x : Evidence) :
    review check_6d735a5fd9fc_24 x = .follow ↔ supported check_6d735a5fd9fc_24 x :=
  supported_iff check_6d735a5fd9fc_24 x
example : tests check_6d735a5fd9fc_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4811a425e0f0_31 : Rule := ⟨"4811a425e0f0_31", .criminal, "构成犯罪的"⟩
theorem rule_4811a425e0f0_31 (x : Evidence) :
    review check_4811a425e0f0_31 x = .criminal ↔ supported check_4811a425e0f0_31 x :=
  supported_iff check_4811a425e0f0_31 x
example : tests check_4811a425e0f0_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4811a425e0f0_32 : Rule := ⟨"4811a425e0f0_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4811a425e0f0_32 (x : Evidence) :
    review check_4811a425e0f0_32 x = .follow ↔ supported check_4811a425e0f0_32 x :=
  supported_iff check_4811a425e0f0_32 x
example : tests check_4811a425e0f0_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第十三条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_15836e2851bd_13 : Rule := ⟨"15836e2851bd_13", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_15836e2851bd_13 (x : Evidence) :
    review check_15836e2851bd_13 x = .follow ↔ supported check_15836e2851bd_13 x :=
  supported_iff check_15836e2851bd_13 x
example : tests check_15836e2851bd_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_4911e91e39dc_26 : Rule := ⟨"4911e91e39dc_26", .administrative, "违反本条例规定的行为，法律、行政法规已有规定的"⟩
theorem rule_4911e91e39dc_26 (x : Evidence) :
    review check_4911e91e39dc_26 x = .follow ↔ supported check_4911e91e39dc_26 x :=
  supported_iff check_4911e91e39dc_26 x
example : tests check_4911e91e39dc_26 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4911e91e39dc_30 : Rule := ⟨"4911e91e39dc_30", .criminal, "构成犯罪的"⟩
theorem rule_4911e91e39dc_30 (x : Evidence) :
    review check_4911e91e39dc_30 x = .criminal ↔ supported check_4911e91e39dc_30 x :=
  supported_iff check_4911e91e39dc_30 x
example : tests check_4911e91e39dc_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第二十二条（节选）　违反本条例规定的其他行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_eee20221e20c_22 : Rule := ⟨"eee20221e20c_22", .regulations, "违反本条例规定的其他行为，法律、法规有规定的"⟩
theorem rule_eee20221e20c_22 (x : Evidence) :
    review check_eee20221e20c_22 x = .follow ↔ supported check_eee20221e20c_22 x :=
  supported_iff check_eee20221e20c_22 x
example : tests check_eee20221e20c_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eee20221e20c_23 : Rule := ⟨"eee20221e20c_23", .criminal, "构成犯罪的"⟩
theorem rule_eee20221e20c_23 (x : Evidence) :
    review check_eee20221e20c_23 x = .criminal ↔ supported check_eee20221e20c_23 x :=
  supported_iff check_eee20221e20c_23 x
example : tests check_eee20221e20c_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
