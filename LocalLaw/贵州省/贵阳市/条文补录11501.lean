import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十五条（节选）　除法律、行政法规或者国务院规定需要前置许可外，综保区内企业从事生产经营活动，可以在取得营业执照后依法申办相关许可手续。
选择分支的明文例外
-/
def check_61a23c41406f_15 : Rule :=
  ⟨"除法律、行政法规或者国务院规定需要前置许可外，综保区内企业从事生产经营活动，可以在取得营业执照后依法申办相关许可手续。", "综保区内企业从事生产经营活动，可以在取得营业执照后依法申办相关许可手续", "法律、行政法规或者国务院规定需要前置许可", .option⟩
theorem rule_61a23c41406f_15 (e : Evidence) :
    (review check_61a23c41406f_15 e = .setAside ↔ e.generalCase check_61a23c41406f_15.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_61a23c41406f_15.exception = .yes) ∧
    (e.generalCase check_61a23c41406f_15.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_61a23c41406f_15.exception = .no → review check_61a23c41406f_15 e = active check_61a23c41406f_15 e) :=
  ⟨exception_iff check_61a23c41406f_15 e, ordinary check_61a23c41406f_15 e⟩
example : tests check_61a23c41406f_15 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二十三条（节选）　除国家和省人民政府规定的收费外，任何单位不得向高新区内的企业和其他市场主体收取费用。
禁止分支的明文例外
-/
def check_fbb5fd33cf3d_23 : Rule :=
  ⟨"除国家和省人民政府规定的收费外，任何单位不得向高新区内的企业和其他市场主体收取费用。", "任何单位不得向高新区内的企业和其他市场主体收取费用", "国家和省人民政府规定的收费", .ban⟩
theorem rule_fbb5fd33cf3d_23 (e : Evidence) :
    (review check_fbb5fd33cf3d_23 e = .setAside ↔ e.generalCase check_fbb5fd33cf3d_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_fbb5fd33cf3d_23.exception = .yes) ∧
    (e.generalCase check_fbb5fd33cf3d_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_fbb5fd33cf3d_23.exception = .no → review check_fbb5fd33cf3d_23 e = active check_fbb5fd33cf3d_23 e) :=
  ⟨exception_iff check_fbb5fd33cf3d_23 e, ordinary check_fbb5fd33cf3d_23 e⟩
example : tests check_fbb5fd33cf3d_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
