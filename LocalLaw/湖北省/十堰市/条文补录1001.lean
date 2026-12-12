import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7adbee12c46d_30 : Rule := ⟨"7adbee12c46d_30", .criminal, "构成犯罪的"⟩
theorem rule_7adbee12c46d_30 (x : Evidence) :
    review check_7adbee12c46d_30 x = .criminal ↔ supported check_7adbee12c46d_30 x :=
  supported_iff check_7adbee12c46d_30 x
example : tests check_7adbee12c46d_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2fa121d39c19_36 : Rule := ⟨"2fa121d39c19_36", .criminal, "构成犯罪的"⟩
theorem rule_2fa121d39c19_36 (x : Evidence) :
    review check_2fa121d39c19_36 x = .criminal ↔ supported check_2fa121d39c19_36 x :=
  supported_iff check_2fa121d39c19_36 x
example : tests check_2fa121d39c19_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3641c42cccde_28 : Rule := ⟨"3641c42cccde_28", .criminal, "构成犯罪的"⟩
theorem rule_3641c42cccde_28 (x : Evidence) :
    review check_3641c42cccde_28 x = .criminal ↔ supported check_3641c42cccde_28 x :=
  supported_iff check_3641c42cccde_28 x
example : tests check_3641c42cccde_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第四十六条（节选）　违反本条例规定，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_0a8b83b4af27_46 : Rule := ⟨"0a8b83b4af27_46", .regulations, "违反本条例规定，法律、法规已有规定的"⟩
theorem rule_0a8b83b4af27_46 (x : Evidence) :
    review check_0a8b83b4af27_46 x = .follow ↔ supported check_0a8b83b4af27_46 x :=
  supported_iff check_0a8b83b4af27_46 x
example : tests check_0a8b83b4af27_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a8b83b4af27_50 : Rule := ⟨"0a8b83b4af27_50", .criminal, "构成犯罪的"⟩
theorem rule_0a8b83b4af27_50 (x : Evidence) :
    review check_0a8b83b4af27_50 x = .criminal ↔ supported check_0a8b83b4af27_50 x :=
  supported_iff check_0a8b83b4af27_50 x
example : tests check_0a8b83b4af27_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0528f446874_23 : Rule := ⟨"b0528f446874_23", .criminal, "构成犯罪的"⟩
theorem rule_b0528f446874_23 (x : Evidence) :
    review check_b0528f446874_23 x = .criminal ↔ supported check_b0528f446874_23 x :=
  supported_iff check_b0528f446874_23 x
example : tests check_b0528f446874_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
