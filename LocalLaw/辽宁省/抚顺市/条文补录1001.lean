import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb23beb2c0ac_23 : Rule := ⟨"cb23beb2c0ac_23", .criminal, "构成犯罪的"⟩
theorem rule_cb23beb2c0ac_23 (x : Evidence) :
    review check_cb23beb2c0ac_23 x = .criminal ↔ supported check_cb23beb2c0ac_23 x :=
  supported_iff check_cb23beb2c0ac_23 x
example : tests check_cb23beb2c0ac_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81282ad65c31_29 : Rule := ⟨"81282ad65c31_29", .criminal, "构成犯罪的"⟩
theorem rule_81282ad65c31_29 (x : Evidence) :
    review check_81282ad65c31_29 x = .criminal ↔ supported check_81282ad65c31_29 x :=
  supported_iff check_81282ad65c31_29 x
example : tests check_81282ad65c31_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_eddb072bf372_36 : Rule := ⟨"eddb072bf372_36", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_eddb072bf372_36 (x : Evidence) :
    review check_eddb072bf372_36 x = .follow ↔ supported check_eddb072bf372_36 x :=
  supported_iff check_eddb072bf372_36 x
example : tests check_eddb072bf372_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_970e82d344b8_27 : Rule := ⟨"970e82d344b8_27", .criminal, "构成犯罪的"⟩
theorem rule_970e82d344b8_27 (x : Evidence) :
    review check_970e82d344b8_27 x = .criminal ↔ supported check_970e82d344b8_27 x :=
  supported_iff check_970e82d344b8_27 x
example : tests check_970e82d344b8_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65f26fa73389_57 : Rule := ⟨"65f26fa73389_57", .criminal, "构成犯罪的"⟩
theorem rule_65f26fa73389_57 (x : Evidence) :
    review check_65f26fa73389_57 x = .criminal ↔ supported check_65f26fa73389_57 x :=
  supported_iff check_65f26fa73389_57 x
example : tests check_65f26fa73389_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80292d0d0b18_47 : Rule := ⟨"80292d0d0b18_47", .criminal, "构成犯罪的"⟩
theorem rule_80292d0d0b18_47 (x : Evidence) :
    review check_80292d0d0b18_47 x = .criminal ↔ supported check_80292d0d0b18_47 x :=
  supported_iff check_80292d0d0b18_47 x
example : tests check_80292d0d0b18_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80292d0d0b18_48 : Rule := ⟨"80292d0d0b18_48", .criminal, "构成犯罪的"⟩
theorem rule_80292d0d0b18_48 (x : Evidence) :
    review check_80292d0d0b18_48 x = .criminal ↔ supported check_80292d0d0b18_48 x :=
  supported_iff check_80292d0d0b18_48 x
example : tests check_80292d0d0b18_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b5b6e0a5ba0_39 : Rule := ⟨"3b5b6e0a5ba0_39", .criminal, "构成犯罪的"⟩
theorem rule_3b5b6e0a5ba0_39 (x : Evidence) :
    review check_3b5b6e0a5ba0_39 x = .criminal ↔ supported check_3b5b6e0a5ba0_39 x :=
  supported_iff check_3b5b6e0a5ba0_39 x
example : tests check_3b5b6e0a5ba0_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06e405dce61d_34 : Rule := ⟨"06e405dce61d_34", .criminal, "构成犯罪的"⟩
theorem rule_06e405dce61d_34 (x : Evidence) :
    review check_06e405dce61d_34 x = .criminal ↔ supported check_06e405dce61d_34 x :=
  supported_iff check_06e405dce61d_34 x
example : tests check_06e405dce61d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市堆场扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20
原文节选
第十六条（节选）　违反本条例的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b6e44c453ae2_16 : Rule := ⟨"b6e44c453ae2_16", .regulations, "违反本条例的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b6e44c453ae2_16 (x : Evidence) :
    review check_b6e44c453ae2_16 x = .follow ↔ supported check_b6e44c453ae2_16 x :=
  supported_iff check_b6e44c453ae2_16 x
example : tests check_b6e44c453ae2_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2adb98857260_40 : Rule := ⟨"2adb98857260_40", .criminal, "构成犯罪的"⟩
theorem rule_2adb98857260_40 (x : Evidence) :
    review check_2adb98857260_40 x = .criminal ↔ supported check_2adb98857260_40 x :=
  supported_iff check_2adb98857260_40 x
example : tests check_2adb98857260_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2adb98857260_41 : Rule := ⟨"2adb98857260_41", .criminal, "构成犯罪的"⟩
theorem rule_2adb98857260_41 (x : Evidence) :
    review check_2adb98857260_41 x = .criminal ↔ supported check_2adb98857260_41 x :=
  supported_iff check_2adb98857260_41 x
example : tests check_2adb98857260_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第二十条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c890c1d4b3fe_20 : Rule := ⟨"c890c1d4b3fe_20", .criminal, "构成犯罪的"⟩
theorem rule_c890c1d4b3fe_20 (x : Evidence) :
    review check_c890c1d4b3fe_20 x = .criminal ↔ supported check_c890c1d4b3fe_20 x :=
  supported_iff check_c890c1d4b3fe_20 x
example : tests check_c890c1d4b3fe_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c890c1d4b3fe_21 : Rule := ⟨"c890c1d4b3fe_21", .criminal, "构成犯罪的"⟩
theorem rule_c890c1d4b3fe_21 (x : Evidence) :
    review check_c890c1d4b3fe_21 x = .criminal ↔ supported check_c890c1d4b3fe_21 x :=
  supported_iff check_c890c1d4b3fe_21 x
example : tests check_c890c1d4b3fe_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6de4a3562e15_35 : Rule := ⟨"6de4a3562e15_35", .criminal, "构成犯罪的"⟩
theorem rule_6de4a3562e15_35 (x : Evidence) :
    review check_6de4a3562e15_35 x = .criminal ↔ supported check_6de4a3562e15_35 x :=
  supported_iff check_6de4a3562e15_35 x
example : tests check_6de4a3562e15_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6de4a3562e15_36 : Rule := ⟨"6de4a3562e15_36", .criminal, "构成犯罪的"⟩
theorem rule_6de4a3562e15_36 (x : Evidence) :
    review check_6de4a3562e15_36 x = .criminal ↔ supported check_6de4a3562e15_36 x :=
  supported_iff check_6de4a3562e15_36 x
example : tests check_6de4a3562e15_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6de4a3562e15_39 : Rule := ⟨"6de4a3562e15_39", .criminal, "构成犯罪的"⟩
theorem rule_6de4a3562e15_39 (x : Evidence) :
    review check_6de4a3562e15_39 x = .criminal ↔ supported check_6de4a3562e15_39 x :=
  supported_iff check_6de4a3562e15_39 x
example : tests check_6de4a3562e15_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7540a8dd8169_36 : Rule := ⟨"7540a8dd8169_36", .criminal, "构成犯罪的"⟩
theorem rule_7540a8dd8169_36 (x : Evidence) :
    review check_7540a8dd8169_36 x = .criminal ↔ supported check_7540a8dd8169_36 x :=
  supported_iff check_7540a8dd8169_36 x
example : tests check_7540a8dd8169_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a6006ead327_27 : Rule := ⟨"6a6006ead327_27", .criminal, "构成犯罪的"⟩
theorem rule_6a6006ead327_27 (x : Evidence) :
    review check_6a6006ead327_27 x = .criminal ↔ supported check_6a6006ead327_27 x :=
  supported_iff check_6a6006ead327_27 x
example : tests check_6a6006ead327_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a6006ead327_28 : Rule := ⟨"6a6006ead327_28", .criminal, "构成犯罪的"⟩
theorem rule_6a6006ead327_28 (x : Evidence) :
    review check_6a6006ead327_28 x = .criminal ↔ supported check_6a6006ead327_28 x :=
  supported_iff check_6a6006ead327_28 x
example : tests check_6a6006ead327_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第七十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_59f22f234ef8_70 : Rule := ⟨"59f22f234ef8_70", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_59f22f234ef8_70 (x : Evidence) :
    review check_59f22f234ef8_70 x = .follow ↔ supported check_59f22f234ef8_70 x :=
  supported_iff check_59f22f234ef8_70 x
example : tests check_59f22f234ef8_70 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c77d50ab62f6_25 : Rule := ⟨"c77d50ab62f6_25", .criminal, "构成犯罪的"⟩
theorem rule_c77d50ab62f6_25 (x : Evidence) :
    review check_c77d50ab62f6_25 x = .criminal ↔ supported check_c77d50ab62f6_25 x :=
  supported_iff check_c77d50ab62f6_25 x
example : tests check_c77d50ab62f6_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d737ae02982_29 : Rule := ⟨"1d737ae02982_29", .criminal, "构成犯罪的"⟩
theorem rule_1d737ae02982_29 (x : Evidence) :
    review check_1d737ae02982_29 x = .criminal ↔ supported check_1d737ae02982_29 x :=
  supported_iff check_1d737ae02982_29 x
example : tests check_1d737ae02982_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d737ae02982_30 : Rule := ⟨"1d737ae02982_30", .criminal, "构成犯罪的"⟩
theorem rule_1d737ae02982_30 (x : Evidence) :
    review check_1d737ae02982_30 x = .criminal ↔ supported check_1d737ae02982_30 x :=
  supported_iff check_1d737ae02982_30 x
example : tests check_1d737ae02982_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1d737ae02982_32 : Rule := ⟨"1d737ae02982_32", .criminal, "构成犯罪的"⟩
theorem rule_1d737ae02982_32 (x : Evidence) :
    review check_1d737ae02982_32 x = .criminal ↔ supported check_1d737ae02982_32 x :=
  supported_iff check_1d737ae02982_32 x
example : tests check_1d737ae02982_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_429bfc4bafa0_20 : Rule := ⟨"429bfc4bafa0_20", .criminal, "构成犯罪的"⟩
theorem rule_429bfc4bafa0_20 (x : Evidence) :
    review check_429bfc4bafa0_20 x = .criminal ↔ supported check_429bfc4bafa0_20 x :=
  supported_iff check_429bfc4bafa0_20 x
example : tests check_429bfc4bafa0_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_429bfc4bafa0_21 : Rule := ⟨"429bfc4bafa0_21", .criminal, "构成犯罪的"⟩
theorem rule_429bfc4bafa0_21 (x : Evidence) :
    review check_429bfc4bafa0_21 x = .criminal ↔ supported check_429bfc4bafa0_21 x :=
  supported_iff check_429bfc4bafa0_21 x
example : tests check_429bfc4bafa0_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3d245287a44_38 : Rule := ⟨"a3d245287a44_38", .criminal, "构成犯罪的"⟩
theorem rule_a3d245287a44_38 (x : Evidence) :
    review check_a3d245287a44_38 x = .criminal ↔ supported check_a3d245287a44_38 x :=
  supported_iff check_a3d245287a44_38 x
example : tests check_a3d245287a44_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cf206011961_40 : Rule := ⟨"8cf206011961_40", .criminal, "构成犯罪的"⟩
theorem rule_8cf206011961_40 (x : Evidence) :
    review check_8cf206011961_40 x = .criminal ↔ supported check_8cf206011961_40 x :=
  supported_iff check_8cf206011961_40 x
example : tests check_8cf206011961_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
