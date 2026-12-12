import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91f41f89ee51_30 : Rule := ⟨"91f41f89ee51_30", .criminal, "构成犯罪的"⟩
theorem rule_91f41f89ee51_30 (x : Evidence) :
    review check_91f41f89ee51_30 x = .criminal ↔ supported check_91f41f89ee51_30 x :=
  supported_iff check_91f41f89ee51_30 x
example : tests check_91f41f89ee51_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c863a61df97_35 : Rule := ⟨"9c863a61df97_35", .criminal, "构成犯罪的"⟩
theorem rule_9c863a61df97_35 (x : Evidence) :
    review check_9c863a61df97_35 x = .criminal ↔ supported check_9c863a61df97_35 x :=
  supported_iff check_9c863a61df97_35 x
example : tests check_9c863a61df97_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bb3989fbee3_22 : Rule := ⟨"8bb3989fbee3_22", .criminal, "构成犯罪的"⟩
theorem rule_8bb3989fbee3_22 (x : Evidence) :
    review check_8bb3989fbee3_22 x = .criminal ↔ supported check_8bb3989fbee3_22 x :=
  supported_iff check_8bb3989fbee3_22 x
example : tests check_8bb3989fbee3_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc3f7da3c0f6_25 : Rule := ⟨"cc3f7da3c0f6_25", .criminal, "构成犯罪的"⟩
theorem rule_cc3f7da3c0f6_25 (x : Evidence) :
    review check_cc3f7da3c0f6_25 x = .criminal ↔ supported check_cc3f7da3c0f6_25 x :=
  supported_iff check_cc3f7da3c0f6_25 x
example : tests check_cc3f7da3c0f6_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
