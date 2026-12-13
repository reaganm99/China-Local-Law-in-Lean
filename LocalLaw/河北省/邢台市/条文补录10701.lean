import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十八条（节选）　古树名木保护管理情况，应当纳入领导干部自然资源资产离任审计。
主语或事项与履行记录
-/
def check_5a1d8e80f35b_28 : Rule :=
  ⟨"古树名木保护管理情况，", .subject, "应当纳入领导干部自然资源资产离任审计"⟩
theorem rule_5a1d8e80f35b_28 (e : Evidence) :
    review check_5a1d8e80f35b_28 e = .supports ↔ e.scope check_5a1d8e80f35b_28.lead = .yes ∧
      e.subject check_5a1d8e80f35b_28.lead = .yes ∧ frameMatches check_5a1d8e80f35b_28 e = .yes ∧ e.excepted = .no ∧
      found check_5a1d8e80f35b_28 e true = true ∧ found check_5a1d8e80f35b_28 e false = false :=
  support_iff check_5a1d8e80f35b_28 e
example : tests check_5a1d8e80f35b_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第十二条（节选）　起草法规草案，应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法规的衔接等问题进行调查研究和论证，通过召开座谈会、论证会、听证会、协商会或者向社会公开法规草案等形式征求各方面意见。
主语或事项与履行记录
-/
def check_fa1053320658_12 : Rule :=
  ⟨"起草法规草案，", .subject, "应当就法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法规的衔接等问题进行调查研究和论证，通过召开座谈会、论证会、听证会、协商会或者向社会公开法规草案等形式征求各方面意见"⟩
theorem rule_fa1053320658_12 (e : Evidence) :
    review check_fa1053320658_12 e = .supports ↔ e.scope check_fa1053320658_12.lead = .yes ∧
      e.subject check_fa1053320658_12.lead = .yes ∧ frameMatches check_fa1053320658_12 e = .yes ∧ e.excepted = .no ∧
      found check_fa1053320658_12 e true = true ∧ found check_fa1053320658_12 e false = false :=
  support_iff check_fa1053320658_12 e
example : tests check_fa1053320658_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三条（节选）　本市城市市容和环境卫生工作应当坚持以人民为中心的发展思想，以提升城市精细化管理水平，推进城市治理体系和治理能力现代化为目标，实行统一领导、分区负责、专业人员管理与群众管理相结合的原则，持续打造干净、整洁、有序、安全的城市环境，不断增强人民群众的获得感、幸福感、安全感。
主语或事项与履行记录
-/
def check_b29cbe1416e3_3 : Rule :=
  ⟨"本市城市市容和环境卫生工作", .subject, "应当坚持以人民为中心的发展思想，以提升城市精细化管理水平，推进城市治理体系和治理能力现代化为目标，实行统一领导、分区负责、专业人员管理与群众管理相结合的原则，持续打造干净、整洁、有序、安全的城市环境，不断增强人民群众的获得感、幸福感、安全感"⟩
theorem rule_b29cbe1416e3_3 (e : Evidence) :
    review check_b29cbe1416e3_3 e = .supports ↔ e.scope check_b29cbe1416e3_3.lead = .yes ∧
      e.subject check_b29cbe1416e3_3.lead = .yes ∧ frameMatches check_b29cbe1416e3_3 e = .yes ∧ e.excepted = .no ∧
      found check_b29cbe1416e3_3 e true = true ∧ found check_b29cbe1416e3_3 e false = false :=
  support_iff check_b29cbe1416e3_3 e
set_option maxRecDepth 4096 in
example : tests check_b29cbe1416e3_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十七条（节选）　城市主要街道两侧的建筑物需要与街道设分界的，应当选用绿篱、花坛（池）、草坪或者透景、半透景的围墙、栅栏等作为分界。
前件与履行记录
-/
def check_b29cbe1416e3_17 : Rule :=
  ⟨"城市主要街道两侧的建筑物需要与街道设分界的，", .condition, "应当选用绿篱、花坛（池）、草坪或者透景、半透景的围墙、栅栏等作为分界"⟩
theorem rule_b29cbe1416e3_17 (e : Evidence) :
    review check_b29cbe1416e3_17 e = .supports ↔ e.scope check_b29cbe1416e3_17.lead = .yes ∧
      e.subject check_b29cbe1416e3_17.lead = .yes ∧ frameMatches check_b29cbe1416e3_17 e = .yes ∧ e.excepted = .no ∧
      found check_b29cbe1416e3_17 e true = true ∧ found check_b29cbe1416e3_17 e false = false :=
  support_iff check_b29cbe1416e3_17 e
example : tests check_b29cbe1416e3_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第三十条（节选）　用户应当按照合同约定向供水单位缴纳水费。
主语或事项与履行记录
-/
def check_70730fdfe497_30 : Rule :=
  ⟨"用户", .subject, "应当按照合同约定向供水单位缴纳水费"⟩
theorem rule_70730fdfe497_30 (e : Evidence) :
    review check_70730fdfe497_30 e = .supports ↔ e.scope check_70730fdfe497_30.lead = .yes ∧
      e.subject check_70730fdfe497_30.lead = .yes ∧ frameMatches check_70730fdfe497_30 e = .yes ∧ e.excepted = .no ∧
      found check_70730fdfe497_30 e true = true ∧ found check_70730fdfe497_30 e false = false :=
  support_iff check_70730fdfe497_30 e
example : tests check_70730fdfe497_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第三条（节选）　文明行为促进工作应当坚持中国共产党的全面领导，坚持以人民为中心，遵循法治与德治相结合、倡导与治理相结合、自律与他律相结合的原则，构建党委统一领导、法治有力保障、政府组织实施、部门协调联动、社会广泛参与的工作机制，打造邢台和谐奋进、开放包容、时尚活力、绿色靓丽、宜业宜居的城市形象。
主语或事项与履行记录
-/
def check_21bfd8a7fbb4_3 : Rule :=
  ⟨"文明行为促进工作", .subject, "应当坚持中国共产党的全面领导，坚持以人民为中心，遵循法治与德治相结合、倡导与治理相结合、自律与他律相结合的原则，构建党委统一领导、法治有力保障、政府组织实施、部门协调联动、社会广泛参与的工作机制，打造邢台和谐奋进、开放包容、时尚活力、绿色靓丽、宜业宜居的城市形象"⟩
theorem rule_21bfd8a7fbb4_3 (e : Evidence) :
    review check_21bfd8a7fbb4_3 e = .supports ↔ e.scope check_21bfd8a7fbb4_3.lead = .yes ∧
      e.subject check_21bfd8a7fbb4_3.lead = .yes ∧ frameMatches check_21bfd8a7fbb4_3 e = .yes ∧ e.excepted = .no ∧
      found check_21bfd8a7fbb4_3 e true = true ∧ found check_21bfd8a7fbb4_3 e false = false :=
  support_iff check_21bfd8a7fbb4_3 e
set_option maxRecDepth 4096 in
example : tests check_21bfd8a7fbb4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四条（节选）　社会信用体系建设应当坚持政府推动、社会共建，依法推进、保障权益，信息共享、奖惩结合，应用导向、惠民便企的原则，坚持政务诚信、商务诚信、社会诚信和司法公信等多领域诚信建设共同推进。
主语或事项与履行记录
-/
def check_14e16e130e0d_4 : Rule :=
  ⟨"社会信用体系建设", .subject, "应当坚持政府推动、社会共建，依法推进、保障权益，信息共享、奖惩结合，应用导向、惠民便企的原则，坚持政务诚信、商务诚信、社会诚信和司法公信等多领域诚信建设共同推进"⟩
theorem rule_14e16e130e0d_4 (e : Evidence) :
    review check_14e16e130e0d_4 e = .supports ↔ e.scope check_14e16e130e0d_4.lead = .yes ∧
      e.subject check_14e16e130e0d_4.lead = .yes ∧ frameMatches check_14e16e130e0d_4 e = .yes ∧ e.excepted = .no ∧
      found check_14e16e130e0d_4 e true = true ∧ found check_14e16e130e0d_4 e false = false :=
  support_iff check_14e16e130e0d_4 e
example : tests check_14e16e130e0d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
