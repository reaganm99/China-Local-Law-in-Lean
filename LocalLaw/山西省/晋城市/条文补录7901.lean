import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十条（节选）　电梯生产单位应当对电梯安全性能负责，并遵守下列规定：（一）在电梯投入使用前，为电梯使用单位提供安全使用培训服务；（二）对电梯的安全运行情况进行跟踪调查和了解并如实记录，对存在的问题提出改进建议；（三）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知电梯使用单位，并向市场监督管理部门报告；（四）法律法规、安全技术规范和相关标准等其他规定。
逐项履行和适用性核对
-/
def check_902c95b2f951_10 : Rule :=
  ⟨"电梯生产单位应当对电梯安全性能负责，并遵守下列规定：", .joint, "在电梯投入使用前，为电梯使用单位提供安全使用培训服务", "对电梯的安全运行情况进行跟踪调查和了解并如实记录，对存在的问题提出改进建议", ["因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知电梯使用单位，并向市场监督管理部门报告",
   "法律法规、安全技术规范和相关标准等其他规定"]⟩
theorem rule_902c95b2f951_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_902c95b2f951_10 s xs = hit check_902c95b2f951_10.mode ↔
      s = .yes ∧ xs.length = count check_902c95b2f951_10 ∧ witness check_902c95b2f951_10.mode ∈ xs :=
  hit_iff check_902c95b2f951_10 s xs
example : tests check_902c95b2f951_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
