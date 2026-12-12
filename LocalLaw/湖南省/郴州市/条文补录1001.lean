import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第三十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_4b5aa0d8d87f_38 : Rule := ⟨"4b5aa0d8d87f_38", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_4b5aa0d8d87f_38 (x : Evidence) :
    review check_4b5aa0d8d87f_38 x = .follow ↔ supported check_4b5aa0d8d87f_38 x :=
  supported_iff check_4b5aa0d8d87f_38 x
example : tests check_4b5aa0d8d87f_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72061826798d_28 : Rule := ⟨"72061826798d_28", .criminal, "构成犯罪的"⟩
theorem rule_72061826798d_28 (x : Evidence) :
    review check_72061826798d_28 x = .criminal ↔ supported check_72061826798d_28 x :=
  supported_iff check_72061826798d_28 x
example : tests check_72061826798d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规另有处罚规定的，从其规定；
法律法规转致
-/
def check_c4557adc36ee_37 : Rule := ⟨"c4557adc36ee_37", .regulations, "对违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_c4557adc36ee_37 (x : Evidence) :
    review check_c4557adc36ee_37 x = .follow ↔ supported check_c4557adc36ee_37 x :=
  supported_iff check_c4557adc36ee_37 x
example : tests check_c4557adc36ee_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b8f22303edb_7 : Rule := ⟨"0b8f22303edb_7", .criminal, "构成犯罪的"⟩
theorem rule_0b8f22303edb_7 (x : Evidence) :
    review check_0b8f22303edb_7 x = .criminal ↔ supported check_0b8f22303edb_7 x :=
  supported_iff check_0b8f22303edb_7 x
example : tests check_0b8f22303edb_7 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b8f22303edb_8 : Rule := ⟨"0b8f22303edb_8", .criminal, "构成犯罪的"⟩
theorem rule_0b8f22303edb_8 (x : Evidence) :
    review check_0b8f22303edb_8 x = .criminal ↔ supported check_0b8f22303edb_8 x :=
  supported_iff check_0b8f22303edb_8 x
example : tests check_0b8f22303edb_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_422c45febc0c_28 : Rule := ⟨"422c45febc0c_28", .criminal, "构成犯罪的"⟩
theorem rule_422c45febc0c_28 (x : Evidence) :
    review check_422c45febc0c_28 x = .criminal ↔ supported check_422c45febc0c_28 x :=
  supported_iff check_422c45febc0c_28 x
example : tests check_422c45febc0c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_422c45febc0c_29 : Rule := ⟨"422c45febc0c_29", .criminal, "构成犯罪的"⟩
theorem rule_422c45febc0c_29 (x : Evidence) :
    review check_422c45febc0c_29 x = .criminal ↔ supported check_422c45febc0c_29 x :=
  supported_iff check_422c45febc0c_29 x
example : tests check_422c45febc0c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2315485ce1c_37 : Rule := ⟨"d2315485ce1c_37", .criminal, "构成犯罪的"⟩
theorem rule_d2315485ce1c_37 (x : Evidence) :
    review check_d2315485ce1c_37 x = .criminal ↔ supported check_d2315485ce1c_37 x :=
  supported_iff check_d2315485ce1c_37 x
example : tests check_d2315485ce1c_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2e11101802d3_40 : Rule := ⟨"2e11101802d3_40", .criminal, "构成犯罪的"⟩
theorem rule_2e11101802d3_40 (x : Evidence) :
    review check_2e11101802d3_40 x = .criminal ↔ supported check_2e11101802d3_40 x :=
  supported_iff check_2e11101802d3_40 x
example : tests check_2e11101802d3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
