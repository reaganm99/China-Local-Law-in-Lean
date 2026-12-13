import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第八条（节选）　编制城市绿地系统规划应当从实际出发，根据本地特点，科学确定城市绿化目标和布局，规定各类绿地的保护原则，按照国家和本条例规定的城市绿化规划指标确定绿化用地指标，并利用原有地形、地貌、水体、植被和历史文化遗址等自然、人文条件，合理配置各类城市绿地。
主语或事项与履行记录
-/
def check_64d87ce544c6_8 : Rule :=
  ⟨"编制城市绿地系统规划", .subject, "应当从实际出发，根据本地特点，科学确定城市绿化目标和布局，规定各类绿地的保护原则，按照国家和本条例规定的城市绿化规划指标确定绿化用地指标，并利用原有地形、地貌、水体、植被和历史文化遗址等自然、人文条件，合理配置各类城市绿地"⟩
theorem rule_64d87ce544c6_8 (e : Evidence) :
    review check_64d87ce544c6_8 e = .supports ↔ e.scope check_64d87ce544c6_8.lead = .yes ∧
      e.subject check_64d87ce544c6_8.lead = .yes ∧ frameMatches check_64d87ce544c6_8 e = .yes ∧ e.excepted = .no ∧
      found check_64d87ce544c6_8 e true = true ∧ found check_64d87ce544c6_8 e false = false :=
  support_iff check_64d87ce544c6_8 e
set_option maxRecDepth 4096 in
example : tests check_64d87ce544c6_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第二十二条（节选）　城市园林绿化应当选用节水耐旱型树木、花草，采用喷灌、微灌等节水灌溉方式，严格控制景观用水。
主语或事项与履行记录
-/
def check_e66fd5f03f7b_22 : Rule :=
  ⟨"城市园林绿化", .subject, "应当选用节水耐旱型树木、花草，采用喷灌、微灌等节水灌溉方式，严格控制景观用水"⟩
theorem rule_e66fd5f03f7b_22 (e : Evidence) :
    review check_e66fd5f03f7b_22 e = .supports ↔ e.scope check_e66fd5f03f7b_22.lead = .yes ∧
      e.subject check_e66fd5f03f7b_22.lead = .yes ∧ frameMatches check_e66fd5f03f7b_22 e = .yes ∧ e.excepted = .no ∧
      found check_e66fd5f03f7b_22 e true = true ∧ found check_e66fd5f03f7b_22 e false = false :=
  support_iff check_e66fd5f03f7b_22 e
example : tests check_e66fd5f03f7b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第三十条（节选）　新建、改建、扩建市政基础设施工程应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施。
主语或事项与履行记录
-/
def check_e66fd5f03f7b_30 : Rule :=
  ⟨"新建、改建、扩建市政基础设施工程", .subject, "应当配套建设雨水收集利用设施，增加绿地、砂石地面、可渗透路面和自然地面对雨水的滞渗能力，利用建筑物、停车场、广场、道路等建设雨水收集利用设施"⟩
theorem rule_e66fd5f03f7b_30 (e : Evidence) :
    review check_e66fd5f03f7b_30 e = .supports ↔ e.scope check_e66fd5f03f7b_30.lead = .yes ∧
      e.subject check_e66fd5f03f7b_30.lead = .yes ∧ frameMatches check_e66fd5f03f7b_30 e = .yes ∧ e.excepted = .no ∧
      found check_e66fd5f03f7b_30 e true = true ∧ found check_e66fd5f03f7b_30 e false = false :=
  support_iff check_e66fd5f03f7b_30 e
example : tests check_e66fd5f03f7b_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
