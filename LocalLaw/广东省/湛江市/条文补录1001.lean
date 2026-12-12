import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ef5102b19337_32 : Rule := ⟨"ef5102b19337_32", .criminal, "构成犯罪的"⟩
theorem rule_ef5102b19337_32 (x : Evidence) :
    review check_ef5102b19337_32 x = .criminal ↔ supported check_ef5102b19337_32 x :=
  supported_iff check_ef5102b19337_32 x
example : tests check_ef5102b19337_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac42e859a8df_19 : Rule := ⟨"ac42e859a8df_19", .criminal, "构成犯罪的"⟩
theorem rule_ac42e859a8df_19 (x : Evidence) :
    review check_ac42e859a8df_19 x = .criminal ↔ supported check_ac42e859a8df_19 x :=
  supported_iff check_ac42e859a8df_19 x
example : tests check_ac42e859a8df_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d16a7ba4c34c_42 : Rule := ⟨"d16a7ba4c34c_42", .criminal, "构成犯罪的"⟩
theorem rule_d16a7ba4c34c_42 (x : Evidence) :
    review check_d16a7ba4c34c_42 x = .criminal ↔ supported check_d16a7ba4c34c_42 x :=
  supported_iff check_d16a7ba4c34c_42 x
example : tests check_d16a7ba4c34c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c29fa8beeac_37 : Rule := ⟨"2c29fa8beeac_37", .criminal, "构成犯罪的"⟩
theorem rule_2c29fa8beeac_37 (x : Evidence) :
    review check_2c29fa8beeac_37 x = .criminal ↔ supported check_2c29fa8beeac_37 x :=
  supported_iff check_2c29fa8beeac_37 x
example : tests check_2c29fa8beeac_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_78d00f07eaef_42 : Rule := ⟨"78d00f07eaef_42", .criminal, "构成犯罪的"⟩
theorem rule_78d00f07eaef_42 (x : Evidence) :
    review check_78d00f07eaef_42 x = .criminal ↔ supported check_78d00f07eaef_42 x :=
  supported_iff check_78d00f07eaef_42 x
example : tests check_78d00f07eaef_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40ff8699c5b7_19 : Rule := ⟨"40ff8699c5b7_19", .criminal, "构成犯罪的"⟩
theorem rule_40ff8699c5b7_19 (x : Evidence) :
    review check_40ff8699c5b7_19 x = .criminal ↔ supported check_40ff8699c5b7_19 x :=
  supported_iff check_40ff8699c5b7_19 x
example : tests check_40ff8699c5b7_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee0619a55864_34 : Rule := ⟨"ee0619a55864_34", .criminal, "构成犯罪的"⟩
theorem rule_ee0619a55864_34 (x : Evidence) :
    review check_ee0619a55864_34 x = .criminal ↔ supported check_ee0619a55864_34 x :=
  supported_iff check_ee0619a55864_34 x
example : tests check_ee0619a55864_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
