import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十二条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规施行后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_b1817d99a17d_52 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规施行后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_b1817d99a17d_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b1817d99a17d_52 s xs = hit check_b1817d99a17d_52.mode ↔
      s = .yes ∧ xs.length = count check_b1817d99a17d_52 ∧ witness check_b1817d99a17d_52.mode ∈ xs :=
  hit_iff check_b1817d99a17d_52 s xs
example : tests check_b1817d99a17d_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十四条（节选）　申请办理河道采砂许可，应当向有许可权的市、县（区）人民政府水行政主管部门提出河道采砂申请，并提交下列材料：（一）河道采砂申请书；（二）申请人基本情况，包括营业执照、采砂船舶（机具）和采砂技术人员基本情况以及相关证书等；（三）开采方案，包括开采作业方式、开采期限、开采范围、开采总量，砂石堆放地点、弃料处理方案，河道清理、修复方案，以及必要附图等；（四）规范开采的承诺书；（五）法律法规规定的其他资料。
逐项履行和适用性核对
-/
def check_0bb8b763f17f_14 : Rule :=
  ⟨"申请办理河道采砂许可，应当向有许可权的市、县（区）人民政府水行政主管部门提出河道采砂申请，并提交下列材料：", .joint, "河道采砂申请书", "申请人基本情况，包括营业执照、采砂船舶（机具）和采砂技术人员基本情况以及相关证书等", ["开采方案，包括开采作业方式、开采期限、开采范围、开采总量，砂石堆放地点、弃料处理方案，河道清理、修复方案，以及必要附图等",
   "规范开采的承诺书",
   "法律法规规定的其他资料"]⟩
theorem rule_0bb8b763f17f_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0bb8b763f17f_14 s xs = hit check_0bb8b763f17f_14.mode ↔
      s = .yes ∧ xs.length = count check_0bb8b763f17f_14 ∧ witness check_0bb8b763f17f_14.mode ∈ xs :=
  hit_iff check_0bb8b763f17f_14 s xs
example : tests check_0bb8b763f17f_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
