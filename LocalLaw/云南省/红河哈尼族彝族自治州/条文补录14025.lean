import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_641f3b59ba48_31 : Rule := ⟨"641f3b59ba48_31", .criminal, "构成犯罪的"⟩
theorem rule_641f3b59ba48_31 (x : Evidence) :
    review check_641f3b59ba48_31 x = .criminal ↔ supported check_641f3b59ba48_31 x :=
  supported_iff check_641f3b59ba48_31 x
example : tests check_641f3b59ba48_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e574ee3bd24c_45 : Rule := ⟨"e574ee3bd24c_45", .criminal, "构成犯罪的"⟩
theorem rule_e574ee3bd24c_45 (x : Evidence) :
    review check_e574ee3bd24c_45 x = .criminal ↔ supported check_e574ee3bd24c_45 x :=
  supported_iff check_e574ee3bd24c_45 x
example : tests check_e574ee3bd24c_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cd403870e4a_28 : Rule := ⟨"9cd403870e4a_28", .criminal, "构成犯罪的"⟩
theorem rule_9cd403870e4a_28 (x : Evidence) :
    review check_9cd403870e4a_28 x = .criminal ↔ supported check_9cd403870e4a_28 x :=
  supported_iff check_9cd403870e4a_28 x
example : tests check_9cd403870e4a_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《红河哈尼族彝族自治州非物质文化遗产项目代表性传承人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165839cfbe10d49
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9cd403870e4a_29 : Rule := ⟨"9cd403870e4a_29", .criminal, "构成犯罪的"⟩
theorem rule_9cd403870e4a_29 (x : Evidence) :
    review check_9cd403870e4a_29 x = .criminal ↔ supported check_9cd403870e4a_29 x :=
  supported_iff check_9cd403870e4a_29 x
example : tests check_9cd403870e4a_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
