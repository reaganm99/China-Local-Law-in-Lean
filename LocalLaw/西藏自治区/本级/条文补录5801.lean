import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十六条（节选）　自治区、设区的市人民代表大会的代表，可以向选举他的人民代表大会常务委员会书面提出辞职；
书面可选程序核对
-/
def check_758e72528b0c_56 : Rule :=
  ⟨"自治区、设区的市人民代表大会的代表，可以向选举他的人民代表大会常务委员会", true, .submit, "辞职", false⟩
theorem rule_758e72528b0c_56 (e : Evidence) :
    review check_758e72528b0c_56 e = .met ↔ complete check_758e72528b0c_56 e :=
  review_iff check_758e72528b0c_56 e
example : tests check_758e72528b0c_56 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第二十四条（节选）　本级人民政府应当按照规定期限向本级人民代表大会常务委员会书面报告处理情况。
书面办理要求核对
-/
def check_fff913ea8e78_24 : Rule :=
  ⟨"本级人民政府应当按照规定期限向本级人民代表大会常务委员会", false, .report, "处理情况", false⟩
theorem rule_fff913ea8e78_24 (e : Evidence) :
    review check_fff913ea8e78_24 e = .met ↔ complete check_fff913ea8e78_24 e :=
  review_iff check_fff913ea8e78_24 e
example : tests check_fff913ea8e78_24 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
