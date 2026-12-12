import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_a4c7a87c16d3_3 : Rule := ⟨"a4c7a87c16d3_3", .statutes, "法律另有规定的"⟩
theorem rule_a4c7a87c16d3_3 (x : Evidence) :
    review check_a4c7a87c16d3_3 x = .follow ↔ supported check_a4c7a87c16d3_3 x :=
  supported_iff check_a4c7a87c16d3_3 x
example : tests check_a4c7a87c16d3_3 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a7a2972cd09_37 : Rule := ⟨"5a7a2972cd09_37", .criminal, "构成犯罪的"⟩
theorem rule_5a7a2972cd09_37 (x : Evidence) :
    review check_5a7a2972cd09_37 x = .criminal ↔ supported check_5a7a2972cd09_37 x :=
  supported_iff check_5a7a2972cd09_37 x
example : tests check_5a7a2972cd09_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61d3247671f5_43 : Rule := ⟨"61d3247671f5_43", .criminal, "构成犯罪的"⟩
theorem rule_61d3247671f5_43 (x : Evidence) :
    review check_61d3247671f5_43 x = .criminal ↔ supported check_61d3247671f5_43 x :=
  supported_iff check_61d3247671f5_43 x
example : tests check_61d3247671f5_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40da93d32d88_23 : Rule := ⟨"40da93d32d88_23", .criminal, "构成犯罪的"⟩
theorem rule_40da93d32d88_23 (x : Evidence) :
    review check_40da93d32d88_23 x = .criminal ↔ supported check_40da93d32d88_23 x :=
  supported_iff check_40da93d32d88_23 x
example : tests check_40da93d32d88_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b64c880e607e_22 : Rule := ⟨"b64c880e607e_22", .criminal, "构成犯罪的"⟩
theorem rule_b64c880e607e_22 (x : Evidence) :
    review check_b64c880e607e_22 x = .criminal ↔ supported check_b64c880e607e_22 x :=
  supported_iff check_b64c880e607e_22 x
example : tests check_b64c880e607e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b64c880e607e_24 : Rule := ⟨"b64c880e607e_24", .criminal, "构成犯罪的"⟩
theorem rule_b64c880e607e_24 (x : Evidence) :
    review check_b64c880e607e_24 x = .criminal ↔ supported check_b64c880e607e_24 x :=
  supported_iff check_b64c880e607e_24 x
example : tests check_b64c880e607e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7584c1216666_30 : Rule := ⟨"7584c1216666_30", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7584c1216666_30 (x : Evidence) :
    review check_7584c1216666_30 x = .follow ↔ supported check_7584c1216666_30 x :=
  supported_iff check_7584c1216666_30 x
example : tests check_7584c1216666_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7584c1216666_33 : Rule := ⟨"7584c1216666_33", .criminal, "构成犯罪的"⟩
theorem rule_7584c1216666_33 (x : Evidence) :
    review check_7584c1216666_33 x = .criminal ↔ supported check_7584c1216666_33 x :=
  supported_iff check_7584c1216666_33 x
example : tests check_7584c1216666_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_56f412c2b1ac_32 : Rule := ⟨"56f412c2b1ac_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_56f412c2b1ac_32 (x : Evidence) :
    review check_56f412c2b1ac_32 x = .follow ↔ supported check_56f412c2b1ac_32 x :=
  supported_iff check_56f412c2b1ac_32 x
example : tests check_56f412c2b1ac_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56f412c2b1ac_35 : Rule := ⟨"56f412c2b1ac_35", .criminal, "构成犯罪的"⟩
theorem rule_56f412c2b1ac_35 (x : Evidence) :
    review check_56f412c2b1ac_35 x = .criminal ↔ supported check_56f412c2b1ac_35 x :=
  supported_iff check_56f412c2b1ac_35 x
example : tests check_56f412c2b1ac_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十七条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_727bdd820ceb_27 : Rule := ⟨"727bdd820ceb_27", .regulations, "对违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_727bdd820ceb_27 (x : Evidence) :
    review check_727bdd820ceb_27 x = .follow ↔ supported check_727bdd820ceb_27 x :=
  supported_iff check_727bdd820ceb_27 x
example : tests check_727bdd820ceb_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a432044acb04_41 : Rule := ⟨"a432044acb04_41", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a432044acb04_41 (x : Evidence) :
    review check_a432044acb04_41 x = .follow ↔ supported check_a432044acb04_41 x :=
  supported_iff check_a432044acb04_41 x
example : tests check_a432044acb04_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
