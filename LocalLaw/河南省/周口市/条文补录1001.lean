import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第三十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_672dc4b1f792_35 : Rule := ⟨"672dc4b1f792_35", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_672dc4b1f792_35 (x : Evidence) :
    review check_672dc4b1f792_35 x = .follow ↔ supported check_672dc4b1f792_35 x :=
  supported_iff check_672dc4b1f792_35 x
example : tests check_672dc4b1f792_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_672dc4b1f792_36 : Rule := ⟨"672dc4b1f792_36", .criminal, "构成犯罪的"⟩
theorem rule_672dc4b1f792_36 (x : Evidence) :
    review check_672dc4b1f792_36 x = .criminal ↔ supported check_672dc4b1f792_36 x :=
  supported_iff check_672dc4b1f792_36 x
example : tests check_672dc4b1f792_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e469d20e0ef2_31 : Rule := ⟨"e469d20e0ef2_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e469d20e0ef2_31 (x : Evidence) :
    review check_e469d20e0ef2_31 x = .follow ↔ supported check_e469d20e0ef2_31 x :=
  supported_iff check_e469d20e0ef2_31 x
example : tests check_e469d20e0ef2_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e469d20e0ef2_34 : Rule := ⟨"e469d20e0ef2_34", .criminal, "构成犯罪的"⟩
theorem rule_e469d20e0ef2_34 (x : Evidence) :
    review check_e469d20e0ef2_34 x = .criminal ↔ supported check_e469d20e0ef2_34 x :=
  supported_iff check_e469d20e0ef2_34 x
example : tests check_e469d20e0ef2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_36b59f62c8a6_64 : Rule := ⟨"36b59f62c8a6_64", .criminal, "构成犯罪的"⟩
theorem rule_36b59f62c8a6_64 (x : Evidence) :
    review check_36b59f62c8a6_64 x = .criminal ↔ supported check_36b59f62c8a6_64 x :=
  supported_iff check_36b59f62c8a6_64 x
example : tests check_36b59f62c8a6_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d287388a737c_39 : Rule := ⟨"d287388a737c_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d287388a737c_39 (x : Evidence) :
    review check_d287388a737c_39 x = .follow ↔ supported check_d287388a737c_39 x :=
  supported_iff check_d287388a737c_39 x
example : tests check_d287388a737c_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d287388a737c_45 : Rule := ⟨"d287388a737c_45", .criminal, "构成犯罪的"⟩
theorem rule_d287388a737c_45 (x : Evidence) :
    review check_d287388a737c_45 x = .criminal ↔ supported check_d287388a737c_45 x :=
  supported_iff check_d287388a737c_45 x
example : tests check_d287388a737c_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c46b76b7736f_33 : Rule := ⟨"c46b76b7736f_33", .criminal, "构成犯罪的"⟩
theorem rule_c46b76b7736f_33 (x : Evidence) :
    review check_c46b76b7736f_33 x = .criminal ↔ supported check_c46b76b7736f_33 x :=
  supported_iff check_c46b76b7736f_33 x
example : tests check_c46b76b7736f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c46b76b7736f_34 : Rule := ⟨"c46b76b7736f_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c46b76b7736f_34 (x : Evidence) :
    review check_c46b76b7736f_34 x = .follow ↔ supported check_c46b76b7736f_34 x :=
  supported_iff check_c46b76b7736f_34 x
example : tests check_c46b76b7736f_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15da487a9699_27 : Rule := ⟨"15da487a9699_27", .criminal, "构成犯罪的"⟩
theorem rule_15da487a9699_27 (x : Evidence) :
    review check_15da487a9699_27 x = .criminal ↔ supported check_15da487a9699_27 x :=
  supported_iff check_15da487a9699_27 x
example : tests check_15da487a9699_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_9205a9b4e796_39 : Rule := ⟨"9205a9b4e796_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9205a9b4e796_39 (x : Evidence) :
    review check_9205a9b4e796_39 x = .follow ↔ supported check_9205a9b4e796_39 x :=
  supported_iff check_9205a9b4e796_39 x
example : tests check_9205a9b4e796_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_088736a29cc9_33 : Rule := ⟨"088736a29cc9_33", .criminal, "构成犯罪的"⟩
theorem rule_088736a29cc9_33 (x : Evidence) :
    review check_088736a29cc9_33 x = .criminal ↔ supported check_088736a29cc9_33 x :=
  supported_iff check_088736a29cc9_33 x
example : tests check_088736a29cc9_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d6b620e80e3c_50 : Rule := ⟨"d6b620e80e3c_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d6b620e80e3c_50 (x : Evidence) :
    review check_d6b620e80e3c_50 x = .follow ↔ supported check_d6b620e80e3c_50 x :=
  supported_iff check_d6b620e80e3c_50 x
example : tests check_d6b620e80e3c_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04415d1bb956_31 : Rule := ⟨"04415d1bb956_31", .criminal, "构成犯罪的"⟩
theorem rule_04415d1bb956_31 (x : Evidence) :
    review check_04415d1bb956_31 x = .criminal ↔ supported check_04415d1bb956_31 x :=
  supported_iff check_04415d1bb956_31 x
example : tests check_04415d1bb956_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_04415d1bb956_32 : Rule := ⟨"04415d1bb956_32", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_04415d1bb956_32 (x : Evidence) :
    review check_04415d1bb956_32 x = .follow ↔ supported check_04415d1bb956_32 x :=
  supported_iff check_04415d1bb956_32 x
example : tests check_04415d1bb956_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_35dabc10bc83_48 : Rule := ⟨"35dabc10bc83_48", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_35dabc10bc83_48 (x : Evidence) :
    review check_35dabc10bc83_48 x = .follow ↔ supported check_35dabc10bc83_48 x :=
  supported_iff check_35dabc10bc83_48 x
example : tests check_35dabc10bc83_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35dabc10bc83_49 : Rule := ⟨"35dabc10bc83_49", .criminal, "构成犯罪的"⟩
theorem rule_35dabc10bc83_49 (x : Evidence) :
    review check_35dabc10bc83_49 x = .criminal ↔ supported check_35dabc10bc83_49 x :=
  supported_iff check_35dabc10bc83_49 x
example : tests check_35dabc10bc83_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
