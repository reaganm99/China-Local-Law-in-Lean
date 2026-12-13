import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第三十三条（节选）　城市供水企业的工作人员因抄表、检查、检测、维修、更换用水设施等目的，需要进入用户住所和用户配合时，应当出示有效工作证件，
参照事件与行动次序核对
-/
def check_59caad0b5898_33 : Rule :=
  ⟨"城市供水企业的工作人员因抄表、检查、检测、维修、更换用水设施等目的，需要进入用户住所和用户配合", .during, .duty, "出示有效工作证件"⟩
theorem rule_59caad0b5898_33 (e : Evidence) :
    review check_59caad0b5898_33 e = present check_59caad0b5898_33.mode ↔ matched check_59caad0b5898_33 e :=
  present_iff check_59caad0b5898_33 e
example : tests check_59caad0b5898_33 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
