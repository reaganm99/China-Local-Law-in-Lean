import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16ad97ea7912_43 : Rule := ⟨"16ad97ea7912_43", .criminal, "构成犯罪的"⟩
theorem rule_16ad97ea7912_43 (x : Evidence) :
    review check_16ad97ea7912_43 x = .criminal ↔ supported check_16ad97ea7912_43 x :=
  supported_iff check_16ad97ea7912_43 x
example : tests check_16ad97ea7912_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67478a49b90c_46 : Rule := ⟨"67478a49b90c_46", .criminal, "构成犯罪的"⟩
theorem rule_67478a49b90c_46 (x : Evidence) :
    review check_67478a49b90c_46 x = .criminal ↔ supported check_67478a49b90c_46 x :=
  supported_iff check_67478a49b90c_46 x
example : tests check_67478a49b90c_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7aabbf2f887c_73 : Rule := ⟨"7aabbf2f887c_73", .criminal, "构成犯罪的"⟩
theorem rule_7aabbf2f887c_73 (x : Evidence) :
    review check_7aabbf2f887c_73 x = .criminal ↔ supported check_7aabbf2f887c_73 x :=
  supported_iff check_7aabbf2f887c_73 x
example : tests check_7aabbf2f887c_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8abb29f24d27_44 : Rule := ⟨"8abb29f24d27_44", .criminal, "构成犯罪的"⟩
theorem rule_8abb29f24d27_44 (x : Evidence) :
    review check_8abb29f24d27_44 x = .criminal ↔ supported check_8abb29f24d27_44 x :=
  supported_iff check_8abb29f24d27_44 x
example : tests check_8abb29f24d27_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15c215a38152_19 : Rule := ⟨"15c215a38152_19", .criminal, "构成犯罪的"⟩
theorem rule_15c215a38152_19 (x : Evidence) :
    review check_15c215a38152_19 x = .criminal ↔ supported check_15c215a38152_19 x :=
  supported_iff check_15c215a38152_19 x
example : tests check_15c215a38152_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_15c215a38152_20 : Rule := ⟨"15c215a38152_20", .criminal, "构成犯罪的"⟩
theorem rule_15c215a38152_20 (x : Evidence) :
    review check_15c215a38152_20 x = .criminal ↔ supported check_15c215a38152_20 x :=
  supported_iff check_15c215a38152_20 x
example : tests check_15c215a38152_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_15c215a38152_22 : Rule := ⟨"15c215a38152_22", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_15c215a38152_22 (x : Evidence) :
    review check_15c215a38152_22 x = .follow ↔ supported check_15c215a38152_22 x :=
  supported_iff check_15c215a38152_22 x
example : tests check_15c215a38152_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
