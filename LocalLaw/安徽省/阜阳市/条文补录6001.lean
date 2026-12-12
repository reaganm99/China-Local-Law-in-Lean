import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第十五条（节选）　生活垃圾收集容器应当符合环境卫生设施设置标准的规定，并标示生活垃圾分类标志。
同案两步履行核对
-/
def check_3e9bab3be2d2_15 : Rule :=
  ⟨"生活垃圾收集容器应当", "符合环境卫生设施设置标准的规定", "并", "标示生活垃圾分类标志", .must⟩
theorem rule_3e9bab3be2d2_15 (e : Evidence) :
    review check_3e9bab3be2d2_15 e = .met ↔ complete check_3e9bab3be2d2_15 e :=
  met_iff check_3e9bab3be2d2_15 e
example : tests check_3e9bab3be2d2_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
