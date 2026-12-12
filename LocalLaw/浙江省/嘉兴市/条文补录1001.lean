import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文节选
第十条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9ec12d692b17_10 : Rule := ⟨"9ec12d692b17_10", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9ec12d692b17_10 (x : Evidence) :
    review check_9ec12d692b17_10 x = .follow ↔ supported check_9ec12d692b17_10 x :=
  supported_iff check_9ec12d692b17_10 x
example : tests check_9ec12d692b17_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0731239c3c7e_17 : Rule := ⟨"0731239c3c7e_17", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0731239c3c7e_17 (x : Evidence) :
    review check_0731239c3c7e_17 x = .follow ↔ supported check_0731239c3c7e_17 x :=
  supported_iff check_0731239c3c7e_17 x
example : tests check_0731239c3c7e_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《嘉兴市餐饮业油烟管理办法》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc
原文节选
第十条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b6c7f9a13011_10 : Rule := ⟨"b6c7f9a13011_10", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b6c7f9a13011_10 (x : Evidence) :
    review check_b6c7f9a13011_10 x = .follow ↔ supported check_b6c7f9a13011_10 x :=
  supported_iff check_b6c7f9a13011_10 x
example : tests check_b6c7f9a13011_10 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
