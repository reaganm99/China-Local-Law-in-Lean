import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_771c48d5516c_35 : Rule := ⟨"771c48d5516c_35", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_771c48d5516c_35 (x : Evidence) :
    review check_771c48d5516c_35 x = .follow ↔ supported check_771c48d5516c_35 x :=
  supported_iff check_771c48d5516c_35 x
example : tests check_771c48d5516c_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_c4dc3e24eb88_35 : Rule := ⟨"c4dc3e24eb88_35", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_c4dc3e24eb88_35 (x : Evidence) :
    review check_c4dc3e24eb88_35 x = .follow ↔ supported check_c4dc3e24eb88_35 x :=
  supported_iff check_c4dc3e24eb88_35 x
example : tests check_c4dc3e24eb88_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_ac2e5769b9c7_31 : Rule := ⟨"ac2e5769b9c7_31", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_ac2e5769b9c7_31 (x : Evidence) :
    review check_ac2e5769b9c7_31 x = .follow ↔ supported check_ac2e5769b9c7_31 x :=
  supported_iff check_ac2e5769b9c7_31 x
example : tests check_ac2e5769b9c7_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93f0a4f444e3_39 : Rule := ⟨"93f0a4f444e3_39", .criminal, "构成犯罪的"⟩
theorem rule_93f0a4f444e3_39 (x : Evidence) :
    review check_93f0a4f444e3_39 x = .criminal ↔ supported check_93f0a4f444e3_39 x :=
  supported_iff check_93f0a4f444e3_39 x
example : tests check_93f0a4f444e3_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_490b523c692c_33 : Rule := ⟨"490b523c692c_33", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_490b523c692c_33 (x : Evidence) :
    review check_490b523c692c_33 x = .follow ↔ supported check_490b523c692c_33 x :=
  supported_iff check_490b523c692c_33 x
example : tests check_490b523c692c_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第六十条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_74c4a0b62f43_60 : Rule := ⟨"74c4a0b62f43_60", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_74c4a0b62f43_60 (x : Evidence) :
    review check_74c4a0b62f43_60 x = .follow ↔ supported check_74c4a0b62f43_60 x :=
  supported_iff check_74c4a0b62f43_60 x
example : tests check_74c4a0b62f43_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
