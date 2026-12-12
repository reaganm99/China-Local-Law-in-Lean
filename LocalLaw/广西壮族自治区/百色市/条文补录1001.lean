import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a218b639cc4c_25 : Rule := ⟨"a218b639cc4c_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a218b639cc4c_25 (x : Evidence) :
    review check_a218b639cc4c_25 x = .follow ↔ supported check_a218b639cc4c_25 x :=
  supported_iff check_a218b639cc4c_25 x
example : tests check_a218b639cc4c_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a218b639cc4c_29 : Rule := ⟨"a218b639cc4c_29", .criminal, "构成犯罪的"⟩
theorem rule_a218b639cc4c_29 (x : Evidence) :
    review check_a218b639cc4c_29 x = .criminal ↔ supported check_a218b639cc4c_29 x :=
  supported_iff check_a218b639cc4c_29 x
example : tests check_a218b639cc4c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_61ffad8d2e7d_36 : Rule := ⟨"61ffad8d2e7d_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_61ffad8d2e7d_36 (x : Evidence) :
    review check_61ffad8d2e7d_36 x = .follow ↔ supported check_61ffad8d2e7d_36 x :=
  supported_iff check_61ffad8d2e7d_36 x
example : tests check_61ffad8d2e7d_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b254d3e25eaa_30 : Rule := ⟨"b254d3e25eaa_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b254d3e25eaa_30 (x : Evidence) :
    review check_b254d3e25eaa_30 x = .follow ↔ supported check_b254d3e25eaa_30 x :=
  supported_iff check_b254d3e25eaa_30 x
example : tests check_b254d3e25eaa_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5e148edcf900_31 : Rule := ⟨"5e148edcf900_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5e148edcf900_31 (x : Evidence) :
    review check_5e148edcf900_31 x = .follow ↔ supported check_5e148edcf900_31 x :=
  supported_iff check_5e148edcf900_31 x
example : tests check_5e148edcf900_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_751e73347d25_25 : Rule := ⟨"751e73347d25_25", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_751e73347d25_25 (x : Evidence) :
    review check_751e73347d25_25 x = .follow ↔ supported check_751e73347d25_25 x :=
  supported_iff check_751e73347d25_25 x
example : tests check_751e73347d25_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7c6bd195432b_30 : Rule := ⟨"7c6bd195432b_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7c6bd195432b_30 (x : Evidence) :
    review check_7c6bd195432b_30 x = .follow ↔ supported check_7c6bd195432b_30 x :=
  supported_iff check_7c6bd195432b_30 x
example : tests check_7c6bd195432b_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
