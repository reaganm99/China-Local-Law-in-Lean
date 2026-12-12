import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第三十三条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_99ca78556179_33 : Rule := ⟨"99ca78556179_33", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_99ca78556179_33 (x : Evidence) :
    review check_99ca78556179_33 x = .follow ↔ supported check_99ca78556179_33 x :=
  supported_iff check_99ca78556179_33 x
example : tests check_99ca78556179_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a7216d840af1_41 : Rule := ⟨"a7216d840af1_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a7216d840af1_41 (x : Evidence) :
    review check_a7216d840af1_41 x = .follow ↔ supported check_a7216d840af1_41 x :=
  supported_iff check_a7216d840af1_41 x
example : tests check_a7216d840af1_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6479b605db2b_50 : Rule := ⟨"6479b605db2b_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6479b605db2b_50 (x : Evidence) :
    review check_6479b605db2b_50 x = .follow ↔ supported check_6479b605db2b_50 x :=
  supported_iff check_6479b605db2b_50 x
example : tests check_6479b605db2b_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_96feec3a0e45_37 : Rule := ⟨"96feec3a0e45_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_96feec3a0e45_37 (x : Evidence) :
    review check_96feec3a0e45_37 x = .follow ↔ supported check_96feec3a0e45_37 x :=
  supported_iff check_96feec3a0e45_37 x
example : tests check_96feec3a0e45_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bf81089d071e_32 : Rule := ⟨"bf81089d071e_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bf81089d071e_32 (x : Evidence) :
    review check_bf81089d071e_32 x = .follow ↔ supported check_bf81089d071e_32 x :=
  supported_iff check_bf81089d071e_32 x
example : tests check_bf81089d071e_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
