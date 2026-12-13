import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十四条（节选）　（四）非居民用户总阀门后（含总阀门）的专用供水设施，由产权单位负责。
明列事项的承办核对
-/
def check_1245f874bc44_14 : Rule :=
  ⟨"（四）非居民用户总阀门后（含总阀门）的专用供水设施", .matter, "产权单位负责"⟩
theorem rule_1245f874bc44_14 (e : Evidence) :
    review check_1245f874bc44_14 e = .recorded ↔ e.scope check_1245f874bc44_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1245f874bc44_14 e = .yes ∧ e.office check_1245f874bc44_14.handling = .yes ∧
      e.action check_1245f874bc44_14.handling = .yes :=
  recorded_iff check_1245f874bc44_14 e
example : tests check_1245f874bc44_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十四条（节选）　（三）自建排水设施与公共排水设施连接点，由公共排水设施维护管理单位负责。
明列事项的承办核对
-/
def check_e7ff7a4e0033_14 : Rule :=
  ⟨"（三）自建排水设施与公共排水设施连接点", .matter, "公共排水设施维护管理单位负责"⟩
theorem rule_e7ff7a4e0033_14 (e : Evidence) :
    review check_e7ff7a4e0033_14 e = .recorded ↔ e.scope check_e7ff7a4e0033_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e7ff7a4e0033_14 e = .yes ∧ e.office check_e7ff7a4e0033_14.handling = .yes ∧
      e.action check_e7ff7a4e0033_14.handling = .yes :=
  recorded_iff check_e7ff7a4e0033_14 e
example : tests check_e7ff7a4e0033_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十四条（节选）　（三）市辖区内权限内的取水，由市水行政主管部门审批发放取水许可证并报省水行政主管部门备案。
明列事项的承办核对
-/
def check_a63113e4cea6_14 : Rule :=
  ⟨"（三）市辖区内权限内的取水", .matter, "市水行政主管部门审批发放取水许可证并报省水行政主管部门备案"⟩
theorem rule_a63113e4cea6_14 (e : Evidence) :
    review check_a63113e4cea6_14 e = .recorded ↔ e.scope check_a63113e4cea6_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a63113e4cea6_14 e = .yes ∧ e.office check_a63113e4cea6_14.handling = .yes ∧
      e.action check_a63113e4cea6_14.handling = .yes :=
  recorded_iff check_a63113e4cea6_14 e
example : tests check_a63113e4cea6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
