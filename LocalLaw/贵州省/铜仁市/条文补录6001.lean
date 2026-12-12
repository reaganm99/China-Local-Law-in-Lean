import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第十七条（节选）　传统村落内传统建筑、庭院寨墙、巷道石阶、塔桥亭阁等建（构）筑物的维护修缮，应当遵循修旧如旧的原则，鼓励采用传统建造技术、传统建筑材料进行维护和修缮。
并列行动分别核对
-/
def check_04718a3f0212_17 : Rule :=
  ⟨"传统村落内传统建筑、庭院寨墙、巷道石阶、塔桥亭阁等建（构）筑物的维护修缮，应当", "遵循修旧如旧的原则", "", "鼓励采用传统建造技术、传统建筑材料进行维护和修缮", .must⟩
theorem rule_04718a3f0212_17 (e : Evidence) :
    review check_04718a3f0212_17 e = .met ↔ complete check_04718a3f0212_17 e :=
  met_iff check_04718a3f0212_17 e
example : tests check_04718a3f0212_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第三条（节选）　文明行为促进工作应当遵循法治与德治、规范与倡导、自律与他律相结合的原则，建立党委领导、政府负责、公众参与、协同推进的共建共治共享工作机制。
并列行动分别核对
-/
def check_3a95945bff37_3 : Rule :=
  ⟨"文明行为促进工作应当", "遵循法治与德治、规范与倡导、自律与他律相结合的原则", "", "建立党委领导、政府负责、公众参与、协同推进的共建共治共享工作机制", .must⟩
theorem rule_3a95945bff37_3 (e : Evidence) :
    review check_3a95945bff37_3 e = .met ↔ complete check_3a95945bff37_3 e :=
  met_iff check_3a95945bff37_3 e
example : tests check_3a95945bff37_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第十一条（节选）　县、乡级人民政府编制或者修改涉及梵净山的乡规划、村寨规划、旅游规划和其他专项规划，应当符合梵净山保护规划，并征求梵净山管理机构意见。
同案两步履行核对
-/
def check_8ecb6571db9f_11 : Rule :=
  ⟨"县、乡级人民政府编制或者修改涉及梵净山的乡规划、村寨规划、旅游规划和其他专项规划，应当", "符合梵净山保护规划", "并", "征求梵净山管理机构意见", .must⟩
theorem rule_8ecb6571db9f_11 (e : Evidence) :
    review check_8ecb6571db9f_11 e = .met ↔ complete check_8ecb6571db9f_11 e :=
  met_iff check_8ecb6571db9f_11 e
example : tests check_8ecb6571db9f_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
