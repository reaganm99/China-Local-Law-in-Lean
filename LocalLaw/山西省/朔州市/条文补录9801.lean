import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十三条（节选）　常务委员会组成人员，市长、副市长，市中级人民法院院长，市人民检察院检察长，本市出席省人民代表大会的代表，由市人民代表大会依法选举。
办理事项与权限核对
-/
def check_6dfd6f3d15ff_43 : Rule :=
  ⟨"常务委员会组成人员，市长、副市长，市中级人民法院院长，市人民检察院检察长，本市出席省人民代表大会的代表，", "市人民代表大会", none, "依法选举", false⟩
theorem rule_6dfd6f3d15ff_43 (e : Evidence) :
    review check_6dfd6f3d15ff_43 e = seen check_6dfd6f3d15ff_43 ↔
    e.scope check_6dfd6f3d15ff_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6dfd6f3d15ff_43.principal = .yes ∧ e.competent check_6dfd6f3d15ff_43.principal check_6dfd6f3d15ff_43.act = .yes ∧
    partnerStatus check_6dfd6f3d15ff_43 e = .yes ∧ e.recorded check_6dfd6f3d15ff_43.act = .yes :=
  seen_iff check_6dfd6f3d15ff_43 e
example : tests check_6dfd6f3d15ff_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十二条（节选）　选举或者表决结果，由会议主持人当场宣布。
办理事项与权限核对
-/
def check_6dfd6f3d15ff_52 : Rule :=
  ⟨"选举或者表决结果，", "会议", none, "主持人当场宣布", false⟩
theorem rule_6dfd6f3d15ff_52 (e : Evidence) :
    review check_6dfd6f3d15ff_52 e = seen check_6dfd6f3d15ff_52 ↔
    e.scope check_6dfd6f3d15ff_52.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6dfd6f3d15ff_52.principal = .yes ∧ e.competent check_6dfd6f3d15ff_52.principal check_6dfd6f3d15ff_52.act = .yes ∧
    partnerStatus check_6dfd6f3d15ff_52 e = .yes ∧ e.recorded check_6dfd6f3d15ff_52.act = .yes :=
  seen_iff check_6dfd6f3d15ff_52 e
example : tests check_6dfd6f3d15ff_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十三条（节选）　市人大代表的发言，经本人同意，由大会秘书处通过简报印发代表。
办理事项与权限核对
-/
def check_6dfd6f3d15ff_73 : Rule :=
  ⟨"市人大代表的发言，经本人同意，", "大会秘书处", none, "通过简报印发代表", false⟩
theorem rule_6dfd6f3d15ff_73 (e : Evidence) :
    review check_6dfd6f3d15ff_73 e = seen check_6dfd6f3d15ff_73 ↔
    e.scope check_6dfd6f3d15ff_73.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6dfd6f3d15ff_73.principal = .yes ∧ e.competent check_6dfd6f3d15ff_73.principal check_6dfd6f3d15ff_73.act = .yes ∧
    partnerStatus check_6dfd6f3d15ff_73 e = .yes ∧ e.recorded check_6dfd6f3d15ff_73.act = .yes :=
  seen_iff check_6dfd6f3d15ff_73 e
example : tests check_6dfd6f3d15ff_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十八条（节选）　本规则由市人民代表大会常务委员会进行立法解释。
办理事项与权限核对
-/
def check_6dfd6f3d15ff_78 : Rule :=
  ⟨"本规则", "市人民代表大会常务委员会", none, "进行立法解释", false⟩
theorem rule_6dfd6f3d15ff_78 (e : Evidence) :
    review check_6dfd6f3d15ff_78 e = seen check_6dfd6f3d15ff_78 ↔
    e.scope check_6dfd6f3d15ff_78.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6dfd6f3d15ff_78.principal = .yes ∧ e.competent check_6dfd6f3d15ff_78.principal check_6dfd6f3d15ff_78.act = .yes ∧
    partnerStatus check_6dfd6f3d15ff_78 e = .yes ∧ e.recorded check_6dfd6f3d15ff_78.act = .yes :=
  seen_iff check_6dfd6f3d15ff_78 e
example : tests check_6dfd6f3d15ff_78 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十一条（节选）　业主大会、业主委员会的工作经费，由全体业主承担。
办理事项与权限核对
-/
def check_038f39fadb8d_31 : Rule :=
  ⟨"业主大会、业主委员会的工作经费，", "全体业主", none, "承担", false⟩
theorem rule_038f39fadb8d_31 (e : Evidence) :
    review check_038f39fadb8d_31 e = seen check_038f39fadb8d_31 ↔
    e.scope check_038f39fadb8d_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_038f39fadb8d_31.principal = .yes ∧ e.competent check_038f39fadb8d_31.principal check_038f39fadb8d_31.act = .yes ∧
    partnerStatus check_038f39fadb8d_31 e = .yes ∧ e.recorded check_038f39fadb8d_31.act = .yes :=
  seen_iff check_038f39fadb8d_31 e
example : tests check_038f39fadb8d_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
