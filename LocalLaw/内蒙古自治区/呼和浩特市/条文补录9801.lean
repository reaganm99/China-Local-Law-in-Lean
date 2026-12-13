import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第九条（节选）　提交市人民代表大会预备会议审议决定的事项，由市人民代表大会常务委员会提出。
办理事项与权限核对
-/
def check_c55ad1cb84af_9 : Rule :=
  ⟨"提交市人民代表大会预备会议审议决定的事项，", "市人民代表大会常务委员会", none, "提出", false⟩
theorem rule_c55ad1cb84af_9 (e : Evidence) :
    review check_c55ad1cb84af_9 e = seen check_c55ad1cb84af_9 ↔
    e.scope check_c55ad1cb84af_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c55ad1cb84af_9.principal = .yes ∧ e.competent check_c55ad1cb84af_9.principal check_c55ad1cb84af_9.act = .yes ∧
    partnerStatus check_c55ad1cb84af_9 e = .yes ∧ e.recorded check_c55ad1cb84af_9.act = .yes :=
  seen_iff check_c55ad1cb84af_9 e
example : tests check_c55ad1cb84af_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第三十五条（节选）　市人民代表大会举行会议的时候，市人民代表大会代表向市人民代表大会提出的对各方面工作的建议、批评和意见，由市人民代表大会常务委员会办事机构交有关机关、组织研究办理，并答复代表。
办理事项与权限核对
-/
def check_c55ad1cb84af_35 : Rule :=
  ⟨"市人民代表大会举行会议的时候，市人民代表大会代表向市人民代表大会提出的对各方面工作的建议、批评和意见，", "市人民代表大会常务委员会办事机构交有关机关、组织", none, "研究办理，并答复代表", false⟩
theorem rule_c55ad1cb84af_35 (e : Evidence) :
    review check_c55ad1cb84af_35 e = seen check_c55ad1cb84af_35 ↔
    e.scope check_c55ad1cb84af_35.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c55ad1cb84af_35.principal = .yes ∧ e.competent check_c55ad1cb84af_35.principal check_c55ad1cb84af_35.act = .yes ∧
    partnerStatus check_c55ad1cb84af_35 e = .yes ∧ e.recorded check_c55ad1cb84af_35.act = .yes :=
  seen_iff check_c55ad1cb84af_35 e
example : tests check_c55ad1cb84af_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六十四条（节选）　市人民代表大会选举产生或者通过的国家机构组成人员，由主席团发布公告予以公布。
办理事项与权限核对
-/
def check_c55ad1cb84af_64 : Rule :=
  ⟨"市人民代表大会选举产生或者通过的国家机构组成人员，", "主席团", none, "发布公告予以公布", false⟩
theorem rule_c55ad1cb84af_64 (e : Evidence) :
    review check_c55ad1cb84af_64 e = seen check_c55ad1cb84af_64 ↔
    e.scope check_c55ad1cb84af_64.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c55ad1cb84af_64.principal = .yes ∧ e.competent check_c55ad1cb84af_64.principal check_c55ad1cb84af_64.act = .yes ∧
    partnerStatus check_c55ad1cb84af_64 e = .yes ∧ e.recorded check_c55ad1cb84af_64.act = .yes :=
  seen_iff check_c55ad1cb84af_64 e
example : tests check_c55ad1cb84af_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第六十五条（节选）　市人民代表大会通过的决议、决定由主席团发布公告予以公布。
办理事项与权限核对
-/
def check_c55ad1cb84af_65 : Rule :=
  ⟨"市人民代表大会通过的决议、决定", "主席团", none, "发布公告予以公布", false⟩
theorem rule_c55ad1cb84af_65 (e : Evidence) :
    review check_c55ad1cb84af_65 e = seen check_c55ad1cb84af_65 ↔
    e.scope check_c55ad1cb84af_65.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c55ad1cb84af_65.principal = .yes ∧ e.competent check_c55ad1cb84af_65.principal check_c55ad1cb84af_65.act = .yes ∧
    partnerStatus check_c55ad1cb84af_65 e = .yes ∧ e.recorded check_c55ad1cb84af_65.act = .yes :=
  seen_iff check_c55ad1cb84af_65 e
example : tests check_c55ad1cb84af_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十条（节选）　各部门各行业自建的气象探测设施纳入国家气象观测网络，由气象主管机构实行统一规划和监督协调。
办理事项与权限核对
-/
def check_0b71e1d3bd4a_10 : Rule :=
  ⟨"各部门各行业自建的气象探测设施纳入国家气象观测网络，", "气象主管机构", none, "实行统一规划和监督协调", false⟩
theorem rule_0b71e1d3bd4a_10 (e : Evidence) :
    review check_0b71e1d3bd4a_10 e = seen check_0b71e1d3bd4a_10 ↔
    e.scope check_0b71e1d3bd4a_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0b71e1d3bd4a_10.principal = .yes ∧ e.competent check_0b71e1d3bd4a_10.principal check_0b71e1d3bd4a_10.act = .yes ∧
    partnerStatus check_0b71e1d3bd4a_10 e = .yes ∧ e.recorded check_0b71e1d3bd4a_10.act = .yes :=
  seen_iff check_0b71e1d3bd4a_10 e
example : tests check_0b71e1d3bd4a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十二条（节选）　超量加价水费征收和使用具体管理办法由市人民政府制定。
办理事项与权限核对
-/
def check_f1a076bad943_12 : Rule :=
  ⟨"超量加价水费征收和使用具体管理办法", "市人民政府", none, "制定", false⟩
theorem rule_f1a076bad943_12 (e : Evidence) :
    review check_f1a076bad943_12 e = seen check_f1a076bad943_12 ↔
    e.scope check_f1a076bad943_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f1a076bad943_12.principal = .yes ∧ e.competent check_f1a076bad943_12.principal check_f1a076bad943_12.act = .yes ∧
    partnerStatus check_f1a076bad943_12 e = .yes ∧ e.recorded check_f1a076bad943_12.act = .yes :=
  seen_iff check_f1a076bad943_12 e
example : tests check_f1a076bad943_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
