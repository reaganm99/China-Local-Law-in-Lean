import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43395950b01d_34 : Rule := ⟨"43395950b01d_34", .criminal, "构成犯罪的"⟩
theorem rule_43395950b01d_34 (x : Evidence) :
    review check_43395950b01d_34 x = .criminal ↔ supported check_43395950b01d_34 x :=
  supported_iff check_43395950b01d_34 x
example : tests check_43395950b01d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_645ab9e87136_34 : Rule := ⟨"645ab9e87136_34", .criminal, "构成犯罪的"⟩
theorem rule_645ab9e87136_34 (x : Evidence) :
    review check_645ab9e87136_34 x = .criminal ↔ supported check_645ab9e87136_34 x :=
  supported_iff check_645ab9e87136_34 x
example : tests check_645ab9e87136_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfe44ea86808_59 : Rule := ⟨"bfe44ea86808_59", .criminal, "构成犯罪的"⟩
theorem rule_bfe44ea86808_59 (x : Evidence) :
    review check_bfe44ea86808_59 x = .criminal ↔ supported check_bfe44ea86808_59 x :=
  supported_iff check_bfe44ea86808_59 x
example : tests check_bfe44ea86808_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfe44ea86808_60 : Rule := ⟨"bfe44ea86808_60", .criminal, "构成犯罪的"⟩
theorem rule_bfe44ea86808_60 (x : Evidence) :
    review check_bfe44ea86808_60 x = .criminal ↔ supported check_bfe44ea86808_60 x :=
  supported_iff check_bfe44ea86808_60 x
example : tests check_bfe44ea86808_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第三十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_94b247d91894_34 : Rule := ⟨"94b247d91894_34", .regulations, "法律、法规另有规定的"⟩
theorem rule_94b247d91894_34 (x : Evidence) :
    review check_94b247d91894_34 x = .follow ↔ supported check_94b247d91894_34 x :=
  supported_iff check_94b247d91894_34 x
example : tests check_94b247d91894_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1555adecda5_27 : Rule := ⟨"a1555adecda5_27", .criminal, "构成犯罪的"⟩
theorem rule_a1555adecda5_27 (x : Evidence) :
    review check_a1555adecda5_27 x = .criminal ↔ supported check_a1555adecda5_27 x :=
  supported_iff check_a1555adecda5_27 x
example : tests check_a1555adecda5_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff4d8589746a_37 : Rule := ⟨"ff4d8589746a_37", .criminal, "构成犯罪的"⟩
theorem rule_ff4d8589746a_37 (x : Evidence) :
    review check_ff4d8589746a_37 x = .criminal ↔ supported check_ff4d8589746a_37 x :=
  supported_iff check_ff4d8589746a_37 x
example : tests check_ff4d8589746a_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
