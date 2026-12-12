import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《佳木斯市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284
原文节选
第十四条（节选）　湿地管理机构依法履行监督检查职责，有关单位和个人应当予以配合，不得拒绝、阻碍。
同案履行及禁止核对
-/
def check_238ce48a37bd_14 : Rule :=
  ⟨"湿地管理机构依法履行监督检查职责，有关单位和个人应当", "予以配合", "不得", "拒绝、阻碍", .mustNot⟩
theorem rule_238ce48a37bd_14 (e : Evidence) :
    review check_238ce48a37bd_14 e = .met ↔ complete check_238ce48a37bd_14 e :=
  met_iff check_238ce48a37bd_14 e
example : tests check_238ce48a37bd_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第十七条（节选）　电梯存在严重事故隐患，不采取更新、改造、修理难以消除隐患且相关方对经费筹集、整改方案等达不成一致的，电梯所在地的县（市、区）人民政府应当组织物业管理部门、使用管理单位、业主共同商议，确定电梯更新、改造、重大修理方案和费用筹集方案。
并列行动分别核对
-/
def check_f9bdb0fbea7b_17 : Rule :=
  ⟨"电梯存在严重事故隐患，不采取更新、改造、修理难以消除隐患且相关方对经费筹集、整改方案等达不成一致的，电梯所在地的县（市、区）人民政府应当", "组织物业管理部门、使用管理单位、业主共同商议", "", "确定电梯更新、改造、重大修理方案和费用筹集方案", .must⟩
theorem rule_f9bdb0fbea7b_17 (e : Evidence) :
    review check_f9bdb0fbea7b_17 e = .met ↔ complete check_f9bdb0fbea7b_17 e :=
  met_iff check_f9bdb0fbea7b_17 e
example : tests check_f9bdb0fbea7b_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
