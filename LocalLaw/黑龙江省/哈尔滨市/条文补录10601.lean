import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第二十九条（节选）　需要跨区、县（市）实施人工影响天气作业的，由市气象主管机构统一组织、指挥。
明示前提的承办核对
-/
def check_b2d3751c88c0_29 : Rule :=
  ⟨"需要跨区、县（市）实施人工影响天气作业的", .ifCase, "市气象主管机构统一组织、指挥"⟩
theorem rule_b2d3751c88c0_29 (e : Evidence) :
    review check_b2d3751c88c0_29 e = .recorded ↔ e.scope check_b2d3751c88c0_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b2d3751c88c0_29 e = .yes ∧ e.office check_b2d3751c88c0_29.handling = .yes ∧
      e.action check_b2d3751c88c0_29.handling = .yes :=
  recorded_iff check_b2d3751c88c0_29 e
example : tests check_b2d3751c88c0_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十九条（节选）　土地储备项目需要进行前期开发整理的，由土地储备机构或者其委托承担土地前期开发整理任务的单位持申请书、土地储备项目批准文件向城乡规划主管部门办理建设用地规划许可证。
明示前提的承办核对
-/
def check_74a9f6ad62ef_29 : Rule :=
  ⟨"土地储备项目需要进行前期开发整理的", .ifCase, "土地储备机构或者其委托承担土地前期开发整理任务的单位持申请书、土地储备项目批准文件向城乡规划主管部门办理建设用地规划许可证"⟩
theorem rule_74a9f6ad62ef_29 (e : Evidence) :
    review check_74a9f6ad62ef_29 e = .recorded ↔ e.scope check_74a9f6ad62ef_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_74a9f6ad62ef_29 e = .yes ∧ e.office check_74a9f6ad62ef_29.handling = .yes ∧
      e.action check_74a9f6ad62ef_29.handling = .yes :=
  recorded_iff check_74a9f6ad62ef_29 e
example : tests check_74a9f6ad62ef_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十四条（节选）　（五）单位专用供水管道及其附属设施，由产权单位负责。
明列事项的承办核对
-/
def check_5631913bfe46_14 : Rule :=
  ⟨"（五）单位专用供水管道及其附属设施", .matter, "产权单位负责"⟩
theorem rule_5631913bfe46_14 (e : Evidence) :
    review check_5631913bfe46_14 e = .recorded ↔ e.scope check_5631913bfe46_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5631913bfe46_14 e = .yes ∧ e.office check_5631913bfe46_14.handling = .yes ∧
      e.action check_5631913bfe46_14.handling = .yes :=
  recorded_iff check_5631913bfe46_14 e
example : tests check_5631913bfe46_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第三十三条（节选）　保护管理责任不清或者有争议的城市绿地和树木，由市、县（市）城市绿化主管部门确定责任单位。
明列事项的承办核对
-/
def check_89070957948b_33 : Rule :=
  ⟨"保护管理责任不清或者有争议的城市绿地和树木", .matter, "市、县（市）城市绿化主管部门确定责任单位"⟩
theorem rule_89070957948b_33 (e : Evidence) :
    review check_89070957948b_33 e = .recorded ↔ e.scope check_89070957948b_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_89070957948b_33 e = .yes ∧ e.office check_89070957948b_33.handling = .yes ∧
      e.action check_89070957948b_33.handling = .yes :=
  recorded_iff check_89070957948b_33 e
example : tests check_89070957948b_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第五十四条（节选）　本条例施行前已经取得车辆经营权的巡游车个体经营者，自本条例施行后，由市、县（市）交通运输部门向其颁发客运经营许可证件。
所列节点之后的承办核对
-/
def check_cde91cab2cd8_54 : Rule :=
  ⟨"本条例施行前已经取得车辆经营权的巡游车个体经营者，自本条例施行后", .later, "市、县（市）交通运输部门向其颁发客运经营许可证件"⟩
theorem rule_cde91cab2cd8_54 (e : Evidence) :
    review check_cde91cab2cd8_54 e = .recorded ↔ e.scope check_cde91cab2cd8_54.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cde91cab2cd8_54 e = .yes ∧ e.office check_cde91cab2cd8_54.handling = .yes ∧
      e.action check_cde91cab2cd8_54.handling = .yes :=
  recorded_iff check_cde91cab2cd8_54 e
example : tests check_cde91cab2cd8_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第六条（节选）　建立文明行为促进工作联席会议制度，由市、区县（市）精神文明建设指导委员会办事机构定期召集联席会议，研究、拟订文明行为促进相关政策，协调、解决重大问题。
明列事项的承办核对
-/
def check_0f638236db51_6 : Rule :=
  ⟨"建立文明行为促进工作联席会议制度", .matter, "市、区县（市）精神文明建设指导委员会办事机构定期召集联席会议，研究、拟订文明行为促进相关政策，协调、解决重大问题"⟩
theorem rule_0f638236db51_6 (e : Evidence) :
    review check_0f638236db51_6 e = .recorded ↔ e.scope check_0f638236db51_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0f638236db51_6 e = .yes ∧ e.office check_0f638236db51_6.handling = .yes ∧
      e.action check_0f638236db51_6.handling = .yes :=
  recorded_iff check_0f638236db51_6 e
example : tests check_0f638236db51_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
