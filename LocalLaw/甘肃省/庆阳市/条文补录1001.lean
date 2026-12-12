import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第四十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_75c11ec3df8f_47 : Rule := ⟨"75c11ec3df8f_47", .criminal, "构成犯罪的"⟩
theorem rule_75c11ec3df8f_47 (x : Evidence) :
    review check_75c11ec3df8f_47 x = .criminal ↔ supported check_75c11ec3df8f_47 x :=
  supported_iff check_75c11ec3df8f_47 x
example : tests check_75c11ec3df8f_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfba18517205_13 : Rule := ⟨"bfba18517205_13", .criminal, "构成犯罪的"⟩
theorem rule_bfba18517205_13 (x : Evidence) :
    review check_bfba18517205_13 x = .criminal ↔ supported check_bfba18517205_13 x :=
  supported_iff check_bfba18517205_13 x
example : tests check_bfba18517205_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfba18517205_15 : Rule := ⟨"bfba18517205_15", .criminal, "构成犯罪的"⟩
theorem rule_bfba18517205_15 (x : Evidence) :
    review check_bfba18517205_15 x = .criminal ↔ supported check_bfba18517205_15 x :=
  supported_iff check_bfba18517205_15 x
example : tests check_bfba18517205_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56798317ad8d_43 : Rule := ⟨"56798317ad8d_43", .criminal, "构成犯罪的"⟩
theorem rule_56798317ad8d_43 (x : Evidence) :
    review check_56798317ad8d_43 x = .criminal ↔ supported check_56798317ad8d_43 x :=
  supported_iff check_56798317ad8d_43 x
example : tests check_56798317ad8d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_56798317ad8d_44 : Rule := ⟨"56798317ad8d_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_56798317ad8d_44 (x : Evidence) :
    review check_56798317ad8d_44 x = .follow ↔ supported check_56798317ad8d_44 x :=
  supported_iff check_56798317ad8d_44 x
example : tests check_56798317ad8d_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
