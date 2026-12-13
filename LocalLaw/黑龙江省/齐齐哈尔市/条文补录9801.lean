import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第二十条（节选）　已竣工尚未出售或者尚未交付的物业，物业费由建设单位承担。
办理事项与权限核对
-/
def check_03e880ae9453_20 : Rule :=
  ⟨"已竣工尚未出售或者尚未交付的物业，物业费", "建设单位", none, "承担", false⟩
theorem rule_03e880ae9453_20 (e : Evidence) :
    review check_03e880ae9453_20 e = seen check_03e880ae9453_20 ↔
    e.scope check_03e880ae9453_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_03e880ae9453_20.principal = .yes ∧ e.competent check_03e880ae9453_20.principal check_03e880ae9453_20.act = .yes ∧
    partnerStatus check_03e880ae9453_20 e = .yes ∧ e.recorded check_03e880ae9453_20.act = .yes :=
  seen_iff check_03e880ae9453_20 e
example : tests check_03e880ae9453_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第十六条（节选）　开具进户通知单之前发生的房屋热费由建设单位缴纳。
办理事项与权限核对
-/
def check_8f69590cdc44_16 : Rule :=
  ⟨"开具进户通知单之前发生的房屋热费", "建设单位", none, "缴纳", false⟩
theorem rule_8f69590cdc44_16 (e : Evidence) :
    review check_8f69590cdc44_16 e = seen check_8f69590cdc44_16 ↔
    e.scope check_8f69590cdc44_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8f69590cdc44_16.principal = .yes ∧ e.competent check_8f69590cdc44_16.principal check_8f69590cdc44_16.act = .yes ∧
    partnerStatus check_8f69590cdc44_16 e = .yes ∧ e.recorded check_8f69590cdc44_16.act = .yes :=
  seen_iff check_8f69590cdc44_16 e
example : tests check_8f69590cdc44_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第二十条（节选）　自建排水设施接入公共排水设施或者其他自建排水设施的具体规定，由市城镇排水与污水处理行政主管部门制定并公布。
办理事项与权限核对
-/
def check_e7ff7a4e0033_20 : Rule :=
  ⟨"自建排水设施接入公共排水设施或者其他自建排水设施的具体规定，", "市城镇排水与污水处理行政主管部门", none, "制定并公布", false⟩
theorem rule_e7ff7a4e0033_20 (e : Evidence) :
    review check_e7ff7a4e0033_20 e = seen check_e7ff7a4e0033_20 ↔
    e.scope check_e7ff7a4e0033_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e7ff7a4e0033_20.principal = .yes ∧ e.competent check_e7ff7a4e0033_20.principal check_e7ff7a4e0033_20.act = .yes ∧
    partnerStatus check_e7ff7a4e0033_20 e = .yes ∧ e.recorded check_e7ff7a4e0033_20.act = .yes :=
  seen_iff check_e7ff7a4e0033_20 e
example : tests check_e7ff7a4e0033_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
