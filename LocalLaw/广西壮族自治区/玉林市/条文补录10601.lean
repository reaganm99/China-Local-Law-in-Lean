import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十四条（节选）　常务委员会组成人员在审议法规草案时提出的意见，涉及本市行政管理方面重大问题的，经主任会议决定，由有关的专门委员会在闭会后进行协调。
明列事项的承办核对
-/
def check_ff8c0b74d175_54 : Rule :=
  ⟨"常务委员会组成人员在审议法规草案时提出的意见，涉及本市行政管理方面重大问题的，经主任会议决定", .matter, "有关的专门委员会在闭会后进行协调"⟩
theorem rule_ff8c0b74d175_54 (e : Evidence) :
    review check_ff8c0b74d175_54 e = .recorded ↔ e.scope check_ff8c0b74d175_54.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ff8c0b74d175_54 e = .yes ∧ e.office check_ff8c0b74d175_54.handling = .yes ∧
      e.action check_ff8c0b74d175_54.handling = .yes :=
  recorded_iff check_ff8c0b74d175_54 e
example : tests check_ff8c0b74d175_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第十九条（节选）　绩效责任单位在完成主要经济指标，完成超额指标任务，国家、自治区创先争优等具有加分情形的，由绩效管理工作机构在绩效考评中给予加分。
明示前提的承办核对
-/
def check_9e157b928472_19 : Rule :=
  ⟨"绩效责任单位在完成主要经济指标，完成超额指标任务，国家、自治区创先争优等具有加分情形的", .ifCase, "绩效管理工作机构在绩效考评中给予加分"⟩
theorem rule_9e157b928472_19 (e : Evidence) :
    review check_9e157b928472_19 e = .recorded ↔ e.scope check_9e157b928472_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e157b928472_19 e = .yes ∧ e.office check_9e157b928472_19.handling = .yes ∧
      e.action check_9e157b928472_19.handling = .yes :=
  recorded_iff check_9e157b928472_19 e
example : tests check_9e157b928472_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十三条（节选）　绩效责任单位在事关全局的重点关键工作中取得优异成绩，或在经济社会发展中作出重大贡献的，由绩效管理工作机构按照有关程序报批后给予提高位次或者等次。
明示前提的承办核对
-/
def check_9e157b928472_23 : Rule :=
  ⟨"绩效责任单位在事关全局的重点关键工作中取得优异成绩，或在经济社会发展中作出重大贡献的", .ifCase, "绩效管理工作机构按照有关程序报批后给予提高位次或者等次"⟩
theorem rule_9e157b928472_23 (e : Evidence) :
    review check_9e157b928472_23 e = .recorded ↔ e.scope check_9e157b928472_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9e157b928472_23 e = .yes ∧ e.office check_9e157b928472_23.handling = .yes ∧
      e.action check_9e157b928472_23.handling = .yes :=
  recorded_iff check_9e157b928472_23 e
example : tests check_9e157b928472_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
