import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31bb5a12b321_31 : Rule := ⟨"31bb5a12b321_31", .criminal, "构成犯罪的"⟩
theorem rule_31bb5a12b321_31 (x : Evidence) :
    review check_31bb5a12b321_31 x = .criminal ↔ supported check_31bb5a12b321_31 x :=
  supported_iff check_31bb5a12b321_31 x
example : tests check_31bb5a12b321_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_31bb5a12b321_34 : Rule := ⟨"31bb5a12b321_34", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_31bb5a12b321_34 (x : Evidence) :
    review check_31bb5a12b321_34 x = .follow ↔ supported check_31bb5a12b321_34 x :=
  supported_iff check_31bb5a12b321_34 x
example : tests check_31bb5a12b321_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f76cb9b8cb10_18 : Rule := ⟨"f76cb9b8cb10_18", .criminal, "构成犯罪的"⟩
theorem rule_f76cb9b8cb10_18 (x : Evidence) :
    review check_f76cb9b8cb10_18 x = .criminal ↔ supported check_f76cb9b8cb10_18 x :=
  supported_iff check_f76cb9b8cb10_18 x
example : tests check_f76cb9b8cb10_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f76cb9b8cb10_20 : Rule := ⟨"f76cb9b8cb10_20", .criminal, "构成犯罪的"⟩
theorem rule_f76cb9b8cb10_20 (x : Evidence) :
    review check_f76cb9b8cb10_20 x = .criminal ↔ supported check_f76cb9b8cb10_20 x :=
  supported_iff check_f76cb9b8cb10_20 x
example : tests check_f76cb9b8cb10_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbef9b900c60_25 : Rule := ⟨"cbef9b900c60_25", .criminal, "构成犯罪的"⟩
theorem rule_cbef9b900c60_25 (x : Evidence) :
    review check_cbef9b900c60_25 x = .criminal ↔ supported check_cbef9b900c60_25 x :=
  supported_iff check_cbef9b900c60_25 x
example : tests check_cbef9b900c60_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7241e41a0088_39 : Rule := ⟨"7241e41a0088_39", .criminal, "构成犯罪的"⟩
theorem rule_7241e41a0088_39 (x : Evidence) :
    review check_7241e41a0088_39 x = .criminal ↔ supported check_7241e41a0088_39 x :=
  supported_iff check_7241e41a0088_39 x
example : tests check_7241e41a0088_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7241e41a0088_46 : Rule := ⟨"7241e41a0088_46", .criminal, "构成犯罪的"⟩
theorem rule_7241e41a0088_46 (x : Evidence) :
    review check_7241e41a0088_46 x = .criminal ↔ supported check_7241e41a0088_46 x :=
  supported_iff check_7241e41a0088_46 x
example : tests check_7241e41a0088_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c9a72f5d49e_23 : Rule := ⟨"9c9a72f5d49e_23", .criminal, "构成犯罪的"⟩
theorem rule_9c9a72f5d49e_23 (x : Evidence) :
    review check_9c9a72f5d49e_23 x = .criminal ↔ supported check_9c9a72f5d49e_23 x :=
  supported_iff check_9c9a72f5d49e_23 x
example : tests check_9c9a72f5d49e_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b7e3df0e11c_38 : Rule := ⟨"8b7e3df0e11c_38", .criminal, "构成犯罪的"⟩
theorem rule_8b7e3df0e11c_38 (x : Evidence) :
    review check_8b7e3df0e11c_38 x = .criminal ↔ supported check_8b7e3df0e11c_38 x :=
  supported_iff check_8b7e3df0e11c_38 x
example : tests check_8b7e3df0e11c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29ecb65061d1_25 : Rule := ⟨"29ecb65061d1_25", .criminal, "构成犯罪的"⟩
theorem rule_29ecb65061d1_25 (x : Evidence) :
    review check_29ecb65061d1_25 x = .criminal ↔ supported check_29ecb65061d1_25 x :=
  supported_iff check_29ecb65061d1_25 x
example : tests check_29ecb65061d1_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29ecb65061d1_28 : Rule := ⟨"29ecb65061d1_28", .criminal, "构成犯罪的"⟩
theorem rule_29ecb65061d1_28 (x : Evidence) :
    review check_29ecb65061d1_28 x = .criminal ↔ supported check_29ecb65061d1_28 x :=
  supported_iff check_29ecb65061d1_28 x
example : tests check_29ecb65061d1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_6d97ed1f1c34_23 : Rule := ⟨"6d97ed1f1c34_23", .judicial, "构成犯罪的"⟩
theorem rule_6d97ed1f1c34_23 (x : Evidence) :
    review check_6d97ed1f1c34_23 x = .judicial ↔ supported check_6d97ed1f1c34_23 x :=
  supported_iff check_6d97ed1f1c34_23 x
example : tests check_6d97ed1f1c34_23 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ffe1730425c_38 : Rule := ⟨"7ffe1730425c_38", .criminal, "构成犯罪的"⟩
theorem rule_7ffe1730425c_38 (x : Evidence) :
    review check_7ffe1730425c_38 x = .criminal ↔ supported check_7ffe1730425c_38 x :=
  supported_iff check_7ffe1730425c_38 x
example : tests check_7ffe1730425c_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d43a677dec4_42 : Rule := ⟨"2d43a677dec4_42", .criminal, "构成犯罪的"⟩
theorem rule_2d43a677dec4_42 (x : Evidence) :
    review check_2d43a677dec4_42 x = .criminal ↔ supported check_2d43a677dec4_42 x :=
  supported_iff check_2d43a677dec4_42 x
example : tests check_2d43a677dec4_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cadff61806c5_30 : Rule := ⟨"cadff61806c5_30", .criminal, "构成犯罪的"⟩
theorem rule_cadff61806c5_30 (x : Evidence) :
    review check_cadff61806c5_30 x = .criminal ↔ supported check_cadff61806c5_30 x :=
  supported_iff check_cadff61806c5_30 x
example : tests check_cadff61806c5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_499e39475d2a_72 : Rule := ⟨"499e39475d2a_72", .criminal, "构成犯罪的"⟩
theorem rule_499e39475d2a_72 (x : Evidence) :
    review check_499e39475d2a_72 x = .criminal ↔ supported check_499e39475d2a_72 x :=
  supported_iff check_499e39475d2a_72 x
example : tests check_499e39475d2a_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0ec61b188f2_18 : Rule := ⟨"c0ec61b188f2_18", .criminal, "构成犯罪的"⟩
theorem rule_c0ec61b188f2_18 (x : Evidence) :
    review check_c0ec61b188f2_18 x = .criminal ↔ supported check_c0ec61b188f2_18 x :=
  supported_iff check_c0ec61b188f2_18 x
example : tests check_c0ec61b188f2_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87f7cfd59687_35 : Rule := ⟨"87f7cfd59687_35", .criminal, "构成犯罪的"⟩
theorem rule_87f7cfd59687_35 (x : Evidence) :
    review check_87f7cfd59687_35 x = .criminal ↔ supported check_87f7cfd59687_35 x :=
  supported_iff check_87f7cfd59687_35 x
example : tests check_87f7cfd59687_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
