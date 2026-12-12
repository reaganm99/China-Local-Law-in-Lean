import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三十六条（节选）　老年人患病住院期间，其子女或者其他依法负有赡养、扶养义务的人员所在单位应当支持护理照料，保障一定的护理时间。
并列行动分别核对
-/
def check_0e62bd00764a_36 : Rule :=
  ⟨"老年人患病住院期间，其子女或者其他依法负有赡养、扶养义务的人员所在单位应当", "支持护理照料", "", "保障一定的护理时间", .must⟩
theorem rule_0e62bd00764a_36 (e : Evidence) :
    review check_0e62bd00764a_36 e = .met ↔ complete check_0e62bd00764a_36 e :=
  met_iff check_0e62bd00764a_36 e
example : tests check_0e62bd00764a_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第十四条（节选）　河道周边新建、改扩建工程，必须同时配套建设污水排放设施，并统一接入污水管网。
同案两步履行核对
-/
def check_c0f3b68a7826_14 : Rule :=
  ⟨"河道周边新建、改扩建工程，必须", "同时配套建设污水排放设施", "并", "统一接入污水管网", .must⟩
theorem rule_c0f3b68a7826_14 (e : Evidence) :
    review check_c0f3b68a7826_14 e = .met ↔ complete check_c0f3b68a7826_14 e :=
  met_iff check_c0f3b68a7826_14 e
example : tests check_c0f3b68a7826_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第十六条（节选）　保护区内新建、改建、扩建建筑物、构筑物或者设施应当依法审批，并保持民族传统建筑风貌和村落格局。
同案两步履行核对
-/
def check_a29d372d04ca_16 : Rule :=
  ⟨"保护区内新建、改建、扩建建筑物、构筑物或者设施应当", "依法审批", "并", "保持民族传统建筑风貌和村落格局", .must⟩
theorem rule_a29d372d04ca_16 (e : Evidence) :
    review check_a29d372d04ca_16 e = .met ↔ complete check_a29d372d04ca_16 e :=
  met_iff check_a29d372d04ca_16 e
example : tests check_a29d372d04ca_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第十一条（节选）　同一个物业管理区域内的业主，应当在物业所在地乡（镇）人民政府、街道办事处的指导下设立业主大会，并选举产生业主委员会。
同案两步履行核对
-/
def check_445492ab2ce7_11 : Rule :=
  ⟨"同一个物业管理区域内的业主，应当", "在物业所在地乡（镇）人民政府、街道办事处的指导下设立业主大会", "并", "选举产生业主委员会", .must⟩
theorem rule_445492ab2ce7_11 (e : Evidence) :
    review check_445492ab2ce7_11 e = .met ↔ complete check_445492ab2ce7_11 e :=
  met_iff check_445492ab2ce7_11 e
example : tests check_445492ab2ce7_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
