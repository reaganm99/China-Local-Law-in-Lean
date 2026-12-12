import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a557d4ea7abe_67 : Rule := ⟨"a557d4ea7abe_67", .criminal, "构成犯罪的"⟩
theorem rule_a557d4ea7abe_67 (x : Evidence) :
    review check_a557d4ea7abe_67 x = .criminal ↔ supported check_a557d4ea7abe_67 x :=
  supported_iff check_a557d4ea7abe_67 x
example : tests check_a557d4ea7abe_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c7b31f3f7b5_55 : Rule := ⟨"8c7b31f3f7b5_55", .criminal, "构成犯罪的"⟩
theorem rule_8c7b31f3f7b5_55 (x : Evidence) :
    review check_8c7b31f3f7b5_55 x = .criminal ↔ supported check_8c7b31f3f7b5_55 x :=
  supported_iff check_8c7b31f3f7b5_55 x
example : tests check_8c7b31f3f7b5_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c7b31f3f7b5_56 : Rule := ⟨"8c7b31f3f7b5_56", .criminal, "构成犯罪的"⟩
theorem rule_8c7b31f3f7b5_56 (x : Evidence) :
    review check_8c7b31f3f7b5_56 x = .criminal ↔ supported check_8c7b31f3f7b5_56 x :=
  supported_iff check_8c7b31f3f7b5_56 x
example : tests check_8c7b31f3f7b5_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eae65785ef36_26 : Rule := ⟨"eae65785ef36_26", .criminal, "构成犯罪的"⟩
theorem rule_eae65785ef36_26 (x : Evidence) :
    review check_eae65785ef36_26 x = .criminal ↔ supported check_eae65785ef36_26 x :=
  supported_iff check_eae65785ef36_26 x
example : tests check_eae65785ef36_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第三十一条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_eae65785ef36_31 : Rule := ⟨"eae65785ef36_31", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_eae65785ef36_31 (x : Evidence) :
    review check_eae65785ef36_31 x = .follow ↔ supported check_eae65785ef36_31 x :=
  supported_iff check_eae65785ef36_31 x
example : tests check_eae65785ef36_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第三十二条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_eae65785ef36_32 : Rule := ⟨"eae65785ef36_32", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_eae65785ef36_32 (x : Evidence) :
    review check_eae65785ef36_32 x = .follow ↔ supported check_eae65785ef36_32 x :=
  supported_iff check_eae65785ef36_32 x
example : tests check_eae65785ef36_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2015f1aeed8e_39 : Rule := ⟨"2015f1aeed8e_39", .criminal, "构成犯罪的"⟩
theorem rule_2015f1aeed8e_39 (x : Evidence) :
    review check_2015f1aeed8e_39 x = .criminal ↔ supported check_2015f1aeed8e_39 x :=
  supported_iff check_2015f1aeed8e_39 x
example : tests check_2015f1aeed8e_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2015f1aeed8e_41 : Rule := ⟨"2015f1aeed8e_41", .criminal, "构成犯罪的"⟩
theorem rule_2015f1aeed8e_41 (x : Evidence) :
    review check_2015f1aeed8e_41 x = .criminal ↔ supported check_2015f1aeed8e_41 x :=
  supported_iff check_2015f1aeed8e_41 x
example : tests check_2015f1aeed8e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十八条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_63b72d68c5c6_38 : Rule := ⟨"63b72d68c5c6_38", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_63b72d68c5c6_38 (x : Evidence) :
    review check_63b72d68c5c6_38 x = .follow ↔ supported check_63b72d68c5c6_38 x :=
  supported_iff check_63b72d68c5c6_38 x
example : tests check_63b72d68c5c6_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_537b6d6201a3_21 : Rule := ⟨"537b6d6201a3_21", .criminal, "构成犯罪的"⟩
theorem rule_537b6d6201a3_21 (x : Evidence) :
    review check_537b6d6201a3_21 x = .criminal ↔ supported check_537b6d6201a3_21 x :=
  supported_iff check_537b6d6201a3_21 x
example : tests check_537b6d6201a3_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_537b6d6201a3_22 : Rule := ⟨"537b6d6201a3_22", .criminal, "构成犯罪的"⟩
theorem rule_537b6d6201a3_22 (x : Evidence) :
    review check_537b6d6201a3_22 x = .criminal ↔ supported check_537b6d6201a3_22 x :=
  supported_iff check_537b6d6201a3_22 x
example : tests check_537b6d6201a3_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吉安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_537b6d6201a3_23 : Rule := ⟨"537b6d6201a3_23", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_537b6d6201a3_23 (x : Evidence) :
    review check_537b6d6201a3_23 x = .follow ↔ supported check_537b6d6201a3_23 x :=
  supported_iff check_537b6d6201a3_23 x
example : tests check_537b6d6201a3_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
