import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6fdfacb15a4_55 : Rule := ⟨"c6fdfacb15a4_55", .criminal, "构成犯罪的"⟩
theorem rule_c6fdfacb15a4_55 (x : Evidence) :
    review check_c6fdfacb15a4_55 x = .criminal ↔ supported check_c6fdfacb15a4_55 x :=
  supported_iff check_c6fdfacb15a4_55 x
example : tests check_c6fdfacb15a4_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1a0c1522651b_28 : Rule := ⟨"1a0c1522651b_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1a0c1522651b_28 (x : Evidence) :
    review check_1a0c1522651b_28 x = .follow ↔ supported check_1a0c1522651b_28 x :=
  supported_iff check_1a0c1522651b_28 x
example : tests check_1a0c1522651b_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_baf2b0814e43_38 : Rule := ⟨"baf2b0814e43_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_baf2b0814e43_38 (x : Evidence) :
    review check_baf2b0814e43_38 x = .follow ↔ supported check_baf2b0814e43_38 x :=
  supported_iff check_baf2b0814e43_38 x
example : tests check_baf2b0814e43_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第五十一条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_bca12989c8dc_51 : Rule := ⟨"bca12989c8dc_51", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_bca12989c8dc_51 (x : Evidence) :
    review check_bca12989c8dc_51 x = .follow ↔ supported check_bca12989c8dc_51 x :=
  supported_iff check_bca12989c8dc_51 x
example : tests check_bca12989c8dc_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
