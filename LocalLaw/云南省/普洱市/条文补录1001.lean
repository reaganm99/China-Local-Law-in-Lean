import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e62bd00764a_43 : Rule := ⟨"0e62bd00764a_43", .criminal, "构成犯罪的"⟩
theorem rule_0e62bd00764a_43 (x : Evidence) :
    review check_0e62bd00764a_43 x = .criminal ↔ supported check_0e62bd00764a_43 x :=
  supported_iff check_0e62bd00764a_43 x
example : tests check_0e62bd00764a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e62bd00764a_44 : Rule := ⟨"0e62bd00764a_44", .criminal, "构成犯罪的"⟩
theorem rule_0e62bd00764a_44 (x : Evidence) :
    review check_0e62bd00764a_44 x = .criminal ↔ supported check_0e62bd00764a_44 x :=
  supported_iff check_0e62bd00764a_44 x
example : tests check_0e62bd00764a_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e62bd00764a_45 : Rule := ⟨"0e62bd00764a_45", .criminal, "构成犯罪的"⟩
theorem rule_0e62bd00764a_45 (x : Evidence) :
    review check_0e62bd00764a_45 x = .criminal ↔ supported check_0e62bd00764a_45 x :=
  supported_iff check_0e62bd00764a_45 x
example : tests check_0e62bd00764a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c20b556d0919_28 : Rule := ⟨"c20b556d0919_28", .criminal, "构成犯罪的"⟩
theorem rule_c20b556d0919_28 (x : Evidence) :
    review check_c20b556d0919_28 x = .criminal ↔ supported check_c20b556d0919_28 x :=
  supported_iff check_c20b556d0919_28 x
example : tests check_c20b556d0919_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0f3b68a7826_19 : Rule := ⟨"c0f3b68a7826_19", .criminal, "构成犯罪的"⟩
theorem rule_c0f3b68a7826_19 (x : Evidence) :
    review check_c0f3b68a7826_19 x = .criminal ↔ supported check_c0f3b68a7826_19 x :=
  supported_iff check_c0f3b68a7826_19 x
example : tests check_c0f3b68a7826_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第二十条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_c0f3b68a7826_20 : Rule := ⟨"c0f3b68a7826_20", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_c0f3b68a7826_20 (x : Evidence) :
    review check_c0f3b68a7826_20 x = .follow ↔ supported check_c0f3b68a7826_20 x :=
  supported_iff check_c0f3b68a7826_20 x
example : tests check_c0f3b68a7826_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e8aec98c0c4_36 : Rule := ⟨"0e8aec98c0c4_36", .criminal, "构成犯罪的"⟩
theorem rule_0e8aec98c0c4_36 (x : Evidence) :
    review check_0e8aec98c0c4_36 x = .criminal ↔ supported check_0e8aec98c0c4_36 x :=
  supported_iff check_0e8aec98c0c4_36 x
example : tests check_0e8aec98c0c4_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e8aec98c0c4_37 : Rule := ⟨"0e8aec98c0c4_37", .criminal, "构成犯罪的"⟩
theorem rule_0e8aec98c0c4_37 (x : Evidence) :
    review check_0e8aec98c0c4_37 x = .criminal ↔ supported check_0e8aec98c0c4_37 x :=
  supported_iff check_0e8aec98c0c4_37 x
example : tests check_0e8aec98c0c4_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a29d372d04ca_28 : Rule := ⟨"a29d372d04ca_28", .criminal, "构成犯罪的"⟩
theorem rule_a29d372d04ca_28 (x : Evidence) :
    review check_a29d372d04ca_28 x = .criminal ↔ supported check_a29d372d04ca_28 x :=
  supported_iff check_a29d372d04ca_28 x
example : tests check_a29d372d04ca_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_a29d372d04ca_29 : Rule := ⟨"a29d372d04ca_29", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_a29d372d04ca_29 (x : Evidence) :
    review check_a29d372d04ca_29 x = .follow ↔ supported check_a29d372d04ca_29 x :=
  supported_iff check_a29d372d04ca_29 x
example : tests check_a29d372d04ca_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f12ed2a15e7_30 : Rule := ⟨"4f12ed2a15e7_30", .criminal, "构成犯罪的"⟩
theorem rule_4f12ed2a15e7_30 (x : Evidence) :
    review check_4f12ed2a15e7_30 x = .criminal ↔ supported check_4f12ed2a15e7_30 x :=
  supported_iff check_4f12ed2a15e7_30 x
example : tests check_4f12ed2a15e7_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_445492ab2ce7_40 : Rule := ⟨"445492ab2ce7_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_445492ab2ce7_40 (x : Evidence) :
    review check_445492ab2ce7_40 x = .follow ↔ supported check_445492ab2ce7_40 x :=
  supported_iff check_445492ab2ce7_40 x
example : tests check_445492ab2ce7_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_445492ab2ce7_42 : Rule := ⟨"445492ab2ce7_42", .criminal, "构成犯罪的"⟩
theorem rule_445492ab2ce7_42 (x : Evidence) :
    review check_445492ab2ce7_42 x = .criminal ↔ supported check_445492ab2ce7_42 x :=
  supported_iff check_445492ab2ce7_42 x
example : tests check_445492ab2ce7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《普洱市茶马古道文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee
原文节选
第十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a6f9c0e63912_16 : Rule := ⟨"a6f9c0e63912_16", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a6f9c0e63912_16 (x : Evidence) :
    review check_a6f9c0e63912_16 x = .follow ↔ supported check_a6f9c0e63912_16 x :=
  supported_iff check_a6f9c0e63912_16 x
example : tests check_a6f9c0e63912_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
