import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e82a6e792077_36 : Rule := ⟨"e82a6e792077_36", .criminal, "构成犯罪的"⟩
theorem rule_e82a6e792077_36 (x : Evidence) :
    review check_e82a6e792077_36 x = .criminal ↔ supported check_e82a6e792077_36 x :=
  supported_iff check_e82a6e792077_36 x
example : tests check_e82a6e792077_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f53673ae11d6_31 : Rule := ⟨"f53673ae11d6_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f53673ae11d6_31 (x : Evidence) :
    review check_f53673ae11d6_31 x = .follow ↔ supported check_f53673ae11d6_31 x :=
  supported_iff check_f53673ae11d6_31 x
example : tests check_f53673ae11d6_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文节选
第二十三条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9a146a120946_23 : Rule := ⟨"9a146a120946_23", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9a146a120946_23 (x : Evidence) :
    review check_9a146a120946_23 x = .follow ↔ supported check_9a146a120946_23 x :=
  supported_iff check_9a146a120946_23 x
example : tests check_9a146a120946_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_ffaaabdffade_2 : Rule := ⟨"ffaaabdffade_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_ffaaabdffade_2 (x : Evidence) :
    review check_ffaaabdffade_2 x = .follow ↔ supported check_ffaaabdffade_2 x :=
  supported_iff check_ffaaabdffade_2 x
example : tests check_ffaaabdffade_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
