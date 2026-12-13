import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十七条（节选）　卡山自然保护区内的建设项目，应当执行生态环境影响评价制度，取得生态环境主管部门批准的生态环境影响评价报告书或者生态环境影响报告表。
主语或事项与履行记录
-/
def check_0741402ce39f_17 : Rule :=
  ⟨"卡山自然保护区内的建设项目，", .subject, "应当执行生态环境影响评价制度，取得生态环境主管部门批准的生态环境影响评价报告书或者生态环境影响报告表"⟩
theorem rule_0741402ce39f_17 (e : Evidence) :
    review check_0741402ce39f_17 e = .supports ↔ e.scope check_0741402ce39f_17.lead = .yes ∧
      e.subject check_0741402ce39f_17.lead = .yes ∧ frameMatches check_0741402ce39f_17 e = .yes ∧ e.excepted = .no ∧
      found check_0741402ce39f_17 e true = true ∧ found check_0741402ce39f_17 e false = false :=
  support_iff check_0741402ce39f_17 e
example : tests check_0741402ce39f_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十五条（节选）　地下建筑内的公众聚集场所应当配备自救器材和辅助疏散设施。
主语或事项与履行记录
-/
def check_a2e0db76f97d_35 : Rule :=
  ⟨"地下建筑内的公众聚集场所", .subject, "应当配备自救器材和辅助疏散设施"⟩
theorem rule_a2e0db76f97d_35 (e : Evidence) :
    review check_a2e0db76f97d_35 e = .supports ↔ e.scope check_a2e0db76f97d_35.lead = .yes ∧
      e.subject check_a2e0db76f97d_35.lead = .yes ∧ frameMatches check_a2e0db76f97d_35 e = .yes ∧ e.excepted = .no ∧
      found check_a2e0db76f97d_35 e true = true ∧ found check_a2e0db76f97d_35 e false = false :=
  support_iff check_a2e0db76f97d_35 e
example : tests check_a2e0db76f97d_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
