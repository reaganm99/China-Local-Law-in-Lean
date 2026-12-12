import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十条（节选）　不列入会议议程的议案，主席团交有关的专门委员会审议的，有关的专门委员会应当于市人民代表大会下次会议召开前审议完毕，并向常务委员会提出关于议案审议结果的报告；
同案两步履行核对
-/
def check_7867c84ff0fc_30 : Rule :=
  ⟨"不列入会议议程的议案，主席团交有关的专门委员会审议的，有关的专门委员会应当", "于市人民代表大会下次会议召开前审议完毕", "并", "向常务委员会提出关于议案审议结果的报告", .must⟩
theorem rule_7867c84ff0fc_30 (e : Evidence) :
    review check_7867c84ff0fc_30 e = .met ↔ complete check_7867c84ff0fc_30 e :=
  met_iff check_7867c84ff0fc_30 e
example : tests check_7867c84ff0fc_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十二条（节选）　运输施工渣土、砂石料、灰浆、建筑垃圾等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定的时间和路线行驶。
同案两步履行核对
-/
def check_d3d6930a6fa9_22 : Rule :=
  ⟨"运输施工渣土、砂石料、灰浆、建筑垃圾等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定的时间和路线行驶", .must⟩
theorem rule_d3d6930a6fa9_22 (e : Evidence) :
    review check_d3d6930a6fa9_22 e = .met ↔ complete check_d3d6930a6fa9_22 e :=
  met_iff check_d3d6930a6fa9_22 e
example : tests check_d3d6930a6fa9_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第八条（节选）　市场主体在办理适用信用承诺制的行政许可事项时作出的书面承诺，其履行情况应当记入信用记录，并作为事中事后监督管理的重要依据。
同案两步履行核对
-/
def check_7d8aeb5944ad_8 : Rule :=
  ⟨"市场主体在办理适用信用承诺制的行政许可事项时作出的书面承诺，其履行情况应当", "记入信用记录", "并", "作为事中事后监督管理的重要依据", .must⟩
theorem rule_7d8aeb5944ad_8 (e : Evidence) :
    review check_7d8aeb5944ad_8 e = .met ↔ complete check_7d8aeb5944ad_8 e :=
  met_iff check_7d8aeb5944ad_8 e
example : tests check_7d8aeb5944ad_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
