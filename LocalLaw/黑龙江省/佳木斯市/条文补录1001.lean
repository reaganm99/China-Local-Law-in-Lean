import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第十七条（节选）　对违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_238ce48a37bd_17 : Rule := ⟨"238ce48a37bd_17", .regulations, "对违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_238ce48a37bd_17 (x : Evidence) :
    review check_238ce48a37bd_17 x = .follow ↔ supported check_238ce48a37bd_17 x :=
  supported_iff check_238ce48a37bd_17 x
example : tests check_238ce48a37bd_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_a084b2183d8e_37 : Rule := ⟨"a084b2183d8e_37", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_a084b2183d8e_37 (x : Evidence) :
    review check_a084b2183d8e_37 x = .follow ↔ supported check_a084b2183d8e_37 x :=
  supported_iff check_a084b2183d8e_37 x
example : tests check_a084b2183d8e_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第三十六条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_ef3f9f89286a_36 : Rule := ⟨"ef3f9f89286a_36", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_ef3f9f89286a_36 (x : Evidence) :
    review check_ef3f9f89286a_36 x = .follow ↔ supported check_ef3f9f89286a_36 x :=
  supported_iff check_ef3f9f89286a_36 x
example : tests check_ef3f9f89286a_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_13543cb89a2a_33 : Rule := ⟨"13543cb89a2a_33", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_13543cb89a2a_33 (x : Evidence) :
    review check_13543cb89a2a_33 x = .follow ↔ supported check_13543cb89a2a_33 x :=
  supported_iff check_13543cb89a2a_33 x
example : tests check_13543cb89a2a_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_1215724c5a0a_34 : Rule := ⟨"1215724c5a0a_34", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_1215724c5a0a_34 (x : Evidence) :
    review check_1215724c5a0a_34 x = .follow ↔ supported check_1215724c5a0a_34 x :=
  supported_iff check_1215724c5a0a_34 x
example : tests check_1215724c5a0a_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
