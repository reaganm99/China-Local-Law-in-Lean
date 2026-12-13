import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十四条（节选）　组织编制和修改城乡规划、土地利用总体规划、交通规划等，应当兼顾全域旅游发展需要，促进旅游项目、旅游设施、旅游服务要素建设。
主语或事项与履行记录
-/
def check_e661935c6fa3_14 : Rule :=
  ⟨"组织编制和修改城乡规划、土地利用总体规划、交通规划等，", .subject, "应当兼顾全域旅游发展需要，促进旅游项目、旅游设施、旅游服务要素建设"⟩
theorem rule_e661935c6fa3_14 (e : Evidence) :
    review check_e661935c6fa3_14 e = .supports ↔ e.scope check_e661935c6fa3_14.lead = .yes ∧
      e.subject check_e661935c6fa3_14.lead = .yes ∧ frameMatches check_e661935c6fa3_14 e = .yes ∧ e.excepted = .no ∧
      found check_e661935c6fa3_14 e true = true ∧ found check_e661935c6fa3_14 e false = false :=
  support_iff check_e661935c6fa3_14 e
example : tests check_e661935c6fa3_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十二条（节选）　新建、改建、扩建道路、桥梁、隧道等市政工程和敷设相关管线，应当同步规划、同步审批、同步实施、同步核实、同步验收。
主语或事项与履行记录
-/
def check_e661935c6fa3_22 : Rule :=
  ⟨"新建、改建、扩建道路、桥梁、隧道等市政工程和敷设相关管线，", .subject, "应当同步规划、同步审批、同步实施、同步核实、同步验收"⟩
theorem rule_e661935c6fa3_22 (e : Evidence) :
    review check_e661935c6fa3_22 e = .supports ↔ e.scope check_e661935c6fa3_22.lead = .yes ∧
      e.subject check_e661935c6fa3_22.lead = .yes ∧ frameMatches check_e661935c6fa3_22 e = .yes ∧ e.excepted = .no ∧
      found check_e661935c6fa3_22 e true = true ∧ found check_e661935c6fa3_22 e false = false :=
  support_iff check_e661935c6fa3_22 e
example : tests check_e661935c6fa3_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十五条（节选）　城市绿化应当融合森林、旅游、休闲等元素，建设城市绿道、慢道，种植乡土花卉和树种，提高园林树木占比，创造自然与人文景观相融的绿色空间。
主语或事项与履行记录
-/
def check_e661935c6fa3_25 : Rule :=
  ⟨"城市绿化", .subject, "应当融合森林、旅游、休闲等元素，建设城市绿道、慢道，种植乡土花卉和树种，提高园林树木占比，创造自然与人文景观相融的绿色空间"⟩
theorem rule_e661935c6fa3_25 (e : Evidence) :
    review check_e661935c6fa3_25 e = .supports ↔ e.scope check_e661935c6fa3_25.lead = .yes ∧
      e.subject check_e661935c6fa3_25.lead = .yes ∧ frameMatches check_e661935c6fa3_25 e = .yes ∧ e.excepted = .no ∧
      found check_e661935c6fa3_25 e true = true ∧ found check_e661935c6fa3_25 e false = false :=
  support_iff check_e661935c6fa3_25 e
example : tests check_e661935c6fa3_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第十二条（节选）　各民族同胞应当手足相亲、守望相助，共同维护民族团结、国家统一。
主语或事项与履行记录
-/
def check_4fdea2e1b9e2_12 : Rule :=
  ⟨"各民族同胞", .subject, "应当手足相亲、守望相助，共同维护民族团结、国家统一"⟩
theorem rule_4fdea2e1b9e2_12 (e : Evidence) :
    review check_4fdea2e1b9e2_12 e = .supports ↔ e.scope check_4fdea2e1b9e2_12.lead = .yes ∧
      e.subject check_4fdea2e1b9e2_12.lead = .yes ∧ frameMatches check_4fdea2e1b9e2_12 e = .yes ∧ e.excepted = .no ∧
      found check_4fdea2e1b9e2_12 e true = true ∧ found check_4fdea2e1b9e2_12 e false = false :=
  support_iff check_4fdea2e1b9e2_12 e
example : tests check_4fdea2e1b9e2_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
