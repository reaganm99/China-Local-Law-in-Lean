import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十四条（节选）　申请列入陶瓷文化资源名录应当按照下列程序：（一）陶瓷文化资源所有人、管理人或者使用人向陶瓷文化资源所在地县级人民政府文化旅游主管部门提出书面申请；（二）县级人民政府文化旅游主管部门初步审查后，报市人民政府文化旅游主管部门审查；（三）市人民政府文化旅游主管部门组织专家委员会对拟列入名录的陶瓷文化资源进行评审；（四）通过专家委员会评审的陶瓷文化资源，由市人民政府文化旅游主管部门公示二十日，符合条件的，报市人民政府核准，列入名录并公布。
逐项履行和适用性核对
-/
def check_1b8a3df69929_14 : Rule :=
  ⟨"申请列入陶瓷文化资源名录应当按照下列程序：", .joint, "陶瓷文化资源所有人、管理人或者使用人向陶瓷文化资源所在地县级人民政府文化旅游主管部门提出书面申请", "县级人民政府文化旅游主管部门初步审查后，报市人民政府文化旅游主管部门审查", ["市人民政府文化旅游主管部门组织专家委员会对拟列入名录的陶瓷文化资源进行评审",
   "通过专家委员会评审的陶瓷文化资源，由市人民政府文化旅游主管部门公示二十日，符合条件的，报市人民政府核准，列入名录并公布"]⟩
theorem rule_1b8a3df69929_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1b8a3df69929_14 s xs = hit check_1b8a3df69929_14.mode ↔
      s = .yes ∧ xs.length = count check_1b8a3df69929_14 ∧ witness check_1b8a3df69929_14.mode ∈ xs :=
  hit_iff check_1b8a3df69929_14 s xs
example : tests check_1b8a3df69929_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
