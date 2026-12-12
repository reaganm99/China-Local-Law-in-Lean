import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5e52353b555_43 : Rule := ⟨"f5e52353b555_43", .criminal, "构成犯罪的"⟩
theorem rule_f5e52353b555_43 (x : Evidence) :
    review check_f5e52353b555_43 x = .criminal ↔ supported check_f5e52353b555_43 x :=
  supported_iff check_f5e52353b555_43 x
example : tests check_f5e52353b555_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2e50ce4c58f_40 : Rule := ⟨"d2e50ce4c58f_40", .criminal, "构成犯罪的"⟩
theorem rule_d2e50ce4c58f_40 (x : Evidence) :
    review check_d2e50ce4c58f_40 x = .criminal ↔ supported check_d2e50ce4c58f_40 x :=
  supported_iff check_d2e50ce4c58f_40 x
example : tests check_d2e50ce4c58f_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8447f03c27c9_43 : Rule := ⟨"8447f03c27c9_43", .criminal, "构成犯罪的"⟩
theorem rule_8447f03c27c9_43 (x : Evidence) :
    review check_8447f03c27c9_43 x = .criminal ↔ supported check_8447f03c27c9_43 x :=
  supported_iff check_8447f03c27c9_43 x
example : tests check_8447f03c27c9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8cfeb20a30c7_39 : Rule := ⟨"8cfeb20a30c7_39", .criminal, "构成犯罪的"⟩
theorem rule_8cfeb20a30c7_39 (x : Evidence) :
    review check_8cfeb20a30c7_39 x = .criminal ↔ supported check_8cfeb20a30c7_39 x :=
  supported_iff check_8cfeb20a30c7_39 x
example : tests check_8cfeb20a30c7_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae57c8ed8677_37 : Rule := ⟨"ae57c8ed8677_37", .criminal, "构成犯罪的"⟩
theorem rule_ae57c8ed8677_37 (x : Evidence) :
    review check_ae57c8ed8677_37 x = .criminal ↔ supported check_ae57c8ed8677_37 x :=
  supported_iff check_ae57c8ed8677_37 x
example : tests check_ae57c8ed8677_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0519e3739ad1_31 : Rule := ⟨"0519e3739ad1_31", .criminal, "构成犯罪的"⟩
theorem rule_0519e3739ad1_31 (x : Evidence) :
    review check_0519e3739ad1_31 x = .criminal ↔ supported check_0519e3739ad1_31 x :=
  supported_iff check_0519e3739ad1_31 x
example : tests check_0519e3739ad1_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4b4f5e90d3d_31 : Rule := ⟨"f4b4f5e90d3d_31", .criminal, "构成犯罪的"⟩
theorem rule_f4b4f5e90d3d_31 (x : Evidence) :
    review check_f4b4f5e90d3d_31 x = .criminal ↔ supported check_f4b4f5e90d3d_31 x :=
  supported_iff check_f4b4f5e90d3d_31 x
example : tests check_f4b4f5e90d3d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f87695877851_35 : Rule := ⟨"f87695877851_35", .criminal, "构成犯罪的"⟩
theorem rule_f87695877851_35 (x : Evidence) :
    review check_f87695877851_35 x = .criminal ↔ supported check_f87695877851_35 x :=
  supported_iff check_f87695877851_35 x
example : tests check_f87695877851_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
