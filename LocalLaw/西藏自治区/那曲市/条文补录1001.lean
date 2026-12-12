import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_758078a36296_59 : Rule := ⟨"758078a36296_59", .criminal, "构成犯罪的"⟩
theorem rule_758078a36296_59 (x : Evidence) :
    review check_758078a36296_59 x = .criminal ↔ supported check_758078a36296_59 x :=
  supported_iff check_758078a36296_59 x
example : tests check_758078a36296_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_758078a36296_60 : Rule := ⟨"758078a36296_60", .criminal, "构成犯罪的"⟩
theorem rule_758078a36296_60 (x : Evidence) :
    review check_758078a36296_60 x = .criminal ↔ supported check_758078a36296_60 x :=
  supported_iff check_758078a36296_60 x
example : tests check_758078a36296_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fad54f77c27e_34 : Rule := ⟨"fad54f77c27e_34", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_fad54f77c27e_34 (x : Evidence) :
    review check_fad54f77c27e_34 x = .follow ↔ supported check_fad54f77c27e_34 x :=
  supported_iff check_fad54f77c27e_34 x
example : tests check_fad54f77c27e_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
