import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b07f33457eb2_48 : Rule := ⟨"b07f33457eb2_48", .criminal, "构成犯罪的"⟩
theorem rule_b07f33457eb2_48 (x : Evidence) :
    review check_b07f33457eb2_48 x = .criminal ↔ supported check_b07f33457eb2_48 x :=
  supported_iff check_b07f33457eb2_48 x
example : tests check_b07f33457eb2_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b07f33457eb2_51 : Rule := ⟨"b07f33457eb2_51", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b07f33457eb2_51 (x : Evidence) :
    review check_b07f33457eb2_51 x = .follow ↔ supported check_b07f33457eb2_51 x :=
  supported_iff check_b07f33457eb2_51 x
example : tests check_b07f33457eb2_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4388f7cdf3e_42 : Rule := ⟨"b4388f7cdf3e_42", .criminal, "构成犯罪的"⟩
theorem rule_b4388f7cdf3e_42 (x : Evidence) :
    review check_b4388f7cdf3e_42 x = .criminal ↔ supported check_b4388f7cdf3e_42 x :=
  supported_iff check_b4388f7cdf3e_42 x
example : tests check_b4388f7cdf3e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b4388f7cdf3e_48 : Rule := ⟨"b4388f7cdf3e_48", .criminal, "构成犯罪的"⟩
theorem rule_b4388f7cdf3e_48 (x : Evidence) :
    review check_b4388f7cdf3e_48 x = .criminal ↔ supported check_b4388f7cdf3e_48 x :=
  supported_iff check_b4388f7cdf3e_48 x
example : tests check_b4388f7cdf3e_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d84363101a41_39 : Rule := ⟨"d84363101a41_39", .criminal, "构成犯罪的"⟩
theorem rule_d84363101a41_39 (x : Evidence) :
    review check_d84363101a41_39 x = .criminal ↔ supported check_d84363101a41_39 x :=
  supported_iff check_d84363101a41_39 x
example : tests check_d84363101a41_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed55f0012df8_38 : Rule := ⟨"ed55f0012df8_38", .criminal, "构成犯罪的"⟩
theorem rule_ed55f0012df8_38 (x : Evidence) :
    review check_ed55f0012df8_38 x = .criminal ↔ supported check_ed55f0012df8_38 x :=
  supported_iff check_ed55f0012df8_38 x
example : tests check_ed55f0012df8_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed55f0012df8_41 : Rule := ⟨"ed55f0012df8_41", .criminal, "构成犯罪的"⟩
theorem rule_ed55f0012df8_41 (x : Evidence) :
    review check_ed55f0012df8_41 x = .criminal ↔ supported check_ed55f0012df8_41 x :=
  supported_iff check_ed55f0012df8_41 x
example : tests check_ed55f0012df8_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
