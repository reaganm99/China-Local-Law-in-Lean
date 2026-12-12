import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3511dabcf897_51 : Rule := ⟨"3511dabcf897_51", .criminal, "构成犯罪的"⟩
theorem rule_3511dabcf897_51 (x : Evidence) :
    review check_3511dabcf897_51 x = .criminal ↔ supported check_3511dabcf897_51 x :=
  supported_iff check_3511dabcf897_51 x
example : tests check_3511dabcf897_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a9fef91f002_26 : Rule := ⟨"2a9fef91f002_26", .criminal, "构成犯罪的"⟩
theorem rule_2a9fef91f002_26 (x : Evidence) :
    review check_2a9fef91f002_26 x = .criminal ↔ supported check_2a9fef91f002_26 x :=
  supported_iff check_2a9fef91f002_26 x
example : tests check_2a9fef91f002_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bad13381ab3a_31 : Rule := ⟨"bad13381ab3a_31", .criminal, "构成犯罪的"⟩
theorem rule_bad13381ab3a_31 (x : Evidence) :
    review check_bad13381ab3a_31 x = .criminal ↔ supported check_bad13381ab3a_31 x :=
  supported_iff check_bad13381ab3a_31 x
example : tests check_bad13381ab3a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ec67b33b8f9_49 : Rule := ⟨"6ec67b33b8f9_49", .criminal, "构成犯罪的"⟩
theorem rule_6ec67b33b8f9_49 (x : Evidence) :
    review check_6ec67b33b8f9_49 x = .criminal ↔ supported check_6ec67b33b8f9_49 x :=
  supported_iff check_6ec67b33b8f9_49 x
example : tests check_6ec67b33b8f9_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第二十三条（节选）　违反本规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a99f6600d799_23 : Rule := ⟨"a99f6600d799_23", .regulations, "违反本规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_a99f6600d799_23 (x : Evidence) :
    review check_a99f6600d799_23 x = .follow ↔ supported check_a99f6600d799_23 x :=
  supported_iff check_a99f6600d799_23 x
example : tests check_a99f6600d799_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a98499dcb083_9 : Rule := ⟨"a98499dcb083_9", .criminal, "构成犯罪的"⟩
theorem rule_a98499dcb083_9 (x : Evidence) :
    review check_a98499dcb083_9 x = .criminal ↔ supported check_a98499dcb083_9 x :=
  supported_iff check_a98499dcb083_9 x
example : tests check_a98499dcb083_9 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee65727510aa_43 : Rule := ⟨"ee65727510aa_43", .criminal, "构成犯罪的"⟩
theorem rule_ee65727510aa_43 (x : Evidence) :
    review check_ee65727510aa_43 x = .criminal ↔ supported check_ee65727510aa_43 x :=
  supported_iff check_ee65727510aa_43 x
example : tests check_ee65727510aa_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第四十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ee65727510aa_44 : Rule := ⟨"ee65727510aa_44", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_ee65727510aa_44 (x : Evidence) :
    review check_ee65727510aa_44 x = .follow ↔ supported check_ee65727510aa_44 x :=
  supported_iff check_ee65727510aa_44 x
example : tests check_ee65727510aa_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《张家界市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449147f516f77
原文节选
第八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ce60a540aba_8 : Rule := ⟨"5ce60a540aba_8", .criminal, "构成犯罪的"⟩
theorem rule_5ce60a540aba_8 (x : Evidence) :
    review check_5ce60a540aba_8 x = .criminal ↔ supported check_5ce60a540aba_8 x :=
  supported_iff check_5ce60a540aba_8 x
example : tests check_5ce60a540aba_8 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
