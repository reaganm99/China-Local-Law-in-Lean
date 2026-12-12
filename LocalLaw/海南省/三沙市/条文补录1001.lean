import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_461eca087b79_34 : Rule := ⟨"461eca087b79_34", .criminal, "构成犯罪的"⟩
theorem rule_461eca087b79_34 (x : Evidence) :
    review check_461eca087b79_34 x = .criminal ↔ supported check_461eca087b79_34 x :=
  supported_iff check_461eca087b79_34 x
example : tests check_461eca087b79_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_625b6affa2c4_22 : Rule := ⟨"625b6affa2c4_22", .criminal, "构成犯罪的"⟩
theorem rule_625b6affa2c4_22 (x : Evidence) :
    review check_625b6affa2c4_22 x = .criminal ↔ supported check_625b6affa2c4_22 x :=
  supported_iff check_625b6affa2c4_22 x
example : tests check_625b6affa2c4_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3158c292a873_27 : Rule := ⟨"3158c292a873_27", .criminal, "构成犯罪的"⟩
theorem rule_3158c292a873_27 (x : Evidence) :
    review check_3158c292a873_27 x = .criminal ↔ supported check_3158c292a873_27 x :=
  supported_iff check_3158c292a873_27 x
example : tests check_3158c292a873_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第二十八条（节选）　违反本规定的行为，法律、法规另有规定的，从其规定；
法律法规转致
-/
def check_3158c292a873_28 : Rule := ⟨"3158c292a873_28", .regulations, "违反本规定的行为，法律、法规另有规定的"⟩
theorem rule_3158c292a873_28 (x : Evidence) :
    review check_3158c292a873_28 x = .follow ↔ supported check_3158c292a873_28 x :=
  supported_iff check_3158c292a873_28 x
example : tests check_3158c292a873_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
