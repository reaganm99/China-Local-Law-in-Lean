import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ef897582b37c_12 : Rule := ⟨"ef897582b37c_12", .criminal, "构成犯罪的"⟩
theorem rule_ef897582b37c_12 (x : Evidence) :
    review check_ef897582b37c_12 x = .criminal ↔ supported check_ef897582b37c_12 x :=
  supported_iff check_ef897582b37c_12 x
example : tests check_ef897582b37c_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第三十五条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61a10b6a14ea_35 : Rule := ⟨"61a10b6a14ea_35", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_61a10b6a14ea_35 (x : Evidence) :
    review check_61a10b6a14ea_35 x = .criminal ↔ supported check_61a10b6a14ea_35 x :=
  supported_iff check_61a10b6a14ea_35 x
example : tests check_61a10b6a14ea_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十六条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_38abec50d712_46 : Rule := ⟨"38abec50d712_46", .regulations, "法律、法规另有规定的"⟩
theorem rule_38abec50d712_46 (x : Evidence) :
    review check_38abec50d712_46 x = .follow ↔ supported check_38abec50d712_46 x :=
  supported_iff check_38abec50d712_46 x
example : tests check_38abec50d712_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
