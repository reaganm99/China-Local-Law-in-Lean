import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第二十三条（节选）　违反本条例的行为，法律、法规另有法律责任规定的，从其规定。
法律法规转致
-/
def check_7701f799edc0_23 : Rule := ⟨"7701f799edc0_23", .regulations, "违反本条例的行为，法律、法规另有法律责任规定的"⟩
theorem rule_7701f799edc0_23 (x : Evidence) :
    review check_7701f799edc0_23 x = .follow ↔ supported check_7701f799edc0_23 x :=
  supported_iff check_7701f799edc0_23 x
example : tests check_7701f799edc0_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1956de628438_28 : Rule := ⟨"1956de628438_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1956de628438_28 (x : Evidence) :
    review check_1956de628438_28 x = .follow ↔ supported check_1956de628438_28 x :=
  supported_iff check_1956de628438_28 x
example : tests check_1956de628438_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1956de628438_31 : Rule := ⟨"1956de628438_31", .criminal, "构成犯罪的"⟩
theorem rule_1956de628438_31 (x : Evidence) :
    review check_1956de628438_31 x = .criminal ↔ supported check_1956de628438_31 x :=
  supported_iff check_1956de628438_31 x
example : tests check_1956de628438_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_64044345efd6_43 : Rule := ⟨"64044345efd6_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_64044345efd6_43 (x : Evidence) :
    review check_64044345efd6_43 x = .follow ↔ supported check_64044345efd6_43 x :=
  supported_iff check_64044345efd6_43 x
example : tests check_64044345efd6_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64044345efd6_44 : Rule := ⟨"64044345efd6_44", .criminal, "构成犯罪的"⟩
theorem rule_64044345efd6_44 (x : Evidence) :
    review check_64044345efd6_44 x = .criminal ↔ supported check_64044345efd6_44 x :=
  supported_iff check_64044345efd6_44 x
example : tests check_64044345efd6_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_39860db91a69_25 : Rule := ⟨"39860db91a69_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_39860db91a69_25 (x : Evidence) :
    review check_39860db91a69_25 x = .follow ↔ supported check_39860db91a69_25 x :=
  supported_iff check_39860db91a69_25 x
example : tests check_39860db91a69_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75bb43cd6416_35 : Rule := ⟨"75bb43cd6416_35", .criminal, "构成犯罪的"⟩
theorem rule_75bb43cd6416_35 (x : Evidence) :
    review check_75bb43cd6416_35 x = .criminal ↔ supported check_75bb43cd6416_35 x :=
  supported_iff check_75bb43cd6416_35 x
example : tests check_75bb43cd6416_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第二十一条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_796a87682c36_21 : Rule := ⟨"796a87682c36_21", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_796a87682c36_21 (x : Evidence) :
    review check_796a87682c36_21 x = .follow ↔ supported check_796a87682c36_21 x :=
  supported_iff check_796a87682c36_21 x
example : tests check_796a87682c36_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40c5c9fb2cc4_20 : Rule := ⟨"40c5c9fb2cc4_20", .criminal, "构成犯罪的"⟩
theorem rule_40c5c9fb2cc4_20 (x : Evidence) :
    review check_40c5c9fb2cc4_20 x = .criminal ↔ supported check_40c5c9fb2cc4_20 x :=
  supported_iff check_40c5c9fb2cc4_20 x
example : tests check_40c5c9fb2cc4_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f912e94e4d4f_19 : Rule := ⟨"f912e94e4d4f_19", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f912e94e4d4f_19 (x : Evidence) :
    review check_f912e94e4d4f_19 x = .follow ↔ supported check_f912e94e4d4f_19 x :=
  supported_iff check_f912e94e4d4f_19 x
example : tests check_f912e94e4d4f_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f912e94e4d4f_21 : Rule := ⟨"f912e94e4d4f_21", .criminal, "构成犯罪的"⟩
theorem rule_f912e94e4d4f_21 (x : Evidence) :
    review check_f912e94e4d4f_21 x = .criminal ↔ supported check_f912e94e4d4f_21 x :=
  supported_iff check_f912e94e4d4f_21 x
example : tests check_f912e94e4d4f_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9010004980d3_38 : Rule := ⟨"9010004980d3_38", .criminal, "构成犯罪的"⟩
theorem rule_9010004980d3_38 (x : Evidence) :
    review check_9010004980d3_38 x = .criminal ↔ supported check_9010004980d3_38 x :=
  supported_iff check_9010004980d3_38 x
example : tests check_9010004980d3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
