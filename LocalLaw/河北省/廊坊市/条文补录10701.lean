import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，遵循属地管理、分级负责，源头治理、防治结合，政府主导、公众参与的原则。
主语或事项与履行记录
-/
def check_e3cf3aa6b199_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，遵循属地管理、分级负责，源头治理、防治结合，政府主导、公众参与的原则"⟩
theorem rule_e3cf3aa6b199_3 (e : Evidence) :
    review check_e3cf3aa6b199_3 e = .supports ↔ e.scope check_e3cf3aa6b199_3.lead = .yes ∧
      e.subject check_e3cf3aa6b199_3.lead = .yes ∧ frameMatches check_e3cf3aa6b199_3 e = .yes ∧ e.excepted = .no ∧
      found check_e3cf3aa6b199_3 e true = true ∧ found check_e3cf3aa6b199_3 e false = false :=
  support_iff check_e3cf3aa6b199_3 e
example : tests check_e3cf3aa6b199_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第三条（节选）　国土绿化工作应当贯彻习近平生态文明思想，坚持生态优先、绿色发展，以人为本、因地制宜，科学规划、合理选址，保护耕地、城乡统筹，政府组织、社会参与的原则。
主语或事项与履行记录
-/
def check_ed712c418b8c_3 : Rule :=
  ⟨"国土绿化工作", .subject, "应当贯彻习近平生态文明思想，坚持生态优先、绿色发展，以人为本、因地制宜，科学规划、合理选址，保护耕地、城乡统筹，政府组织、社会参与的原则"⟩
theorem rule_ed712c418b8c_3 (e : Evidence) :
    review check_ed712c418b8c_3 e = .supports ↔ e.scope check_ed712c418b8c_3.lead = .yes ∧
      e.subject check_ed712c418b8c_3.lead = .yes ∧ frameMatches check_ed712c418b8c_3 e = .yes ∧ e.excepted = .no ∧
      found check_ed712c418b8c_3 e true = true ∧ found check_ed712c418b8c_3 e false = false :=
  support_iff check_ed712c418b8c_3 e
example : tests check_ed712c418b8c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文节选
第十九条（节选）　市、县级人民政府及其发展改革、财政、自然资源和规划、住房城乡建设等部门，根据教育均衡发展的要求，按照教育设施专项规划和国土空间详细规划，应当对教育设施建设年度安排优先给予支持。
主语或事项与履行记录
-/
def check_e347f538f52d_19 : Rule :=
  ⟨"市、县级人民政府及其发展改革、财政、自然资源和规划、住房城乡建设等部门，根据教育均衡发展的要求，按照教育设施专项规划和国土空间详细规划，", .subject, "应当对教育设施建设年度安排优先给予支持"⟩
theorem rule_e347f538f52d_19 (e : Evidence) :
    review check_e347f538f52d_19 e = .supports ↔ e.scope check_e347f538f52d_19.lead = .yes ∧
      e.subject check_e347f538f52d_19.lead = .yes ∧ frameMatches check_e347f538f52d_19 e = .yes ∧ e.excepted = .no ∧
      found check_e347f538f52d_19 e true = true ∧ found check_e347f538f52d_19 e false = false :=
  support_iff check_e347f538f52d_19 e
example : tests check_e347f538f52d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
