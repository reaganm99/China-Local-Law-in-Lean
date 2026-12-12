import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_97f6520b1cbd_34 : Rule := ⟨"97f6520b1cbd_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_97f6520b1cbd_34 (x : Evidence) :
    review check_97f6520b1cbd_34 x = .follow ↔ supported check_97f6520b1cbd_34 x :=
  supported_iff check_97f6520b1cbd_34 x
example : tests check_97f6520b1cbd_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_62cc8d957b21_17 : Rule := ⟨"62cc8d957b21_17", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_62cc8d957b21_17 (x : Evidence) :
    review check_62cc8d957b21_17 x = .follow ↔ supported check_62cc8d957b21_17 x :=
  supported_iff check_62cc8d957b21_17 x
example : tests check_62cc8d957b21_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第二十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d878293bde03_28 : Rule := ⟨"d878293bde03_28", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_d878293bde03_28 (x : Evidence) :
    review check_d878293bde03_28 x = .follow ↔ supported check_d878293bde03_28 x :=
  supported_iff check_d878293bde03_28 x
example : tests check_d878293bde03_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_df4e2491fc71_27 : Rule := ⟨"df4e2491fc71_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_df4e2491fc71_27 (x : Evidence) :
    review check_df4e2491fc71_27 x = .follow ↔ supported check_df4e2491fc71_27 x :=
  supported_iff check_df4e2491fc71_27 x
example : tests check_df4e2491fc71_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2aaf9b5d74ea_40 : Rule := ⟨"2aaf9b5d74ea_40", .criminal, "构成犯罪的"⟩
theorem rule_2aaf9b5d74ea_40 (x : Evidence) :
    review check_2aaf9b5d74ea_40 x = .criminal ↔ supported check_2aaf9b5d74ea_40 x :=
  supported_iff check_2aaf9b5d74ea_40 x
example : tests check_2aaf9b5d74ea_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第二十五条（节选）　违反本条例规定，法律、法规另有法律责任规定的，从其规定。
法律法规转致
-/
def check_cedce146adaa_25 : Rule := ⟨"cedce146adaa_25", .regulations, "违反本条例规定，法律、法规另有法律责任规定的"⟩
theorem rule_cedce146adaa_25 (x : Evidence) :
    review check_cedce146adaa_25 x = .follow ↔ supported check_cedce146adaa_25 x :=
  supported_iff check_cedce146adaa_25 x
example : tests check_cedce146adaa_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cedce146adaa_35 : Rule := ⟨"cedce146adaa_35", .criminal, "构成犯罪的"⟩
theorem rule_cedce146adaa_35 (x : Evidence) :
    review check_cedce146adaa_35 x = .criminal ↔ supported check_cedce146adaa_35 x :=
  supported_iff check_cedce146adaa_35 x
example : tests check_cedce146adaa_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ee8a81935659_30 : Rule := ⟨"ee8a81935659_30", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ee8a81935659_30 (x : Evidence) :
    review check_ee8a81935659_30 x = .follow ↔ supported check_ee8a81935659_30 x :=
  supported_iff check_ee8a81935659_30 x
example : tests check_ee8a81935659_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6ddf28d3f5e0_40 : Rule := ⟨"6ddf28d3f5e0_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6ddf28d3f5e0_40 (x : Evidence) :
    review check_6ddf28d3f5e0_40 x = .follow ↔ supported check_6ddf28d3f5e0_40 x :=
  supported_iff check_6ddf28d3f5e0_40 x
example : tests check_6ddf28d3f5e0_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
