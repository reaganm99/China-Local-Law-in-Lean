import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十五条（节选）　居家社区养老服务主要包括下列内容：（一）日间照料、短期托养、餐饮配送、保洁助浴、上门理发、辅助出行、代购代缴、家电维修、管道疏通等；（二）健康管理、体检保健、康复护理、家庭病床、用药指导、家庭照护、辅具适配、安宁疗护等；
按共同前提逐项核对前两项归属
-/
def check_7ba8c41acfe3_15 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .member, "日间照料、短期托养、餐饮配送、保洁助浴、上门理发、辅助出行、代购代缴、家电维修、管道疏通等", "健康管理、体检保健、康复护理、家庭病床、用药指导、家庭照护、辅具适配、安宁疗护等"⟩
theorem rule_7ba8c41acfe3_15 (e : Evidence) (i : Position) :
    review check_7ba8c41acfe3_15 e i = .listed ↔
    e.applies check_7ba8c41acfe3_15 i (words check_7ba8c41acfe3_15 i) = .yes ∧
    e.fact check_7ba8c41acfe3_15 i (words check_7ba8c41acfe3_15 i) = .yes :=
  positive_iff check_7ba8c41acfe3_15 e i
example : tests check_7ba8c41acfe3_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
