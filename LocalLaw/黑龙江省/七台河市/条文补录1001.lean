import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4f04aee2ba23_31 : Rule := ⟨"4f04aee2ba23_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4f04aee2ba23_31 (x : Evidence) :
    review check_4f04aee2ba23_31 x = .follow ↔ supported check_4f04aee2ba23_31 x :=
  supported_iff check_4f04aee2ba23_31 x
example : tests check_4f04aee2ba23_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_3394170469fc_30 : Rule := ⟨"3394170469fc_30", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_3394170469fc_30 (x : Evidence) :
    review check_3394170469fc_30 x = .follow ↔ supported check_3394170469fc_30 x :=
  supported_iff check_3394170469fc_30 x
example : tests check_3394170469fc_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第二十六条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_db33760e3529_26 : Rule := ⟨"db33760e3529_26", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_db33760e3529_26 (x : Evidence) :
    review check_db33760e3529_26 x = .follow ↔ supported check_db33760e3529_26 x :=
  supported_iff check_db33760e3529_26 x
example : tests check_db33760e3529_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_e0e6eb9a73f8_36 : Rule := ⟨"e0e6eb9a73f8_36", .regulations, "违反本条例规定的行为，法律、法规有规定的"⟩
theorem rule_e0e6eb9a73f8_36 (x : Evidence) :
    review check_e0e6eb9a73f8_36 x = .follow ↔ supported check_e0e6eb9a73f8_36 x :=
  supported_iff check_e0e6eb9a73f8_36 x
example : tests check_e0e6eb9a73f8_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
