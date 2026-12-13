import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_689f1197be44_31 : Rule := ⟨"689f1197be44_31", .criminal, "构成犯罪的"⟩
theorem rule_689f1197be44_31 (x : Evidence) :
    review check_689f1197be44_31 x = .criminal ↔ supported check_689f1197be44_31 x :=
  supported_iff check_689f1197be44_31 x
example : tests check_689f1197be44_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德宏傣族景颇族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195f98085096510
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26adc26992a1_30 : Rule := ⟨"26adc26992a1_30", .criminal, "构成犯罪的"⟩
theorem rule_26adc26992a1_30 (x : Evidence) :
    review check_26adc26992a1_30 x = .criminal ↔ supported check_26adc26992a1_30 x :=
  supported_iff check_26adc26992a1_30 x
example : tests check_26adc26992a1_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e943acc02a0_34 : Rule := ⟨"1e943acc02a0_34", .criminal, "构成犯罪的"⟩
theorem rule_1e943acc02a0_34 (x : Evidence) :
    review check_1e943acc02a0_34 x = .criminal ↔ supported check_1e943acc02a0_34 x :=
  supported_iff check_1e943acc02a0_34 x
example : tests check_1e943acc02a0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
