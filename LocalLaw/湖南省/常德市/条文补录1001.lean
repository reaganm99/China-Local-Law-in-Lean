import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《常德市促进合成生物制造产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3db92d1e9ae2_18 : Rule := ⟨"3db92d1e9ae2_18", .criminal, "构成犯罪的"⟩
theorem rule_3db92d1e9ae2_18 (x : Evidence) :
    review check_3db92d1e9ae2_18 x = .criminal ↔ supported check_3db92d1e9ae2_18 x :=
  supported_iff check_3db92d1e9ae2_18 x
example : tests check_3db92d1e9ae2_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第三十一条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9be2a5f6bec0_31 : Rule := ⟨"9be2a5f6bec0_31", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_9be2a5f6bec0_31 (x : Evidence) :
    review check_9be2a5f6bec0_31 x = .criminal ↔ supported check_9be2a5f6bec0_31 x :=
  supported_iff check_9be2a5f6bec0_31 x
example : tests check_9be2a5f6bec0_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
