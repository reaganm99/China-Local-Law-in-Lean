import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十九条（节选）　市、县（市、区）市场监督管理部门履行食品安全监督管理职责时，有权采取下列措施：（一）现场检查食品加工制作场所；（二）抽样检验加工制作的食品；（三）查验、复制有关合同、票据、账本以及其他有关材料；（四）查封、扣押不符合食品安全标准或者存在安全隐患的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法加工制作或者被污染的工具、设备。
逐项可选行为核对
-/
def check_0cfe4cb3aca7_19 : Rule :=
  ⟨"市、县（市、区）市场监督管理部门履行食品安全监督管理职责时，有权采取下列措施：", .option, "现场检查食品加工制作场所", "抽样检验加工制作的食品", ["查验、复制有关合同、票据、账本以及其他有关材料",
   "查封、扣押不符合食品安全标准或者存在安全隐患的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法加工制作或者被污染的工具、设备"]⟩
theorem rule_0cfe4cb3aca7_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0cfe4cb3aca7_19 s xs = hit check_0cfe4cb3aca7_19.mode ↔
      s = .yes ∧ xs.length = count check_0cfe4cb3aca7_19 ∧ witness check_0cfe4cb3aca7_19.mode ∈ xs :=
  hit_iff check_0cfe4cb3aca7_19 s xs
example : tests check_0cfe4cb3aca7_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
