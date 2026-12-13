import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十一条（节选）　书面申请确有困难的，可以口头申请，
条件与行为同案核对
-/
def check_dd8c7fba045f_41 : Rule :=
  ⟨"书面申请确有困难", .condition, .option, "口头申请"⟩
theorem rule_dd8c7fba045f_41 (e : Evidence) :
    review check_dd8c7fba045f_41 e = present check_dd8c7fba045f_41.mode ↔ matched check_dd8c7fba045f_41 e :=
  present_iff check_dd8c7fba045f_41 e
example : tests check_dd8c7fba045f_41 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十四条（节选）　生产经营单位的从业人员每天工作前，应当进行本岗位安全生产检查，
参照事件与行动次序核对
-/
def check_003a0d56f5bc_24 : Rule :=
  ⟨"生产经营单位的从业人员每天工作", .before, .duty, "进行本岗位安全生产检查"⟩
theorem rule_003a0d56f5bc_24 (e : Evidence) :
    review check_003a0d56f5bc_24 e = present check_003a0d56f5bc_24.mode ↔ matched check_003a0d56f5bc_24 e :=
  present_iff check_003a0d56f5bc_24 e
example : tests check_003a0d56f5bc_24 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement
