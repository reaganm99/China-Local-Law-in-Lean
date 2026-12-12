import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acdd724711be_26 : Rule := ⟨"acdd724711be_26", .criminal, "构成犯罪的"⟩
theorem rule_acdd724711be_26 (x : Evidence) :
    review check_acdd724711be_26 x = .criminal ↔ supported check_acdd724711be_26 x :=
  supported_iff check_acdd724711be_26 x
example : tests check_acdd724711be_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5a316941c3b_47 : Rule := ⟨"d5a316941c3b_47", .criminal, "构成犯罪的"⟩
theorem rule_d5a316941c3b_47 (x : Evidence) :
    review check_d5a316941c3b_47 x = .criminal ↔ supported check_d5a316941c3b_47 x :=
  supported_iff check_d5a316941c3b_47 x
example : tests check_d5a316941c3b_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46c3ea00d35f_26 : Rule := ⟨"46c3ea00d35f_26", .criminal, "构成犯罪的"⟩
theorem rule_46c3ea00d35f_26 (x : Evidence) :
    review check_46c3ea00d35f_26 x = .criminal ↔ supported check_46c3ea00d35f_26 x :=
  supported_iff check_46c3ea00d35f_26 x
example : tests check_46c3ea00d35f_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03891d383d89_32 : Rule := ⟨"03891d383d89_32", .criminal, "构成犯罪的"⟩
theorem rule_03891d383d89_32 (x : Evidence) :
    review check_03891d383d89_32 x = .criminal ↔ supported check_03891d383d89_32 x :=
  supported_iff check_03891d383d89_32 x
example : tests check_03891d383d89_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_253c90111840_39 : Rule := ⟨"253c90111840_39", .criminal, "构成犯罪的"⟩
theorem rule_253c90111840_39 (x : Evidence) :
    review check_253c90111840_39 x = .criminal ↔ supported check_253c90111840_39 x :=
  supported_iff check_253c90111840_39 x
example : tests check_253c90111840_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ad1a04685be_21 : Rule := ⟨"0ad1a04685be_21", .criminal, "构成犯罪的"⟩
theorem rule_0ad1a04685be_21 (x : Evidence) :
    review check_0ad1a04685be_21 x = .criminal ↔ supported check_0ad1a04685be_21 x :=
  supported_iff check_0ad1a04685be_21 x
example : tests check_0ad1a04685be_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ad1a04685be_24 : Rule := ⟨"0ad1a04685be_24", .criminal, "构成犯罪的"⟩
theorem rule_0ad1a04685be_24 (x : Evidence) :
    review check_0ad1a04685be_24 x = .criminal ↔ supported check_0ad1a04685be_24 x :=
  supported_iff check_0ad1a04685be_24 x
example : tests check_0ad1a04685be_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27c11633c76a_25 : Rule := ⟨"27c11633c76a_25", .criminal, "构成犯罪的"⟩
theorem rule_27c11633c76a_25 (x : Evidence) :
    review check_27c11633c76a_25 x = .criminal ↔ supported check_27c11633c76a_25 x :=
  supported_iff check_27c11633c76a_25 x
example : tests check_27c11633c76a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
