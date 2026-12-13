import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十一条（节选）　城市内的河、湖等水体周围以及铁路、公路两侧应当按照规划和技术规范进行绿化，并符合河道防洪、铁路、公路安全运输等要求;城市高压线下适宜绿化的空地，
明示并列义务同案核对
-/
def check_3b4c1bf9b062_11 : Rule :=
  ⟨"城市内的河、湖等水体周围以及铁路、公路两侧应当", "按照规划和技术规范进行绿化", "符合河道防洪、铁路、公路安全运输等要求;城市高压线下适宜绿化的空地"⟩
theorem rule_3b4c1bf9b062_11 (e : Evidence) :
    review check_3b4c1bf9b062_11 e = .both ↔ e.scope = .yes ∧ e.record check_3b4c1bf9b062_11.first = .yes ∧
    e.record check_3b4c1bf9b062_11.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_3b4c1bf9b062_11 e
example : tests check_3b4c1bf9b062_11 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
