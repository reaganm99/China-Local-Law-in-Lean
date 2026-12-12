import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_27ec65d568d8_39 : Rule := ⟨"27ec65d568d8_39", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_27ec65d568d8_39 (x : Evidence) :
    review check_27ec65d568d8_39 x = .follow ↔ supported check_27ec65d568d8_39 x :=
  supported_iff check_27ec65d568d8_39 x
example : tests check_27ec65d568d8_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_751fefcb07a5_41 : Rule := ⟨"751fefcb07a5_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_751fefcb07a5_41 (x : Evidence) :
    review check_751fefcb07a5_41 x = .follow ↔ supported check_751fefcb07a5_41 x :=
  supported_iff check_751fefcb07a5_41 x
example : tests check_751fefcb07a5_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9835f3a0e0aa_37 : Rule := ⟨"9835f3a0e0aa_37", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9835f3a0e0aa_37 (x : Evidence) :
    review check_9835f3a0e0aa_37 x = .follow ↔ supported check_9835f3a0e0aa_37 x :=
  supported_iff check_9835f3a0e0aa_37 x
example : tests check_9835f3a0e0aa_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a509f1694d2_27 : Rule := ⟨"8a509f1694d2_27", .criminal, "构成犯罪的"⟩
theorem rule_8a509f1694d2_27 (x : Evidence) :
    review check_8a509f1694d2_27 x = .criminal ↔ supported check_8a509f1694d2_27 x :=
  supported_iff check_8a509f1694d2_27 x
example : tests check_8a509f1694d2_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8a509f1694d2_28 : Rule := ⟨"8a509f1694d2_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8a509f1694d2_28 (x : Evidence) :
    review check_8a509f1694d2_28 x = .follow ↔ supported check_8a509f1694d2_28 x :=
  supported_iff check_8a509f1694d2_28 x
example : tests check_8a509f1694d2_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61699d00a318_35 : Rule := ⟨"61699d00a318_35", .criminal, "构成犯罪的"⟩
theorem rule_61699d00a318_35 (x : Evidence) :
    review check_61699d00a318_35 x = .criminal ↔ supported check_61699d00a318_35 x :=
  supported_iff check_61699d00a318_35 x
example : tests check_61699d00a318_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c8ebe208d210_39 : Rule := ⟨"c8ebe208d210_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c8ebe208d210_39 (x : Evidence) :
    review check_c8ebe208d210_39 x = .follow ↔ supported check_c8ebe208d210_39 x :=
  supported_iff check_c8ebe208d210_39 x
example : tests check_c8ebe208d210_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5baf8e9b95c_36 : Rule := ⟨"f5baf8e9b95c_36", .criminal, "构成犯罪的"⟩
theorem rule_f5baf8e9b95c_36 (x : Evidence) :
    review check_f5baf8e9b95c_36 x = .criminal ↔ supported check_f5baf8e9b95c_36 x :=
  supported_iff check_f5baf8e9b95c_36 x
example : tests check_f5baf8e9b95c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十八条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_52e7d72d2274_28 : Rule := ⟨"52e7d72d2274_28", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_52e7d72d2274_28 (x : Evidence) :
    review check_52e7d72d2274_28 x = .follow ↔ supported check_52e7d72d2274_28 x :=
  supported_iff check_52e7d72d2274_28 x
example : tests check_52e7d72d2274_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第十六条（节选）　违反本规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_683f9d47e9aa_16 : Rule := ⟨"683f9d47e9aa_16", .regulations, "违反本规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_683f9d47e9aa_16 (x : Evidence) :
    review check_683f9d47e9aa_16 x = .follow ↔ supported check_683f9d47e9aa_16 x :=
  supported_iff check_683f9d47e9aa_16 x
example : tests check_683f9d47e9aa_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_683f9d47e9aa_18 : Rule := ⟨"683f9d47e9aa_18", .criminal, "构成犯罪的"⟩
theorem rule_683f9d47e9aa_18 (x : Evidence) :
    review check_683f9d47e9aa_18 x = .criminal ↔ supported check_683f9d47e9aa_18 x :=
  supported_iff check_683f9d47e9aa_18 x
example : tests check_683f9d47e9aa_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_603d82e533de_28 : Rule := ⟨"603d82e533de_28", .criminal, "构成犯罪的"⟩
theorem rule_603d82e533de_28 (x : Evidence) :
    review check_603d82e533de_28 x = .criminal ↔ supported check_603d82e533de_28 x :=
  supported_iff check_603d82e533de_28 x
example : tests check_603d82e533de_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_603d82e533de_29 : Rule := ⟨"603d82e533de_29", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_603d82e533de_29 (x : Evidence) :
    review check_603d82e533de_29 x = .follow ↔ supported check_603d82e533de_29 x :=
  supported_iff check_603d82e533de_29 x
example : tests check_603d82e533de_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_947351cf4aa2_35 : Rule := ⟨"947351cf4aa2_35", .criminal, "构成犯罪的"⟩
theorem rule_947351cf4aa2_35 (x : Evidence) :
    review check_947351cf4aa2_35 x = .criminal ↔ supported check_947351cf4aa2_35 x :=
  supported_iff check_947351cf4aa2_35 x
example : tests check_947351cf4aa2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_947351cf4aa2_36 : Rule := ⟨"947351cf4aa2_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_947351cf4aa2_36 (x : Evidence) :
    review check_947351cf4aa2_36 x = .follow ↔ supported check_947351cf4aa2_36 x :=
  supported_iff check_947351cf4aa2_36 x
example : tests check_947351cf4aa2_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c1de39ad20a4_38 : Rule := ⟨"c1de39ad20a4_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c1de39ad20a4_38 (x : Evidence) :
    review check_c1de39ad20a4_38 x = .follow ↔ supported check_c1de39ad20a4_38 x :=
  supported_iff check_c1de39ad20a4_38 x
example : tests check_c1de39ad20a4_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1de39ad20a4_41 : Rule := ⟨"c1de39ad20a4_41", .criminal, "构成犯罪的"⟩
theorem rule_c1de39ad20a4_41 (x : Evidence) :
    review check_c1de39ad20a4_41 x = .criminal ↔ supported check_c1de39ad20a4_41 x :=
  supported_iff check_c1de39ad20a4_41 x
example : tests check_c1de39ad20a4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00fb21695229_25 : Rule := ⟨"00fb21695229_25", .criminal, "构成犯罪的"⟩
theorem rule_00fb21695229_25 (x : Evidence) :
    review check_00fb21695229_25 x = .criminal ↔ supported check_00fb21695229_25 x :=
  supported_iff check_00fb21695229_25 x
example : tests check_00fb21695229_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第二十六条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_00fb21695229_26 : Rule := ⟨"00fb21695229_26", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_00fb21695229_26 (x : Evidence) :
    review check_00fb21695229_26 x = .follow ↔ supported check_00fb21695229_26 x :=
  supported_iff check_00fb21695229_26 x
example : tests check_00fb21695229_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
