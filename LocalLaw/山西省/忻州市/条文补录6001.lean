import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第二十条（节选）　观光旅游团和旅游者应当在规定路线上进行活动，不得破坏草甸。
同案履行及禁止核对
-/
def check_a749ce24d6e2_20 : Rule :=
  ⟨"观光旅游团和旅游者应当", "在规定路线上进行活动", "不得", "破坏草甸", .mustNot⟩
theorem rule_a749ce24d6e2_20 (e : Evidence) :
    review check_a749ce24d6e2_20 e = .met ↔ complete check_a749ce24d6e2_20 e :=
  met_iff check_a749ce24d6e2_20 e
example : tests check_a749ce24d6e2_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本市行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_d7404f1a78c8_8 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本市行政区域社会主义精神文明建设", .must⟩
theorem rule_d7404f1a78c8_8 (e : Evidence) :
    review check_d7404f1a78c8_8 e = .met ↔ complete check_d7404f1a78c8_8 e :=
  met_iff check_d7404f1a78c8_8 e
example : tests check_d7404f1a78c8_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第二十一条（节选）　杂粮实行质量检验制度，市、县（市、区）人民政府有关部门应当规范杂粮生产、收购、储存、加工、运输、销售、进出口等环节的检验、记录、出证、索证活动，建立健全杂粮质量追溯体系。
并列行动分别核对
-/
def check_b000d7eace51_21 : Rule :=
  ⟨"杂粮实行质量检验制度，市、县（市、区）人民政府有关部门应当", "规范杂粮生产、收购、储存、加工、运输、销售、进出口等环节的检验、记录、出证、索证活动", "", "建立健全杂粮质量追溯体系", .must⟩
theorem rule_b000d7eace51_21 (e : Evidence) :
    review check_b000d7eace51_21 e = .met ↔ complete check_b000d7eace51_21 e :=
  met_iff check_b000d7eace51_21 e
example : tests check_b000d7eace51_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
