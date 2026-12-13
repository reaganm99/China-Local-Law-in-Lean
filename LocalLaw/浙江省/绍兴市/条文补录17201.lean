import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第十九条（节选）　市人民政府应当整合养老服务、户籍、医疗、社会保险、社会救助等资源，建立全市统一的智慧养老综合服务平台，定期公布政府提供的基本养老服务项目、居家养老服务中心名录等信息，为老年人提供政策咨询、信息查询、服务呼叫、健康管理、应急救援、辅助出行、远程照护、居家安全监测等服务，并依托平台做好居家养老服务质量监督评价工作。
明确要求的主语或事项与履行记录
-/
def check_289913d1a614_19 : Rule :=
  ⟨"市人民政府", .subject, "应当整合养老服务、户籍、医疗、社会保险、社会救助等资源，建立全市统一的智慧养老综合服务平台，定期公布政府提供的基本养老服务项目、居家养老服务中心名录等信息，为老年人提供政策咨询、信息查询、服务呼叫、健康管理、应急救援、辅助出行、远程照护、居家安全监测等服务，并依托平台做好居家养老服务质量监督评价工作"⟩
theorem rule_289913d1a614_19 (e : Evidence) :
    review check_289913d1a614_19 e = .supports ↔ e.scope check_289913d1a614_19.lead = .yes ∧
      e.subject check_289913d1a614_19.lead = .yes ∧ frameMatches check_289913d1a614_19 e = .yes ∧ e.excepted = .no ∧
      found check_289913d1a614_19 e true = true ∧ found check_289913d1a614_19 e false = false :=
  support_iff check_289913d1a614_19 e
set_option maxRecDepth 4096 in
example : tests check_289913d1a614_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
