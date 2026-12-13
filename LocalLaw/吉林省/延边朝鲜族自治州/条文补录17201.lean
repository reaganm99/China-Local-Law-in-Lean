import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第三十六条（节选）　对本条例施行前已经饲养的禁养犬只，养犬人应当自禁养犬名录公布之日起两个月内自行处理。
明确要求的主语或事项与履行记录
-/
def check_bac08cd5f46c_36 : Rule :=
  ⟨"对本条例施行前已经饲养的禁养犬只，养犬人", .subject, "应当自禁养犬名录公布之日起两个月内自行处理"⟩
theorem rule_bac08cd5f46c_36 (e : Evidence) :
    review check_bac08cd5f46c_36 e = .supports ↔ e.scope check_bac08cd5f46c_36.lead = .yes ∧
      e.subject check_bac08cd5f46c_36.lead = .yes ∧ frameMatches check_bac08cd5f46c_36 e = .yes ∧ e.excepted = .no ∧
      found check_bac08cd5f46c_36 e true = true ∧ found check_bac08cd5f46c_36 e false = false :=
  support_iff check_bac08cd5f46c_36 e
example : tests check_bac08cd5f46c_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第二十四条（节选）　体育场馆、旅游景点、商场、娱乐场所等人员密集的单位，应当设置符合紧急疏散需要且指示明显的出口、通道，在具有危险因素的场所和设施、设备上设置明显的安全警示标志，配备应急器材和设施，并根据生产经营设施的承载负荷或者生产经营场所核定的人数控制人员进入。
明确要求的主语或事项与履行记录
-/
def check_485532ed9ccc_24 : Rule :=
  ⟨"体育场馆、旅游景点、商场、娱乐场所等人员密集的单位，", .subject, "应当设置符合紧急疏散需要且指示明显的出口、通道，在具有危险因素的场所和设施、设备上设置明显的安全警示标志，配备应急器材和设施，并根据生产经营设施的承载负荷或者生产经营场所核定的人数控制人员进入"⟩
theorem rule_485532ed9ccc_24 (e : Evidence) :
    review check_485532ed9ccc_24 e = .supports ↔ e.scope check_485532ed9ccc_24.lead = .yes ∧
      e.subject check_485532ed9ccc_24.lead = .yes ∧ frameMatches check_485532ed9ccc_24 e = .yes ∧ e.excepted = .no ∧
      found check_485532ed9ccc_24 e true = true ∧ found check_485532ed9ccc_24 e false = false :=
  support_iff check_485532ed9ccc_24 e
example : tests check_485532ed9ccc_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十八条（节选）　生产安全事故应急救援预案演练结束后，组织单位应当对演练效果进行评估并形成评估报告。
明确要求的办理场合与履行记录
-/
def check_485532ed9ccc_38 : Rule :=
  ⟨"生产安全事故应急救援预案演练结束后，组织单位", .event, "应当对演练效果进行评估并形成评估报告"⟩
theorem rule_485532ed9ccc_38 (e : Evidence) :
    review check_485532ed9ccc_38 e = .supports ↔ e.scope check_485532ed9ccc_38.lead = .yes ∧
      e.subject check_485532ed9ccc_38.lead = .yes ∧ frameMatches check_485532ed9ccc_38 e = .yes ∧ e.excepted = .no ∧
      found check_485532ed9ccc_38 e true = true ∧ found check_485532ed9ccc_38 e false = false :=
  support_iff check_485532ed9ccc_38 e
example : tests check_485532ed9ccc_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
