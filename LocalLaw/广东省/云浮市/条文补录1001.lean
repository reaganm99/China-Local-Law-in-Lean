import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e2026add92f2_26 : Rule := ⟨"e2026add92f2_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e2026add92f2_26 (x : Evidence) :
    review check_e2026add92f2_26 x = .follow ↔ supported check_e2026add92f2_26 x :=
  supported_iff check_e2026add92f2_26 x
example : tests check_e2026add92f2_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_00aef399f7f7_38 : Rule := ⟨"00aef399f7f7_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_00aef399f7f7_38 (x : Evidence) :
    review check_00aef399f7f7_38 x = .follow ↔ supported check_00aef399f7f7_38 x :=
  supported_iff check_00aef399f7f7_38 x
example : tests check_00aef399f7f7_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第五十五条（节选）　对违反本条例规定的其他行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_a17d194bf51c_55 : Rule := ⟨"a17d194bf51c_55", .regulations, "对违反本条例规定的其他行为，法律、法规另有规定的"⟩
theorem rule_a17d194bf51c_55 (x : Evidence) :
    review check_a17d194bf51c_55 x = .follow ↔ supported check_a17d194bf51c_55 x :=
  supported_iff check_a17d194bf51c_55 x
example : tests check_a17d194bf51c_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a3bfdf7b4694_36 : Rule := ⟨"a3bfdf7b4694_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a3bfdf7b4694_36 (x : Evidence) :
    review check_a3bfdf7b4694_36 x = .follow ↔ supported check_a3bfdf7b4694_36 x :=
  supported_iff check_a3bfdf7b4694_36 x
example : tests check_a3bfdf7b4694_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3bfdf7b4694_37 : Rule := ⟨"a3bfdf7b4694_37", .criminal, "构成犯罪的"⟩
theorem rule_a3bfdf7b4694_37 (x : Evidence) :
    review check_a3bfdf7b4694_37 x = .criminal ↔ supported check_a3bfdf7b4694_37 x :=
  supported_iff check_a3bfdf7b4694_37 x
example : tests check_a3bfdf7b4694_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_598401ebae92_55 : Rule := ⟨"598401ebae92_55", .criminal, "构成犯罪的"⟩
theorem rule_598401ebae92_55 (x : Evidence) :
    review check_598401ebae92_55 x = .criminal ↔ supported check_598401ebae92_55 x :=
  supported_iff check_598401ebae92_55 x
example : tests check_598401ebae92_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定。
法律行政法规转致
-/
def check_598401ebae92_56 : Rule := ⟨"598401ebae92_56", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_598401ebae92_56 (x : Evidence) :
    review check_598401ebae92_56 x = .follow ↔ supported check_598401ebae92_56 x :=
  supported_iff check_598401ebae92_56 x
example : tests check_598401ebae92_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff5339fdfd24_29 : Rule := ⟨"ff5339fdfd24_29", .criminal, "构成犯罪的"⟩
theorem rule_ff5339fdfd24_29 (x : Evidence) :
    review check_ff5339fdfd24_29 x = .criminal ↔ supported check_ff5339fdfd24_29 x :=
  supported_iff check_ff5339fdfd24_29 x
example : tests check_ff5339fdfd24_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
