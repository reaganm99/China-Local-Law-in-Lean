import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_842378fc4b13_29 : Rule := ⟨"842378fc4b13_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_842378fc4b13_29 (x : Evidence) :
    review check_842378fc4b13_29 x = .follow ↔ supported check_842378fc4b13_29 x :=
  supported_iff check_842378fc4b13_29 x
example : tests check_842378fc4b13_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_842378fc4b13_31 : Rule := ⟨"842378fc4b13_31", .criminal, "构成犯罪的"⟩
theorem rule_842378fc4b13_31 (x : Evidence) :
    review check_842378fc4b13_31 x = .criminal ↔ supported check_842378fc4b13_31 x :=
  supported_iff check_842378fc4b13_31 x
example : tests check_842378fc4b13_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6aed884532a2_27 : Rule := ⟨"6aed884532a2_27", .criminal, "构成犯罪的"⟩
theorem rule_6aed884532a2_27 (x : Evidence) :
    review check_6aed884532a2_27 x = .criminal ↔ supported check_6aed884532a2_27 x :=
  supported_iff check_6aed884532a2_27 x
example : tests check_6aed884532a2_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6aed884532a2_28 : Rule := ⟨"6aed884532a2_28", .criminal, "构成犯罪的"⟩
theorem rule_6aed884532a2_28 (x : Evidence) :
    review check_6aed884532a2_28 x = .criminal ↔ supported check_6aed884532a2_28 x :=
  supported_iff check_6aed884532a2_28 x
example : tests check_6aed884532a2_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6aed884532a2_29 : Rule := ⟨"6aed884532a2_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6aed884532a2_29 (x : Evidence) :
    review check_6aed884532a2_29 x = .follow ↔ supported check_6aed884532a2_29 x :=
  supported_iff check_6aed884532a2_29 x
example : tests check_6aed884532a2_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_43a6e3d02a74_48 : Rule := ⟨"43a6e3d02a74_48", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_43a6e3d02a74_48 (x : Evidence) :
    review check_43a6e3d02a74_48 x = .follow ↔ supported check_43a6e3d02a74_48 x :=
  supported_iff check_43a6e3d02a74_48 x
example : tests check_43a6e3d02a74_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十三条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_5aca8cfa0025_23 : Rule := ⟨"5aca8cfa0025_23", .statutes, "法律另有规定的"⟩
theorem rule_5aca8cfa0025_23 (x : Evidence) :
    review check_5aca8cfa0025_23 x = .follow ↔ supported check_5aca8cfa0025_23 x :=
  supported_iff check_5aca8cfa0025_23 x
example : tests check_5aca8cfa0025_23 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5aca8cfa0025_37 : Rule := ⟨"5aca8cfa0025_37", .criminal, "构成犯罪的"⟩
theorem rule_5aca8cfa0025_37 (x : Evidence) :
    review check_5aca8cfa0025_37 x = .criminal ↔ supported check_5aca8cfa0025_37 x :=
  supported_iff check_5aca8cfa0025_37 x
example : tests check_5aca8cfa0025_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a8758115b564_28 : Rule := ⟨"a8758115b564_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a8758115b564_28 (x : Evidence) :
    review check_a8758115b564_28 x = .follow ↔ supported check_a8758115b564_28 x :=
  supported_iff check_a8758115b564_28 x
example : tests check_a8758115b564_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_607d4feb01b4_34 : Rule := ⟨"607d4feb01b4_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_607d4feb01b4_34 (x : Evidence) :
    review check_607d4feb01b4_34 x = .follow ↔ supported check_607d4feb01b4_34 x :=
  supported_iff check_607d4feb01b4_34 x
example : tests check_607d4feb01b4_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_607d4feb01b4_37 : Rule := ⟨"607d4feb01b4_37", .criminal, "构成犯罪的"⟩
theorem rule_607d4feb01b4_37 (x : Evidence) :
    review check_607d4feb01b4_37 x = .criminal ↔ supported check_607d4feb01b4_37 x :=
  supported_iff check_607d4feb01b4_37 x
example : tests check_607d4feb01b4_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_35b11c7e1a24_42 : Rule := ⟨"35b11c7e1a24_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_35b11c7e1a24_42 (x : Evidence) :
    review check_35b11c7e1a24_42 x = .follow ↔ supported check_35b11c7e1a24_42 x :=
  supported_iff check_35b11c7e1a24_42 x
example : tests check_35b11c7e1a24_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7120acc21f7_13 : Rule := ⟨"c7120acc21f7_13", .criminal, "构成犯罪的"⟩
theorem rule_c7120acc21f7_13 (x : Evidence) :
    review check_c7120acc21f7_13 x = .criminal ↔ supported check_c7120acc21f7_13 x :=
  supported_iff check_c7120acc21f7_13 x
example : tests check_c7120acc21f7_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c7120acc21f7_14 : Rule := ⟨"c7120acc21f7_14", .criminal, "构成犯罪的"⟩
theorem rule_c7120acc21f7_14 (x : Evidence) :
    review check_c7120acc21f7_14 x = .criminal ↔ supported check_c7120acc21f7_14 x :=
  supported_iff check_c7120acc21f7_14 x
example : tests check_c7120acc21f7_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_af0f8ff53a8a_29 : Rule := ⟨"af0f8ff53a8a_29", .judicial, "构成犯罪的"⟩
theorem rule_af0f8ff53a8a_29 (x : Evidence) :
    review check_af0f8ff53a8a_29 x = .judicial ↔ supported check_af0f8ff53a8a_29 x :=
  supported_iff check_af0f8ff53a8a_29 x
example : tests check_af0f8ff53a8a_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第四十三条（节选）　违反本条例规定，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_2dff372d98cb_43 : Rule := ⟨"2dff372d98cb_43", .regulations, "违反本条例规定，法律、法规有处罚规定的"⟩
theorem rule_2dff372d98cb_43 (x : Evidence) :
    review check_2dff372d98cb_43 x = .follow ↔ supported check_2dff372d98cb_43 x :=
  supported_iff check_2dff372d98cb_43 x
example : tests check_2dff372d98cb_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_999762774db8_25 : Rule := ⟨"999762774db8_25", .criminal, "构成犯罪的"⟩
theorem rule_999762774db8_25 (x : Evidence) :
    review check_999762774db8_25 x = .criminal ↔ supported check_999762774db8_25 x :=
  supported_iff check_999762774db8_25 x
example : tests check_999762774db8_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_999762774db8_26 : Rule := ⟨"999762774db8_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_999762774db8_26 (x : Evidence) :
    review check_999762774db8_26 x = .follow ↔ supported check_999762774db8_26 x :=
  supported_iff check_999762774db8_26 x
example : tests check_999762774db8_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c7ab1e3d7b23_38 : Rule := ⟨"c7ab1e3d7b23_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c7ab1e3d7b23_38 (x : Evidence) :
    review check_c7ab1e3d7b23_38 x = .follow ↔ supported check_c7ab1e3d7b23_38 x :=
  supported_iff check_c7ab1e3d7b23_38 x
example : tests check_c7ab1e3d7b23_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7ab1e3d7b23_46 : Rule := ⟨"c7ab1e3d7b23_46", .criminal, "构成犯罪的"⟩
theorem rule_c7ab1e3d7b23_46 (x : Evidence) :
    review check_c7ab1e3d7b23_46 x = .criminal ↔ supported check_c7ab1e3d7b23_46 x :=
  supported_iff check_c7ab1e3d7b23_46 x
example : tests check_c7ab1e3d7b23_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第八十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61601bbe5521_81 : Rule := ⟨"61601bbe5521_81", .criminal, "构成犯罪的"⟩
theorem rule_61601bbe5521_81 (x : Evidence) :
    review check_61601bbe5521_81 x = .criminal ↔ supported check_61601bbe5521_81 x :=
  supported_iff check_61601bbe5521_81 x
example : tests check_61601bbe5521_81 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61601bbe5521_83 : Rule := ⟨"61601bbe5521_83", .criminal, "构成犯罪的"⟩
theorem rule_61601bbe5521_83 (x : Evidence) :
    review check_61601bbe5521_83 x = .criminal ↔ supported check_61601bbe5521_83 x :=
  supported_iff check_61601bbe5521_83 x
example : tests check_61601bbe5521_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8967444abba4_21 : Rule := ⟨"8967444abba4_21", .criminal, "构成犯罪的"⟩
theorem rule_8967444abba4_21 (x : Evidence) :
    review check_8967444abba4_21 x = .criminal ↔ supported check_8967444abba4_21 x :=
  supported_iff check_8967444abba4_21 x
example : tests check_8967444abba4_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ce0e58db64b_60 : Rule := ⟨"9ce0e58db64b_60", .criminal, "构成犯罪的"⟩
theorem rule_9ce0e58db64b_60 (x : Evidence) :
    review check_9ce0e58db64b_60 x = .criminal ↔ supported check_9ce0e58db64b_60 x :=
  supported_iff check_9ce0e58db64b_60 x
example : tests check_9ce0e58db64b_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_30f08d120002_50 : Rule := ⟨"30f08d120002_50", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_30f08d120002_50 (x : Evidence) :
    review check_30f08d120002_50 x = .follow ↔ supported check_30f08d120002_50 x :=
  supported_iff check_30f08d120002_50 x
example : tests check_30f08d120002_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30f08d120002_54 : Rule := ⟨"30f08d120002_54", .criminal, "构成犯罪的"⟩
theorem rule_30f08d120002_54 (x : Evidence) :
    review check_30f08d120002_54 x = .criminal ↔ supported check_30f08d120002_54 x :=
  supported_iff check_30f08d120002_54 x
example : tests check_30f08d120002_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_412aa4014a8c_48 : Rule := ⟨"412aa4014a8c_48", .criminal, "构成犯罪的"⟩
theorem rule_412aa4014a8c_48 (x : Evidence) :
    review check_412aa4014a8c_48 x = .criminal ↔ supported check_412aa4014a8c_48 x :=
  supported_iff check_412aa4014a8c_48 x
example : tests check_412aa4014a8c_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_412aa4014a8c_50 : Rule := ⟨"412aa4014a8c_50", .criminal, "构成犯罪的"⟩
theorem rule_412aa4014a8c_50 (x : Evidence) :
    review check_412aa4014a8c_50 x = .criminal ↔ supported check_412aa4014a8c_50 x :=
  supported_iff check_412aa4014a8c_50 x
example : tests check_412aa4014a8c_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09c82f26625d_29 : Rule := ⟨"09c82f26625d_29", .criminal, "构成犯罪的"⟩
theorem rule_09c82f26625d_29 (x : Evidence) :
    review check_09c82f26625d_29 x = .criminal ↔ supported check_09c82f26625d_29 x :=
  supported_iff check_09c82f26625d_29 x
example : tests check_09c82f26625d_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_09c82f26625d_31 : Rule := ⟨"09c82f26625d_31", .criminal, "构成犯罪的"⟩
theorem rule_09c82f26625d_31 (x : Evidence) :
    review check_09c82f26625d_31 x = .criminal ↔ supported check_09c82f26625d_31 x :=
  supported_iff check_09c82f26625d_31 x
example : tests check_09c82f26625d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_69f5f8104f3f_43 : Rule := ⟨"69f5f8104f3f_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_69f5f8104f3f_43 (x : Evidence) :
    review check_69f5f8104f3f_43 x = .follow ↔ supported check_69f5f8104f3f_43 x :=
  supported_iff check_69f5f8104f3f_43 x
example : tests check_69f5f8104f3f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c397e3ba8c3_53 : Rule := ⟨"6c397e3ba8c3_53", .criminal, "构成犯罪的"⟩
theorem rule_6c397e3ba8c3_53 (x : Evidence) :
    review check_6c397e3ba8c3_53 x = .criminal ↔ supported check_6c397e3ba8c3_53 x :=
  supported_iff check_6c397e3ba8c3_53 x
example : tests check_6c397e3ba8c3_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_1f60d6f30c91_31 : Rule := ⟨"1f60d6f30c91_31", .regulations, "法律、法规另有规定的"⟩
theorem rule_1f60d6f30c91_31 (x : Evidence) :
    review check_1f60d6f30c91_31 x = .follow ↔ supported check_1f60d6f30c91_31 x :=
  supported_iff check_1f60d6f30c91_31 x
example : tests check_1f60d6f30c91_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f60d6f30c91_47 : Rule := ⟨"1f60d6f30c91_47", .criminal, "构成犯罪的"⟩
theorem rule_1f60d6f30c91_47 (x : Evidence) :
    review check_1f60d6f30c91_47 x = .criminal ↔ supported check_1f60d6f30c91_47 x :=
  supported_iff check_1f60d6f30c91_47 x
example : tests check_1f60d6f30c91_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f60d6f30c91_51 : Rule := ⟨"1f60d6f30c91_51", .criminal, "构成犯罪的"⟩
theorem rule_1f60d6f30c91_51 (x : Evidence) :
    review check_1f60d6f30c91_51 x = .criminal ↔ supported check_1f60d6f30c91_51 x :=
  supported_iff check_1f60d6f30c91_51 x
example : tests check_1f60d6f30c91_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ff23682b654_45 : Rule := ⟨"5ff23682b654_45", .criminal, "构成犯罪的"⟩
theorem rule_5ff23682b654_45 (x : Evidence) :
    review check_5ff23682b654_45 x = .criminal ↔ supported check_5ff23682b654_45 x :=
  supported_iff check_5ff23682b654_45 x
example : tests check_5ff23682b654_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_acfc08276f16_37 : Rule := ⟨"acfc08276f16_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_acfc08276f16_37 (x : Evidence) :
    review check_acfc08276f16_37 x = .follow ↔ supported check_acfc08276f16_37 x :=
  supported_iff check_acfc08276f16_37 x
example : tests check_acfc08276f16_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acfc08276f16_38 : Rule := ⟨"acfc08276f16_38", .criminal, "构成犯罪的"⟩
theorem rule_acfc08276f16_38 (x : Evidence) :
    review check_acfc08276f16_38 x = .criminal ↔ supported check_acfc08276f16_38 x :=
  supported_iff check_acfc08276f16_38 x
example : tests check_acfc08276f16_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_9879d3c21ec6_52 : Rule := ⟨"9879d3c21ec6_52", .judicial, "构成犯罪的"⟩
theorem rule_9879d3c21ec6_52 (x : Evidence) :
    review check_9879d3c21ec6_52 x = .judicial ↔ supported check_9879d3c21ec6_52 x :=
  supported_iff check_9879d3c21ec6_52 x
example : tests check_9879d3c21ec6_52 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_77057484193a_31 : Rule := ⟨"77057484193a_31", .criminal, "构成犯罪的"⟩
theorem rule_77057484193a_31 (x : Evidence) :
    review check_77057484193a_31 x = .criminal ↔ supported check_77057484193a_31 x :=
  supported_iff check_77057484193a_31 x
example : tests check_77057484193a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e5743afd033_37 : Rule := ⟨"2e5743afd033_37", .criminal, "构成犯罪的"⟩
theorem rule_2e5743afd033_37 (x : Evidence) :
    review check_2e5743afd033_37 x = .criminal ↔ supported check_2e5743afd033_37 x :=
  supported_iff check_2e5743afd033_37 x
example : tests check_2e5743afd033_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_dacd27a390c5_55 : Rule := ⟨"dacd27a390c5_55", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_dacd27a390c5_55 (x : Evidence) :
    review check_dacd27a390c5_55 x = .follow ↔ supported check_dacd27a390c5_55 x :=
  supported_iff check_dacd27a390c5_55 x
example : tests check_dacd27a390c5_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dacd27a390c5_59 : Rule := ⟨"dacd27a390c5_59", .criminal, "构成犯罪的"⟩
theorem rule_dacd27a390c5_59 (x : Evidence) :
    review check_dacd27a390c5_59 x = .criminal ↔ supported check_dacd27a390c5_59 x :=
  supported_iff check_dacd27a390c5_59 x
example : tests check_dacd27a390c5_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f317c6cba3f7_33 : Rule := ⟨"f317c6cba3f7_33", .criminal, "构成犯罪的"⟩
theorem rule_f317c6cba3f7_33 (x : Evidence) :
    review check_f317c6cba3f7_33 x = .criminal ↔ supported check_f317c6cba3f7_33 x :=
  supported_iff check_f317c6cba3f7_33 x
example : tests check_f317c6cba3f7_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_46296775661d_44 : Rule := ⟨"46296775661d_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_46296775661d_44 (x : Evidence) :
    review check_46296775661d_44 x = .follow ↔ supported check_46296775661d_44 x :=
  supported_iff check_46296775661d_44 x
example : tests check_46296775661d_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9eb365395497_31 : Rule := ⟨"9eb365395497_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9eb365395497_31 (x : Evidence) :
    review check_9eb365395497_31 x = .follow ↔ supported check_9eb365395497_31 x :=
  supported_iff check_9eb365395497_31 x
example : tests check_9eb365395497_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4793a41b5594_34 : Rule := ⟨"4793a41b5594_34", .judicial, "构成犯罪的"⟩
theorem rule_4793a41b5594_34 (x : Evidence) :
    review check_4793a41b5594_34 x = .judicial ↔ supported check_4793a41b5594_34 x :=
  supported_iff check_4793a41b5594_34 x
example : tests check_4793a41b5594_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_0db41c3d6b38_3 : Rule := ⟨"0db41c3d6b38_3", .regulations, "法律、法规另有规定的"⟩
theorem rule_0db41c3d6b38_3 (x : Evidence) :
    review check_0db41c3d6b38_3 x = .follow ↔ supported check_0db41c3d6b38_3 x :=
  supported_iff check_0db41c3d6b38_3 x
example : tests check_0db41c3d6b38_3 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0db41c3d6b38_22 : Rule := ⟨"0db41c3d6b38_22", .criminal, "构成犯罪的"⟩
theorem rule_0db41c3d6b38_22 (x : Evidence) :
    review check_0db41c3d6b38_22 x = .criminal ↔ supported check_0db41c3d6b38_22 x :=
  supported_iff check_0db41c3d6b38_22 x
example : tests check_0db41c3d6b38_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0db41c3d6b38_23 : Rule := ⟨"0db41c3d6b38_23", .criminal, "构成犯罪的"⟩
theorem rule_0db41c3d6b38_23 (x : Evidence) :
    review check_0db41c3d6b38_23 x = .criminal ↔ supported check_0db41c3d6b38_23 x :=
  supported_iff check_0db41c3d6b38_23 x
example : tests check_0db41c3d6b38_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_2f7b9219ebfa_39 : Rule := ⟨"2f7b9219ebfa_39", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_2f7b9219ebfa_39 (x : Evidence) :
    review check_2f7b9219ebfa_39 x = .follow ↔ supported check_2f7b9219ebfa_39 x :=
  supported_iff check_2f7b9219ebfa_39 x
example : tests check_2f7b9219ebfa_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c436ee3d9097_50 : Rule := ⟨"c436ee3d9097_50", .criminal, "构成犯罪的"⟩
theorem rule_c436ee3d9097_50 (x : Evidence) :
    review check_c436ee3d9097_50 x = .criminal ↔ supported check_c436ee3d9097_50 x :=
  supported_iff check_c436ee3d9097_50 x
example : tests check_c436ee3d9097_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b41c2e8766ba_65 : Rule := ⟨"b41c2e8766ba_65", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b41c2e8766ba_65 (x : Evidence) :
    review check_b41c2e8766ba_65 x = .follow ↔ supported check_b41c2e8766ba_65 x :=
  supported_iff check_b41c2e8766ba_65 x
example : tests check_b41c2e8766ba_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b41c2e8766ba_69 : Rule := ⟨"b41c2e8766ba_69", .criminal, "构成犯罪的"⟩
theorem rule_b41c2e8766ba_69 (x : Evidence) :
    review check_b41c2e8766ba_69 x = .criminal ↔ supported check_b41c2e8766ba_69 x :=
  supported_iff check_b41c2e8766ba_69 x
example : tests check_b41c2e8766ba_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ed205d25778_39 : Rule := ⟨"0ed205d25778_39", .criminal, "构成犯罪的"⟩
theorem rule_0ed205d25778_39 (x : Evidence) :
    review check_0ed205d25778_39 x = .criminal ↔ supported check_0ed205d25778_39 x :=
  supported_iff check_0ed205d25778_39 x
example : tests check_0ed205d25778_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_630ed554cab9_49 : Rule := ⟨"630ed554cab9_49", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_630ed554cab9_49 (x : Evidence) :
    review check_630ed554cab9_49 x = .follow ↔ supported check_630ed554cab9_49 x :=
  supported_iff check_630ed554cab9_49 x
example : tests check_630ed554cab9_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_630ed554cab9_52 : Rule := ⟨"630ed554cab9_52", .criminal, "构成犯罪的"⟩
theorem rule_630ed554cab9_52 (x : Evidence) :
    review check_630ed554cab9_52 x = .criminal ↔ supported check_630ed554cab9_52 x :=
  supported_iff check_630ed554cab9_52 x
example : tests check_630ed554cab9_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_bfe2488d6c84_35 : Rule := ⟨"bfe2488d6c84_35", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_bfe2488d6c84_35 (x : Evidence) :
    review check_bfe2488d6c84_35 x = .follow ↔ supported check_bfe2488d6c84_35 x :=
  supported_iff check_bfe2488d6c84_35 x
example : tests check_bfe2488d6c84_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a143e5bd4fff_40 : Rule := ⟨"a143e5bd4fff_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a143e5bd4fff_40 (x : Evidence) :
    review check_a143e5bd4fff_40 x = .follow ↔ supported check_a143e5bd4fff_40 x :=
  supported_iff check_a143e5bd4fff_40 x
example : tests check_a143e5bd4fff_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a143e5bd4fff_41 : Rule := ⟨"a143e5bd4fff_41", .criminal, "构成犯罪的"⟩
theorem rule_a143e5bd4fff_41 (x : Evidence) :
    review check_a143e5bd4fff_41 x = .criminal ↔ supported check_a143e5bd4fff_41 x :=
  supported_iff check_a143e5bd4fff_41 x
example : tests check_a143e5bd4fff_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a143e5bd4fff_42 : Rule := ⟨"a143e5bd4fff_42", .criminal, "构成犯罪的"⟩
theorem rule_a143e5bd4fff_42 (x : Evidence) :
    review check_a143e5bd4fff_42 x = .criminal ↔ supported check_a143e5bd4fff_42 x :=
  supported_iff check_a143e5bd4fff_42 x
example : tests check_a143e5bd4fff_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a143e5bd4fff_43 : Rule := ⟨"a143e5bd4fff_43", .criminal, "构成犯罪的"⟩
theorem rule_a143e5bd4fff_43 (x : Evidence) :
    review check_a143e5bd4fff_43 x = .criminal ↔ supported check_a143e5bd4fff_43 x :=
  supported_iff check_a143e5bd4fff_43 x
example : tests check_a143e5bd4fff_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
