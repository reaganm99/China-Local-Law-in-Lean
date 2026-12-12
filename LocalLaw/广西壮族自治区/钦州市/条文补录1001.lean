import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4110ab6fce75_33 : Rule := ⟨"4110ab6fce75_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4110ab6fce75_33 (x : Evidence) :
    review check_4110ab6fce75_33 x = .follow ↔ supported check_4110ab6fce75_33 x :=
  supported_iff check_4110ab6fce75_33 x
example : tests check_4110ab6fce75_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9e8259f8f749_24 : Rule := ⟨"9e8259f8f749_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9e8259f8f749_24 (x : Evidence) :
    review check_9e8259f8f749_24 x = .follow ↔ supported check_9e8259f8f749_24 x :=
  supported_iff check_9e8259f8f749_24 x
example : tests check_9e8259f8f749_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c2d1111a3d47_35 : Rule := ⟨"c2d1111a3d47_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c2d1111a3d47_35 (x : Evidence) :
    review check_c2d1111a3d47_35 x = .follow ↔ supported check_c2d1111a3d47_35 x :=
  supported_iff check_c2d1111a3d47_35 x
example : tests check_c2d1111a3d47_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5dae1cc927b7_26 : Rule := ⟨"5dae1cc927b7_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5dae1cc927b7_26 (x : Evidence) :
    review check_5dae1cc927b7_26 x = .follow ↔ supported check_5dae1cc927b7_26 x :=
  supported_iff check_5dae1cc927b7_26 x
example : tests check_5dae1cc927b7_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第十九条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ac45902f3a66_19 : Rule := ⟨"ac45902f3a66_19", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ac45902f3a66_19 (x : Evidence) :
    review check_ac45902f3a66_19 x = .follow ↔ supported check_ac45902f3a66_19 x :=
  supported_iff check_ac45902f3a66_19 x
example : tests check_ac45902f3a66_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
