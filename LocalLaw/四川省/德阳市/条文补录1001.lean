import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第十四条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_423f8109b586_14 : Rule := ⟨"423f8109b586_14", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_423f8109b586_14 (x : Evidence) :
    review check_423f8109b586_14 x = .follow ↔ supported check_423f8109b586_14 x :=
  supported_iff check_423f8109b586_14 x
example : tests check_423f8109b586_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44fc5c5e9d0f_31 : Rule := ⟨"44fc5c5e9d0f_31", .criminal, "构成犯罪的"⟩
theorem rule_44fc5c5e9d0f_31 (x : Evidence) :
    review check_44fc5c5e9d0f_31 x = .criminal ↔ supported check_44fc5c5e9d0f_31 x :=
  supported_iff check_44fc5c5e9d0f_31 x
example : tests check_44fc5c5e9d0f_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f28138581ab_47 : Rule := ⟨"2f28138581ab_47", .criminal, "构成犯罪的"⟩
theorem rule_2f28138581ab_47 (x : Evidence) :
    review check_2f28138581ab_47 x = .criminal ↔ supported check_2f28138581ab_47 x :=
  supported_iff check_2f28138581ab_47 x
example : tests check_2f28138581ab_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文节选
第二十条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_62f0ed91e0b8_20 : Rule := ⟨"62f0ed91e0b8_20", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_62f0ed91e0b8_20 (x : Evidence) :
    review check_62f0ed91e0b8_20 x = .follow ↔ supported check_62f0ed91e0b8_20 x :=
  supported_iff check_62f0ed91e0b8_20 x
example : tests check_62f0ed91e0b8_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2ce8be850ce8_23 : Rule := ⟨"2ce8be850ce8_23", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2ce8be850ce8_23 (x : Evidence) :
    review check_2ce8be850ce8_23 x = .follow ↔ supported check_2ce8be850ce8_23 x :=
  supported_iff check_2ce8be850ce8_23 x
example : tests check_2ce8be850ce8_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
