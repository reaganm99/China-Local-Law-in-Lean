import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第九条（节选）　市、县人民政府城市管理主管部门应当会同自然资源和规划、住房城乡建设、公安机关交通管理等部门，编制停车设施专项规划，经本级人民政府批准后实施。
明确要求的主语或事项与履行记录
-/
def check_59751a7ced43_9 : Rule :=
  ⟨"市、县人民政府城市管理主管部门", .subject, "应当会同自然资源和规划、住房城乡建设、公安机关交通管理等部门，编制停车设施专项规划，经本级人民政府批准后实施"⟩
theorem rule_59751a7ced43_9 (e : Evidence) :
    review check_59751a7ced43_9 e = .supports ↔ e.scope check_59751a7ced43_9.lead = .yes ∧
      e.subject check_59751a7ced43_9.lead = .yes ∧ frameMatches check_59751a7ced43_9 e = .yes ∧ e.excepted = .no ∧
      found check_59751a7ced43_9 e true = true ∧ found check_59751a7ced43_9 e false = false :=
  support_iff check_59751a7ced43_9 e
example : tests check_59751a7ced43_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十条（节选）　市、县人民政府自然资源和规划部门应当会同城市管理主管部门、公安机关交通管理部门，按照国家和省有关规定以及停车设施专项规划，结合区域停车需求，制定差别化的建设项目停车位配建标准，并根据经济社会和区域交通发展需求及时调整，经本级人民政府批准后实施。
明确要求的主语或事项与履行记录
-/
def check_59751a7ced43_10 : Rule :=
  ⟨"市、县人民政府自然资源和规划部门", .subject, "应当会同城市管理主管部门、公安机关交通管理部门，按照国家和省有关规定以及停车设施专项规划，结合区域停车需求，制定差别化的建设项目停车位配建标准，并根据经济社会和区域交通发展需求及时调整，经本级人民政府批准后实施"⟩
theorem rule_59751a7ced43_10 (e : Evidence) :
    review check_59751a7ced43_10 e = .supports ↔ e.scope check_59751a7ced43_10.lead = .yes ∧
      e.subject check_59751a7ced43_10.lead = .yes ∧ frameMatches check_59751a7ced43_10 e = .yes ∧ e.excepted = .no ∧
      found check_59751a7ced43_10 e true = true ∧ found check_59751a7ced43_10 e false = false :=
  support_iff check_59751a7ced43_10 e
example : tests check_59751a7ced43_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
