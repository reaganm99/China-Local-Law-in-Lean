import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6327cbbf263b_35 : Rule := ⟨"6327cbbf263b_35", .criminal, "构成犯罪的"⟩
theorem rule_6327cbbf263b_35 (x : Evidence) :
    review check_6327cbbf263b_35 x = .criminal ↔ supported check_6327cbbf263b_35 x :=
  supported_iff check_6327cbbf263b_35 x
example : tests check_6327cbbf263b_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a526aa6d5d14_14 : Rule := ⟨"a526aa6d5d14_14", .criminal, "构成犯罪的"⟩
theorem rule_a526aa6d5d14_14 (x : Evidence) :
    review check_a526aa6d5d14_14 x = .criminal ↔ supported check_a526aa6d5d14_14 x :=
  supported_iff check_a526aa6d5d14_14 x
example : tests check_a526aa6d5d14_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76c4aca612f7_14 : Rule := ⟨"76c4aca612f7_14", .criminal, "构成犯罪的"⟩
theorem rule_76c4aca612f7_14 (x : Evidence) :
    review check_76c4aca612f7_14 x = .criminal ↔ supported check_76c4aca612f7_14 x :=
  supported_iff check_76c4aca612f7_14 x
example : tests check_76c4aca612f7_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e4fb5724ef6_33 : Rule := ⟨"3e4fb5724ef6_33", .criminal, "构成犯罪的"⟩
theorem rule_3e4fb5724ef6_33 (x : Evidence) :
    review check_3e4fb5724ef6_33 x = .criminal ↔ supported check_3e4fb5724ef6_33 x :=
  supported_iff check_3e4fb5724ef6_33 x
example : tests check_3e4fb5724ef6_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a46cba3cfdc_26 : Rule := ⟨"0a46cba3cfdc_26", .criminal, "构成犯罪的"⟩
theorem rule_0a46cba3cfdc_26 (x : Evidence) :
    review check_0a46cba3cfdc_26 x = .criminal ↔ supported check_0a46cba3cfdc_26 x :=
  supported_iff check_0a46cba3cfdc_26 x
example : tests check_0a46cba3cfdc_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa3aadd37932_24 : Rule := ⟨"aa3aadd37932_24", .criminal, "构成犯罪的"⟩
theorem rule_aa3aadd37932_24 (x : Evidence) :
    review check_aa3aadd37932_24 x = .criminal ↔ supported check_aa3aadd37932_24 x :=
  supported_iff check_aa3aadd37932_24 x
example : tests check_aa3aadd37932_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa3aadd37932_25 : Rule := ⟨"aa3aadd37932_25", .criminal, "构成犯罪的"⟩
theorem rule_aa3aadd37932_25 (x : Evidence) :
    review check_aa3aadd37932_25 x = .criminal ↔ supported check_aa3aadd37932_25 x :=
  supported_iff check_aa3aadd37932_25 x
example : tests check_aa3aadd37932_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_32942594e3c1_34 : Rule := ⟨"32942594e3c1_34", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_32942594e3c1_34 (x : Evidence) :
    review check_32942594e3c1_34 x = .follow ↔ supported check_32942594e3c1_34 x :=
  supported_iff check_32942594e3c1_34 x
example : tests check_32942594e3c1_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_827314f744c9_16 : Rule := ⟨"827314f744c9_16", .criminal, "构成犯罪的"⟩
theorem rule_827314f744c9_16 (x : Evidence) :
    review check_827314f744c9_16 x = .criminal ↔ supported check_827314f744c9_16 x :=
  supported_iff check_827314f744c9_16 x
example : tests check_827314f744c9_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_827314f744c9_20 : Rule := ⟨"827314f744c9_20", .criminal, "构成犯罪的"⟩
theorem rule_827314f744c9_20 (x : Evidence) :
    review check_827314f744c9_20 x = .criminal ↔ supported check_827314f744c9_20 x :=
  supported_iff check_827314f744c9_20 x
example : tests check_827314f744c9_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
