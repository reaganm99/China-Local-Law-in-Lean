import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第十一条（节选）　养犬人应当携犬只到畜牧兽医部门确定的免疫点实施狂犬病等免疫接种，并取得免疫证明。
同案两步履行核对
-/
def check_9dc1ad2a1490_11 : Rule :=
  ⟨"养犬人应当", "携犬只到畜牧兽医部门确定的免疫点实施狂犬病等免疫接种", "并", "取得免疫证明", .must⟩
theorem rule_9dc1ad2a1490_11 (e : Evidence) :
    review check_9dc1ad2a1490_11 e = .met ↔ complete check_9dc1ad2a1490_11 e :=
  met_iff check_9dc1ad2a1490_11 e
example : tests check_9dc1ad2a1490_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_ff67299ea24b_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本行政区域社会主义精神文明建设", .must⟩
theorem rule_ff67299ea24b_7 (e : Evidence) :
    review check_ff67299ea24b_7 e = .met ↔ complete check_ff67299ea24b_7 e :=
  met_iff check_ff67299ea24b_7 e
example : tests check_ff67299ea24b_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十二条（节选）　城市道路照明设施应当按照规定的时间开启和关闭，并根据季节和天气因素及时调整。
同案两步履行核对
-/
def check_d4a65dce4aa6_22 : Rule :=
  ⟨"城市道路照明设施应当", "按照规定的时间开启和关闭", "并", "根据季节和天气因素及时调整", .must⟩
theorem rule_d4a65dce4aa6_22 (e : Evidence) :
    review check_d4a65dce4aa6_22 e = .met ↔ complete check_d4a65dce4aa6_22 e :=
  met_iff check_d4a65dce4aa6_22 e
example : tests check_d4a65dce4aa6_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第六条（节选）　自媒体从业人员在报道见义勇为人员及其先进事迹时应当做到客观、向上，不得通过造谣、传谣、煽动社会群体对立等手段吸引流量。
同案履行及禁止核对
-/
def check_510a1c28f8af_6 : Rule :=
  ⟨"自媒体从业人员在报道见义勇为人员及其先进事迹时应当", "做到客观、向上", "不得", "通过造谣、传谣、煽动社会群体对立等手段吸引流量", .mustNot⟩
theorem rule_510a1c28f8af_6 (e : Evidence) :
    review check_510a1c28f8af_6 e = .met ↔ complete check_510a1c28f8af_6 e :=
  met_iff check_510a1c28f8af_6 e
example : tests check_510a1c28f8af_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
