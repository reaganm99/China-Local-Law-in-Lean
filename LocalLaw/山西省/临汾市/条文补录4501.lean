import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十一条（节选）　对跨行政区域且适宜整体开发利用的旅游资源进行开发时，由相关县（市、区）人民政府协商编制统一的旅游资源保护和开发专项规划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_02a3183be6c9_11 : Rule := ⟨"对跨行政区域且适宜整体开发利用的旅游资源进行开发时，由相关县（市、区）人民政府协商编制统一的旅游资源保护和开发专项规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_02a3183be6c9_11 (e : Evidence) : review check_02a3183be6c9_11 e = .met ↔ inOrder check_02a3183be6c9_11 e :=
  ordered_iff check_02a3183be6c9_11 e
example : tests check_02a3183be6c9_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
