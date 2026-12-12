import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第二十七条（节选）　因科学研究、教学需要零星采集标本、提取镜湖湖底沉积物，应当在采集活动开始前将采集时间、种类、数量等情况书面告知景区管理机构。
书面办理要求核对
-/
def check_d16a7ba4c34c_27 : Rule :=
  ⟨"因科学研究、教学需要零星采集标本、提取镜湖湖底沉积物，应当在采集活动开始前将采集时间、种类、数量等情况", false, .inform, "景区管理机构", false⟩
theorem rule_d16a7ba4c34c_27 (e : Evidence) :
    review check_d16a7ba4c34c_27 e = .met ↔ complete check_d16a7ba4c34c_27 e :=
  review_iff check_d16a7ba4c34c_27 e
example : tests check_d16a7ba4c34c_27 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
