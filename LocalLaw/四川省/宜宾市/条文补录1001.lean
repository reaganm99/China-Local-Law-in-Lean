import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_b4f1c5c264b9_45 : Rule := ⟨"b4f1c5c264b9_45", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_b4f1c5c264b9_45 (x : Evidence) :
    review check_b4f1c5c264b9_45 x = .follow ↔ supported check_b4f1c5c264b9_45 x :=
  supported_iff check_b4f1c5c264b9_45 x
example : tests check_b4f1c5c264b9_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5791222809b9_39 : Rule := ⟨"5791222809b9_39", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5791222809b9_39 (x : Evidence) :
    review check_5791222809b9_39 x = .follow ↔ supported check_5791222809b9_39 x :=
  supported_iff check_5791222809b9_39 x
example : tests check_5791222809b9_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_614c6c0a2801_41 : Rule := ⟨"614c6c0a2801_41", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_614c6c0a2801_41 (x : Evidence) :
    review check_614c6c0a2801_41 x = .follow ↔ supported check_614c6c0a2801_41 x :=
  supported_iff check_614c6c0a2801_41 x
example : tests check_614c6c0a2801_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_2cebf5a3fb07_27 : Rule := ⟨"2cebf5a3fb07_27", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_2cebf5a3fb07_27 (x : Evidence) :
    review check_2cebf5a3fb07_27 x = .follow ↔ supported check_2cebf5a3fb07_27 x :=
  supported_iff check_2cebf5a3fb07_27 x
example : tests check_2cebf5a3fb07_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_d25f127fa427_40 : Rule := ⟨"d25f127fa427_40", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_d25f127fa427_40 (x : Evidence) :
    review check_d25f127fa427_40 x = .follow ↔ supported check_d25f127fa427_40 x :=
  supported_iff check_d25f127fa427_40 x
example : tests check_d25f127fa427_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9c7c73fd3ca0_27 : Rule := ⟨"9c7c73fd3ca0_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9c7c73fd3ca0_27 (x : Evidence) :
    review check_9c7c73fd3ca0_27 x = .follow ↔ supported check_9c7c73fd3ca0_27 x :=
  supported_iff check_9c7c73fd3ca0_27 x
example : tests check_9c7c73fd3ca0_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_bfd71880517c_42 : Rule := ⟨"bfd71880517c_42", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_bfd71880517c_42 (x : Evidence) :
    review check_bfd71880517c_42 x = .follow ↔ supported check_bfd71880517c_42 x :=
  supported_iff check_bfd71880517c_42 x
example : tests check_bfd71880517c_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17c773133541_36 : Rule := ⟨"17c773133541_36", .criminal, "构成犯罪的"⟩
theorem rule_17c773133541_36 (x : Evidence) :
    review check_17c773133541_36 x = .criminal ↔ supported check_17c773133541_36 x :=
  supported_iff check_17c773133541_36 x
example : tests check_17c773133541_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e092c89d0bea_26 : Rule := ⟨"e092c89d0bea_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e092c89d0bea_26 (x : Evidence) :
    review check_e092c89d0bea_26 x = .follow ↔ supported check_e092c89d0bea_26 x :=
  supported_iff check_e092c89d0bea_26 x
example : tests check_e092c89d0bea_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dbf9364c4ded_31 : Rule := ⟨"dbf9364c4ded_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_dbf9364c4ded_31 (x : Evidence) :
    review check_dbf9364c4ded_31 x = .follow ↔ supported check_dbf9364c4ded_31 x :=
  supported_iff check_dbf9364c4ded_31 x
example : tests check_dbf9364c4ded_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
