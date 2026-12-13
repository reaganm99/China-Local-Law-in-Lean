import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第六条（节选）　有关重大事项的报告，由市人大常委会主任会议、市人民政府、市中级人民法院、市人民检察院或者市人民代表大会专门委员会提出。
明列事项的承办核对
-/
def check_a3f05af6d4be_6 : Rule :=
  ⟨"有关重大事项的报告", .matter, "市人大常委会主任会议、市人民政府、市中级人民法院、市人民检察院或者市人民代表大会专门委员会提出"⟩
theorem rule_a3f05af6d4be_6 (e : Evidence) :
    review check_a3f05af6d4be_6 e = .recorded ↔ e.scope check_a3f05af6d4be_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a3f05af6d4be_6 e = .yes ∧ e.office check_a3f05af6d4be_6.handling = .yes ∧
      e.action check_a3f05af6d4be_6.handling = .yes :=
  recorded_iff check_a3f05af6d4be_6 e
example : tests check_a3f05af6d4be_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三十八条（节选）　因建筑结构、供水设施和用水条件等限制性因素不宜分别装表计量的，由供水企业与用户协商确定各类用水比例后分别计量。
明示前提的承办核对
-/
def check_1483ca679844_38 : Rule :=
  ⟨"因建筑结构、供水设施和用水条件等限制性因素不宜分别装表计量的", .ifCase, "供水企业与用户协商确定各类用水比例后分别计量"⟩
theorem rule_1483ca679844_38 (e : Evidence) :
    review check_1483ca679844_38 e = .recorded ↔ e.scope check_1483ca679844_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1483ca679844_38 e = .yes ∧ e.office check_1483ca679844_38.handling = .yes ∧
      e.action check_1483ca679844_38.handling = .yes :=
  recorded_iff check_1483ca679844_38 e
example : tests check_1483ca679844_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十五条（节选）　行政执法机关及其工作人员执行本条例成绩突出的，由该行政执法机关的本级人民政府给予表彰、奖励。
明示前提的承办核对
-/
def check_b08768e9fe3f_25 : Rule :=
  ⟨"行政执法机关及其工作人员执行本条例成绩突出的", .ifCase, "该行政执法机关的本级人民政府给予表彰、奖励"⟩
theorem rule_b08768e9fe3f_25 (e : Evidence) :
    review check_b08768e9fe3f_25 e = .recorded ↔ e.scope check_b08768e9fe3f_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b08768e9fe3f_25 e = .yes ∧ e.office check_b08768e9fe3f_25.handling = .yes ∧
      e.action check_b08768e9fe3f_25.handling = .yes :=
  recorded_iff check_b08768e9fe3f_25 e
example : tests check_b08768e9fe3f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
