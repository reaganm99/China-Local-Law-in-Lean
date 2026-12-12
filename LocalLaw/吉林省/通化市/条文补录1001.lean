import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46eb281add11_50 : Rule := ⟨"46eb281add11_50", .criminal, "构成犯罪的"⟩
theorem rule_46eb281add11_50 (x : Evidence) :
    review check_46eb281add11_50 x = .criminal ↔ supported check_46eb281add11_50 x :=
  supported_iff check_46eb281add11_50 x
example : tests check_46eb281add11_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9af5cc345bba_47 : Rule := ⟨"9af5cc345bba_47", .criminal, "构成犯罪的"⟩
theorem rule_9af5cc345bba_47 (x : Evidence) :
    review check_9af5cc345bba_47 x = .criminal ↔ supported check_9af5cc345bba_47 x :=
  supported_iff check_9af5cc345bba_47 x
example : tests check_9af5cc345bba_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9af5cc345bba_48 : Rule := ⟨"9af5cc345bba_48", .criminal, "构成犯罪的"⟩
theorem rule_9af5cc345bba_48 (x : Evidence) :
    review check_9af5cc345bba_48 x = .criminal ↔ supported check_9af5cc345bba_48 x :=
  supported_iff check_9af5cc345bba_48 x
example : tests check_9af5cc345bba_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_910aefe264df_33 : Rule := ⟨"910aefe264df_33", .criminal, "构成犯罪的"⟩
theorem rule_910aefe264df_33 (x : Evidence) :
    review check_910aefe264df_33 x = .criminal ↔ supported check_910aefe264df_33 x :=
  supported_iff check_910aefe264df_33 x
example : tests check_910aefe264df_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
