import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第五十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_b1cd00625b3f_56 : Rule := ⟨"b1cd00625b3f_56", .regulations, "法律、法规另有规定的"⟩
theorem rule_b1cd00625b3f_56 (x : Evidence) :
    review check_b1cd00625b3f_56 x = .follow ↔ supported check_b1cd00625b3f_56 x :=
  supported_iff check_b1cd00625b3f_56 x
example : tests check_b1cd00625b3f_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b6d9d8eb846f_36 : Rule := ⟨"b6d9d8eb846f_36", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_b6d9d8eb846f_36 (x : Evidence) :
    review check_b6d9d8eb846f_36 x = .follow ↔ supported check_b6d9d8eb846f_36 x :=
  supported_iff check_b6d9d8eb846f_36 x
example : tests check_b6d9d8eb846f_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b076f2f1946_32 : Rule := ⟨"0b076f2f1946_32", .criminal, "构成犯罪的"⟩
theorem rule_0b076f2f1946_32 (x : Evidence) :
    review check_0b076f2f1946_32 x = .criminal ↔ supported check_0b076f2f1946_32 x :=
  supported_iff check_0b076f2f1946_32 x
example : tests check_0b076f2f1946_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a86f8e2c5bfa_25 : Rule := ⟨"a86f8e2c5bfa_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a86f8e2c5bfa_25 (x : Evidence) :
    review check_a86f8e2c5bfa_25 x = .follow ↔ supported check_a86f8e2c5bfa_25 x :=
  supported_iff check_a86f8e2c5bfa_25 x
example : tests check_a86f8e2c5bfa_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
