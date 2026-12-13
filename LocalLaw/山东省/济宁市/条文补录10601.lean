import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十五条（节选）　水质净化工程的建设、运行、维护管理坚持属地管理原则，由各县（市、区）人民政府组建或者指定的责任主体负责。
明列事项的承办核对
-/
def check_037a28b8c8f0_45 : Rule :=
  ⟨"水质净化工程的建设、运行、维护管理坚持属地管理原则", .matter, "各县（市、区）人民政府组建或者指定的责任主体负责"⟩
theorem rule_037a28b8c8f0_45 (e : Evidence) :
    review check_037a28b8c8f0_45 e = .recorded ↔ e.scope check_037a28b8c8f0_45.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_037a28b8c8f0_45 e = .yes ∧ e.office check_037a28b8c8f0_45.handling = .yes ∧
      e.action check_037a28b8c8f0_45.handling = .yes :=
  recorded_iff check_037a28b8c8f0_45 e
example : tests check_037a28b8c8f0_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十四条（节选）　沿河周边湿地公园、采煤塌陷湖区、滞洪区、泉林泉群保护区、坡度大于百分之二十五或者海拔超过一百五十米的山地以及维护生态系统完整性的生态敏感区控制范围，由市、沿河县（市、区）人民政府根据实际划定。
明列事项的承办核对
-/
def check_e4bb4907277a_14 : Rule :=
  ⟨"沿河周边湿地公园、采煤塌陷湖区、滞洪区、泉林泉群保护区、坡度大于百分之二十五或者海拔超过一百五十米的山地以及维护生态系统完整性的生态敏感区控制范围", .matter, "市、沿河县（市、区）人民政府根据实际划定"⟩
theorem rule_e4bb4907277a_14 (e : Evidence) :
    review check_e4bb4907277a_14 e = .recorded ↔ e.scope check_e4bb4907277a_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e4bb4907277a_14 e = .yes ∧ e.office check_e4bb4907277a_14.handling = .yes ∧
      e.action check_e4bb4907277a_14.handling = .yes :=
  recorded_iff check_e4bb4907277a_14 e
example : tests check_e4bb4907277a_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
