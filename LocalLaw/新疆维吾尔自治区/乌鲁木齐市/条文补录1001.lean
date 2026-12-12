import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_217877640919_10 : Rule := ⟨"217877640919_10", .criminal, "构成犯罪的"⟩
theorem rule_217877640919_10 (x : Evidence) :
    review check_217877640919_10 x = .criminal ↔ supported check_217877640919_10 x :=
  supported_iff check_217877640919_10 x
example : tests check_217877640919_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_217877640919_11 : Rule := ⟨"217877640919_11", .criminal, "构成犯罪的"⟩
theorem rule_217877640919_11 (x : Evidence) :
    review check_217877640919_11 x = .criminal ↔ supported check_217877640919_11 x :=
  supported_iff check_217877640919_11 x
example : tests check_217877640919_11 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb2b2b2597cb_10 : Rule := ⟨"cb2b2b2597cb_10", .criminal, "构成犯罪的"⟩
theorem rule_cb2b2b2597cb_10 (x : Evidence) :
    review check_cb2b2b2597cb_10 x = .criminal ↔ supported check_cb2b2b2597cb_10 x :=
  supported_iff check_cb2b2b2597cb_10 x
example : tests check_cb2b2b2597cb_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e38a1a1b5c30_18 : Rule := ⟨"e38a1a1b5c30_18", .criminal, "构成犯罪的"⟩
theorem rule_e38a1a1b5c30_18 (x : Evidence) :
    review check_e38a1a1b5c30_18 x = .criminal ↔ supported check_e38a1a1b5c30_18 x :=
  supported_iff check_e38a1a1b5c30_18 x
example : tests check_e38a1a1b5c30_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9526c430861e_41 : Rule := ⟨"9526c430861e_41", .criminal, "构成犯罪的"⟩
theorem rule_9526c430861e_41 (x : Evidence) :
    review check_9526c430861e_41 x = .criminal ↔ supported check_9526c430861e_41 x :=
  supported_iff check_9526c430861e_41 x
example : tests check_9526c430861e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e
原文节选
第十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_2d0e696a0b54_17 : Rule := ⟨"2d0e696a0b54_17", .criminal, "构成犯罪的"⟩
theorem rule_2d0e696a0b54_17 (x : Evidence) :
    review check_2d0e696a0b54_17 x = .criminal ↔ supported check_2d0e696a0b54_17 x :=
  supported_iff check_2d0e696a0b54_17 x
example : tests check_2d0e696a0b54_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_34e5a026d9a4_32 : Rule := ⟨"34e5a026d9a4_32", .criminal, "构成犯罪的"⟩
theorem rule_34e5a026d9a4_32 (x : Evidence) :
    review check_34e5a026d9a4_32 x = .criminal ↔ supported check_34e5a026d9a4_32 x :=
  supported_iff check_34e5a026d9a4_32 x
example : tests check_34e5a026d9a4_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59caad0b5898_55 : Rule := ⟨"59caad0b5898_55", .criminal, "构成犯罪的"⟩
theorem rule_59caad0b5898_55 (x : Evidence) :
    review check_59caad0b5898_55 x = .criminal ↔ supported check_59caad0b5898_55 x :=
  supported_iff check_59caad0b5898_55 x
example : tests check_59caad0b5898_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c566d4a0ec6d_46 : Rule := ⟨"c566d4a0ec6d_46", .criminal, "构成犯罪的"⟩
theorem rule_c566d4a0ec6d_46 (x : Evidence) :
    review check_c566d4a0ec6d_46 x = .criminal ↔ supported check_c566d4a0ec6d_46 x :=
  supported_iff check_c566d4a0ec6d_46 x
example : tests check_c566d4a0ec6d_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50a753d7c8bd_35 : Rule := ⟨"50a753d7c8bd_35", .criminal, "构成犯罪的"⟩
theorem rule_50a753d7c8bd_35 (x : Evidence) :
    review check_50a753d7c8bd_35 x = .criminal ↔ supported check_50a753d7c8bd_35 x :=
  supported_iff check_50a753d7c8bd_35 x
example : tests check_50a753d7c8bd_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5316fb27c78_55 : Rule := ⟨"b5316fb27c78_55", .criminal, "构成犯罪的"⟩
theorem rule_b5316fb27c78_55 (x : Evidence) :
    review check_b5316fb27c78_55 x = .criminal ↔ supported check_b5316fb27c78_55 x :=
  supported_iff check_b5316fb27c78_55 x
example : tests check_b5316fb27c78_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc659efdb77f_29 : Rule := ⟨"bc659efdb77f_29", .criminal, "构成犯罪的"⟩
theorem rule_bc659efdb77f_29 (x : Evidence) :
    review check_bc659efdb77f_29 x = .criminal ↔ supported check_bc659efdb77f_29 x :=
  supported_iff check_bc659efdb77f_29 x
example : tests check_bc659efdb77f_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2be91c522d3_25 : Rule := ⟨"e2be91c522d3_25", .criminal, "构成犯罪的"⟩
theorem rule_e2be91c522d3_25 (x : Evidence) :
    review check_e2be91c522d3_25 x = .criminal ↔ supported check_e2be91c522d3_25 x :=
  supported_iff check_e2be91c522d3_25 x
example : tests check_e2be91c522d3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8486c41c8afe_22 : Rule := ⟨"8486c41c8afe_22", .criminal, "构成犯罪的"⟩
theorem rule_8486c41c8afe_22 (x : Evidence) :
    review check_8486c41c8afe_22 x = .criminal ↔ supported check_8486c41c8afe_22 x :=
  supported_iff check_8486c41c8afe_22 x
example : tests check_8486c41c8afe_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5263dfcf94ea_24 : Rule := ⟨"5263dfcf94ea_24", .criminal, "构成犯罪的"⟩
theorem rule_5263dfcf94ea_24 (x : Evidence) :
    review check_5263dfcf94ea_24 x = .criminal ↔ supported check_5263dfcf94ea_24 x :=
  supported_iff check_5263dfcf94ea_24 x
example : tests check_5263dfcf94ea_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcff33f0bec0_40 : Rule := ⟨"fcff33f0bec0_40", .criminal, "构成犯罪的"⟩
theorem rule_fcff33f0bec0_40 (x : Evidence) :
    review check_fcff33f0bec0_40 x = .criminal ↔ supported check_fcff33f0bec0_40 x :=
  supported_iff check_fcff33f0bec0_40 x
example : tests check_fcff33f0bec0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8a3b682fcd5_30 : Rule := ⟨"b8a3b682fcd5_30", .criminal, "构成犯罪的"⟩
theorem rule_b8a3b682fcd5_30 (x : Evidence) :
    review check_b8a3b682fcd5_30 x = .criminal ↔ supported check_b8a3b682fcd5_30 x :=
  supported_iff check_b8a3b682fcd5_30 x
example : tests check_b8a3b682fcd5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55bb1cc815a9_67 : Rule := ⟨"55bb1cc815a9_67", .criminal, "构成犯罪的"⟩
theorem rule_55bb1cc815a9_67 (x : Evidence) :
    review check_55bb1cc815a9_67 x = .criminal ↔ supported check_55bb1cc815a9_67 x :=
  supported_iff check_55bb1cc815a9_67 x
example : tests check_55bb1cc815a9_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d742c8d7643_37 : Rule := ⟨"3d742c8d7643_37", .criminal, "构成犯罪的"⟩
theorem rule_3d742c8d7643_37 (x : Evidence) :
    review check_3d742c8d7643_37 x = .criminal ↔ supported check_3d742c8d7643_37 x :=
  supported_iff check_3d742c8d7643_37 x
example : tests check_3d742c8d7643_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb0aee8de5a2_33 : Rule := ⟨"bb0aee8de5a2_33", .criminal, "构成犯罪的"⟩
theorem rule_bb0aee8de5a2_33 (x : Evidence) :
    review check_bb0aee8de5a2_33 x = .criminal ↔ supported check_bb0aee8de5a2_33 x :=
  supported_iff check_bb0aee8de5a2_33 x
example : tests check_bb0aee8de5a2_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a700e25ed78_66 : Rule := ⟨"5a700e25ed78_66", .criminal, "构成犯罪的"⟩
theorem rule_5a700e25ed78_66 (x : Evidence) :
    review check_5a700e25ed78_66 x = .criminal ↔ supported check_5a700e25ed78_66 x :=
  supported_iff check_5a700e25ed78_66 x
example : tests check_5a700e25ed78_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ecc7719b904_42 : Rule := ⟨"6ecc7719b904_42", .criminal, "构成犯罪的"⟩
theorem rule_6ecc7719b904_42 (x : Evidence) :
    review check_6ecc7719b904_42 x = .criminal ↔ supported check_6ecc7719b904_42 x :=
  supported_iff check_6ecc7719b904_42 x
example : tests check_6ecc7719b904_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3be8499e9693_25 : Rule := ⟨"3be8499e9693_25", .criminal, "构成犯罪的"⟩
theorem rule_3be8499e9693_25 (x : Evidence) :
    review check_3be8499e9693_25 x = .criminal ↔ supported check_3be8499e9693_25 x :=
  supported_iff check_3be8499e9693_25 x
example : tests check_3be8499e9693_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb4dafc7cff9_29 : Rule := ⟨"eb4dafc7cff9_29", .criminal, "构成犯罪的"⟩
theorem rule_eb4dafc7cff9_29 (x : Evidence) :
    review check_eb4dafc7cff9_29 x = .criminal ↔ supported check_eb4dafc7cff9_29 x :=
  supported_iff check_eb4dafc7cff9_29 x
example : tests check_eb4dafc7cff9_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4dbf274a3075_34 : Rule := ⟨"4dbf274a3075_34", .criminal, "构成犯罪的"⟩
theorem rule_4dbf274a3075_34 (x : Evidence) :
    review check_4dbf274a3075_34 x = .criminal ↔ supported check_4dbf274a3075_34 x :=
  supported_iff check_4dbf274a3075_34 x
example : tests check_4dbf274a3075_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_e5b16929f94c_25 : Rule := ⟨"e5b16929f94c_25", .judicial, "构成犯罪的"⟩
theorem rule_e5b16929f94c_25 (x : Evidence) :
    review check_e5b16929f94c_25 x = .judicial ↔ supported check_e5b16929f94c_25 x :=
  supported_iff check_e5b16929f94c_25 x
example : tests check_e5b16929f94c_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
