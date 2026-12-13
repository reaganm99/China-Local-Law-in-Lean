import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十条（节选）　申请从事河道采砂，申请人应当向市、县（区）人民政府水行政主管部门提出申请，并提交下列材料：（一）河道采砂申请；（二）营业执照；（三）采砂设备机具和采砂技术人员基本情况及相关证书；（四）开采作业方式、开采期限、开采范围、开采总量；（五）砂石堆放地点、弃料处理及现场平整、清理方案；（六）规范开采的承诺书。
逐项履行和适用性核对
-/
def check_014df20eb905_20 : Rule :=
  ⟨"申请从事河道采砂，申请人应当向市、县（区）人民政府水行政主管部门提出申请，并提交下列材料：", .joint, "河道采砂申请", "营业执照", ["采砂设备机具和采砂技术人员基本情况及相关证书",
   "开采作业方式、开采期限、开采范围、开采总量",
   "砂石堆放地点、弃料处理及现场平整、清理方案",
   "规范开采的承诺书"]⟩
theorem rule_014df20eb905_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_014df20eb905_20 s xs = hit check_014df20eb905_20.mode ↔
      s = .yes ∧ xs.length = count check_014df20eb905_20 ∧ witness check_014df20eb905_20.mode ∈ xs :=
  hit_iff check_014df20eb905_20 s xs
example : tests check_014df20eb905_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
