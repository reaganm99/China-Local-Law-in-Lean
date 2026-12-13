import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第四十一条（节选）　列入名录的州级、县级传统村落，有下列情形之一的，州、县（市）人民政府住房和城乡建设主管部门报同级人民政府审定后退出州级、县级传统村落名录，并向社会公示：（一）因受到自然灾害造成严重破坏且无法补救的；（二）因保护管理不力，导致历史环境要素、整体风貌和传统格局遭到破坏，历史文化保护价值丧失、明显退化的；（三）因重大基础设施建设需要整村搬迁的；（四）其他经审定认为应予退出的情形。
择一事由和适用性核对
-/
def check_2523b0ec3d4b_41 : Rule :=
  ⟨"列入名录的州级、县级传统村落，有下列情形之一的，州、县（市）人民政府住房和城乡建设主管部门报同级人民政府审定后退出州级、县级传统村落名录，并向社会公示：", .trigger, "因受到自然灾害造成严重破坏且无法补救的", "因保护管理不力，导致历史环境要素、整体风貌和传统格局遭到破坏，历史文化保护价值丧失、明显退化的", ["因重大基础设施建设需要整村搬迁的",
   "其他经审定认为应予退出的情形"]⟩
theorem rule_2523b0ec3d4b_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2523b0ec3d4b_41 s xs = hit check_2523b0ec3d4b_41.mode ↔
      s = .yes ∧ xs.length = count check_2523b0ec3d4b_41 ∧ witness check_2523b0ec3d4b_41.mode ∈ xs :=
  hit_iff check_2523b0ec3d4b_41 s xs
example : tests check_2523b0ec3d4b_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
