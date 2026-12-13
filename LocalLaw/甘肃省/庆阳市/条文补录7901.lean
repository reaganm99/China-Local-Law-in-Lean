import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第二十五条（节选）　瓶装燃气经营者在提供服务时，其送气人员应当遵守以下规定:（一）按照送气服务通知规定的事项以及与用户的约定，在规定时间内将合格气瓶送至用户指定的地点，并向用户提交正式票据；（二）向用户宣传安全用气知识，并根据用户要求，为用户更换气瓶、安装减压阀，进行试漏检查并确认连接安全。
逐项履行和适用性核对
-/
def check_a9765f70e928_25 : Rule :=
  ⟨"瓶装燃气经营者在提供服务时，其送气人员应当遵守以下规定:", .joint, "按照送气服务通知规定的事项以及与用户的约定，在规定时间内将合格气瓶送至用户指定的地点，并向用户提交正式票据", "向用户宣传安全用气知识，并根据用户要求，为用户更换气瓶、安装减压阀，进行试漏检查并确认连接安全", []⟩
theorem rule_a9765f70e928_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a9765f70e928_25 s xs = hit check_a9765f70e928_25.mode ↔
      s = .yes ∧ xs.length = count check_a9765f70e928_25 ∧ witness check_a9765f70e928_25.mode ∈ xs :=
  hit_iff check_a9765f70e928_25 s xs
example : tests check_a9765f70e928_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
