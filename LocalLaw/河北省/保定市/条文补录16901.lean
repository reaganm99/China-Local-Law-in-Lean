import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第十二条（节选）　热线不予受理下列事项：（一）依法已经通过或者应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的事项和已经进入信访渠道办理的事项；（二）涉及国家秘密、商业秘密、个人隐私的事项；
按共同前提逐项核对前两项归属
-/
def check_4ef4e43f5313_12 : Rule :=
  ⟨"热线不予受理下列事项", .member, "依法已经通过或者应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的事项和已经进入信访渠道办理的事项", "涉及国家秘密、商业秘密、个人隐私的事项"⟩
theorem rule_4ef4e43f5313_12 (e : Evidence) (i : Position) :
    review check_4ef4e43f5313_12 e i = .listed ↔
    e.applies check_4ef4e43f5313_12 i (words check_4ef4e43f5313_12 i) = .yes ∧
    e.fact check_4ef4e43f5313_12 i (words check_4ef4e43f5313_12 i) = .yes :=
  positive_iff check_4ef4e43f5313_12 e i
example : tests check_4ef4e43f5313_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
