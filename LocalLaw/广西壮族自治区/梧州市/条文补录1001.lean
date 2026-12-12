import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f3a3e84ee96_47 : Rule := ⟨"2f3a3e84ee96_47", .criminal, "构成犯罪的"⟩
theorem rule_2f3a3e84ee96_47 (x : Evidence) :
    review check_2f3a3e84ee96_47 x = .criminal ↔ supported check_2f3a3e84ee96_47 x :=
  supported_iff check_2f3a3e84ee96_47 x
example : tests check_2f3a3e84ee96_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_679791455ea8_34 : Rule := ⟨"679791455ea8_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_679791455ea8_34 (x : Evidence) :
    review check_679791455ea8_34 x = .follow ↔ supported check_679791455ea8_34 x :=
  supported_iff check_679791455ea8_34 x
example : tests check_679791455ea8_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_679791455ea8_36 : Rule := ⟨"679791455ea8_36", .criminal, "构成犯罪的"⟩
theorem rule_679791455ea8_36 (x : Evidence) :
    review check_679791455ea8_36 x = .criminal ↔ supported check_679791455ea8_36 x :=
  supported_iff check_679791455ea8_36 x
example : tests check_679791455ea8_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_de6a1a24cc7b_36 : Rule := ⟨"de6a1a24cc7b_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_de6a1a24cc7b_36 (x : Evidence) :
    review check_de6a1a24cc7b_36 x = .follow ↔ supported check_de6a1a24cc7b_36 x :=
  supported_iff check_de6a1a24cc7b_36 x
example : tests check_de6a1a24cc7b_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de6a1a24cc7b_41 : Rule := ⟨"de6a1a24cc7b_41", .criminal, "构成犯罪的"⟩
theorem rule_de6a1a24cc7b_41 (x : Evidence) :
    review check_de6a1a24cc7b_41 x = .criminal ↔ supported check_de6a1a24cc7b_41 x :=
  supported_iff check_de6a1a24cc7b_41 x
example : tests check_de6a1a24cc7b_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9ea75464c5aa_27 : Rule := ⟨"9ea75464c5aa_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9ea75464c5aa_27 (x : Evidence) :
    review check_9ea75464c5aa_27 x = .follow ↔ supported check_9ea75464c5aa_27 x :=
  supported_iff check_9ea75464c5aa_27 x
example : tests check_9ea75464c5aa_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ea75464c5aa_33 : Rule := ⟨"9ea75464c5aa_33", .criminal, "构成犯罪的"⟩
theorem rule_9ea75464c5aa_33 (x : Evidence) :
    review check_9ea75464c5aa_33 x = .criminal ↔ supported check_9ea75464c5aa_33 x :=
  supported_iff check_9ea75464c5aa_33 x
example : tests check_9ea75464c5aa_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_01eec95bb12e_15 : Rule := ⟨"01eec95bb12e_15", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_01eec95bb12e_15 (x : Evidence) :
    review check_01eec95bb12e_15 x = .follow ↔ supported check_01eec95bb12e_15 x :=
  supported_iff check_01eec95bb12e_15 x
example : tests check_01eec95bb12e_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01eec95bb12e_20 : Rule := ⟨"01eec95bb12e_20", .criminal, "构成犯罪的"⟩
theorem rule_01eec95bb12e_20 (x : Evidence) :
    review check_01eec95bb12e_20 x = .criminal ↔ supported check_01eec95bb12e_20 x :=
  supported_iff check_01eec95bb12e_20 x
example : tests check_01eec95bb12e_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第十二条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7bceff74030e_12 : Rule := ⟨"7bceff74030e_12", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7bceff74030e_12 (x : Evidence) :
    review check_7bceff74030e_12 x = .follow ↔ supported check_7bceff74030e_12 x :=
  supported_iff check_7bceff74030e_12 x
example : tests check_7bceff74030e_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_63389f3fca5b_29 : Rule := ⟨"63389f3fca5b_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_63389f3fca5b_29 (x : Evidence) :
    review check_63389f3fca5b_29 x = .follow ↔ supported check_63389f3fca5b_29 x :=
  supported_iff check_63389f3fca5b_29 x
example : tests check_63389f3fca5b_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63389f3fca5b_35 : Rule := ⟨"63389f3fca5b_35", .criminal, "构成犯罪的"⟩
theorem rule_63389f3fca5b_35 (x : Evidence) :
    review check_63389f3fca5b_35 x = .criminal ↔ supported check_63389f3fca5b_35 x :=
  supported_iff check_63389f3fca5b_35 x
example : tests check_63389f3fca5b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第十三条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5656dd855527_13 : Rule := ⟨"5656dd855527_13", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5656dd855527_13 (x : Evidence) :
    review check_5656dd855527_13 x = .follow ↔ supported check_5656dd855527_13 x :=
  supported_iff check_5656dd855527_13 x
example : tests check_5656dd855527_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
