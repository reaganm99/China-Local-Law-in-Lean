import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第六条（节选）　市和县、区人民政府以及各风景区管理机构、乡镇人民政府、街道办事处应当完善旅游垃圾分类投放、收集等基础设施，改进旅游垃圾投放、收集等公共服务。
并列行动分别核对
-/
def check_258bd5866c6b_6 : Rule :=
  ⟨"市和县、区人民政府以及各风景区管理机构、乡镇人民政府、街道办事处应当", "完善旅游垃圾分类投放、收集等基础设施", "", "改进旅游垃圾投放、收集等公共服务", .must⟩
theorem rule_258bd5866c6b_6 (e : Evidence) :
    review check_258bd5866c6b_6 e = .met ↔ complete check_258bd5866c6b_6 e :=
  met_iff check_258bd5866c6b_6 e
example : tests check_258bd5866c6b_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
