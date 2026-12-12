import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8aaffd0a314c_42 : Rule := ⟨"8aaffd0a314c_42", .criminal, "构成犯罪的"⟩
theorem rule_8aaffd0a314c_42 (x : Evidence) :
    review check_8aaffd0a314c_42 x = .criminal ↔ supported check_8aaffd0a314c_42 x :=
  supported_iff check_8aaffd0a314c_42 x
example : tests check_8aaffd0a314c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7e89b130f6b0_33 : Rule := ⟨"7e89b130f6b0_33", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7e89b130f6b0_33 (x : Evidence) :
    review check_7e89b130f6b0_33 x = .follow ↔ supported check_7e89b130f6b0_33 x :=
  supported_iff check_7e89b130f6b0_33 x
example : tests check_7e89b130f6b0_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d62a4ddcdbe3_36 : Rule := ⟨"d62a4ddcdbe3_36", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d62a4ddcdbe3_36 (x : Evidence) :
    review check_d62a4ddcdbe3_36 x = .follow ↔ supported check_d62a4ddcdbe3_36 x :=
  supported_iff check_d62a4ddcdbe3_36 x
example : tests check_d62a4ddcdbe3_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d62a4ddcdbe3_37 : Rule := ⟨"d62a4ddcdbe3_37", .criminal, "构成犯罪的"⟩
theorem rule_d62a4ddcdbe3_37 (x : Evidence) :
    review check_d62a4ddcdbe3_37 x = .criminal ↔ supported check_d62a4ddcdbe3_37 x :=
  supported_iff check_d62a4ddcdbe3_37 x
example : tests check_d62a4ddcdbe3_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05e1837b6982_27 : Rule := ⟨"05e1837b6982_27", .criminal, "构成犯罪的"⟩
theorem rule_05e1837b6982_27 (x : Evidence) :
    review check_05e1837b6982_27 x = .criminal ↔ supported check_05e1837b6982_27 x :=
  supported_iff check_05e1837b6982_27 x
example : tests check_05e1837b6982_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_05e1837b6982_28 : Rule := ⟨"05e1837b6982_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_05e1837b6982_28 (x : Evidence) :
    review check_05e1837b6982_28 x = .follow ↔ supported check_05e1837b6982_28 x :=
  supported_iff check_05e1837b6982_28 x
example : tests check_05e1837b6982_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
