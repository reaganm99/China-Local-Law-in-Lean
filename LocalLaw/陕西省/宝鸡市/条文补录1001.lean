import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15b3136bd09d_48 : Rule := ⟨"15b3136bd09d_48", .criminal, "构成犯罪的"⟩
theorem rule_15b3136bd09d_48 (x : Evidence) :
    review check_15b3136bd09d_48 x = .criminal ↔ supported check_15b3136bd09d_48 x :=
  supported_iff check_15b3136bd09d_48 x
example : tests check_15b3136bd09d_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9abb529e6cd5_34 : Rule := ⟨"9abb529e6cd5_34", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9abb529e6cd5_34 (x : Evidence) :
    review check_9abb529e6cd5_34 x = .follow ↔ supported check_9abb529e6cd5_34 x :=
  supported_iff check_9abb529e6cd5_34 x
example : tests check_9abb529e6cd5_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_17caea9dfeb5_42 : Rule := ⟨"17caea9dfeb5_42", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_17caea9dfeb5_42 (x : Evidence) :
    review check_17caea9dfeb5_42 x = .follow ↔ supported check_17caea9dfeb5_42 x :=
  supported_iff check_17caea9dfeb5_42 x
example : tests check_17caea9dfeb5_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61bfda2ad365_31 : Rule := ⟨"61bfda2ad365_31", .criminal, "构成犯罪的"⟩
theorem rule_61bfda2ad365_31 (x : Evidence) :
    review check_61bfda2ad365_31 x = .criminal ↔ supported check_61bfda2ad365_31 x :=
  supported_iff check_61bfda2ad365_31 x
example : tests check_61bfda2ad365_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
