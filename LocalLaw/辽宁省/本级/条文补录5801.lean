import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十一条（节选）　省、市、县人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件存在本条例第十条所列情形的，可以向本级人民代表大会常务委员会书面提出审查要求。
书面可选程序核对
-/
def check_21c4442da8a2_11 : Rule :=
  ⟨"省、市、县人民政府、监察委员会、人民法院、人民检察院认为本级人民代表大会常务委员会接受备案的规范性文件存在本条例第十条所列情形的，可以向本级人民代表大会常务委员会", true, .submit, "审查要求", false⟩
theorem rule_21c4442da8a2_11 (e : Evidence) :
    review check_21c4442da8a2_11 e = .met ↔ complete check_21c4442da8a2_11 e :=
  review_iff check_21c4442da8a2_11 e
example : tests check_21c4442da8a2_11 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十四条（节选）　省和设区的市的人民代表大会常务委员会组成人员五人以上联名，县级人民代表大会常务委员会组成人员三人以上联名，可以向常务委员会书面提出对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案。
书面可选程序核对
-/
def check_2f9819b82902_54 : Rule :=
  ⟨"省和设区的市的人民代表大会常务委员会组成人员五人以上联名，县级人民代表大会常务委员会组成人员三人以上联名，可以向常务委员会", true, .submit, "对本级人民政府及其部门和监察委员会、人民法院、人民检察院的质询案", false⟩
theorem rule_2f9819b82902_54 (e : Evidence) :
    review check_2f9819b82902_54 e = .met ↔ complete check_2f9819b82902_54 e :=
  review_iff check_2f9819b82902_54 e
example : tests check_2f9819b82902_54 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第五条（节选）　对于乡级的人民代表大会代表，原选区三十人以上联名，可以向县级的人民代表大会常务委员会书面提出罢免要求。
书面可选程序核对
-/
def check_9fd599223f74_5 : Rule :=
  ⟨"对于乡级的人民代表大会代表，原选区三十人以上联名，可以向县级的人民代表大会常务委员会", true, .submit, "罢免要求", false⟩
theorem rule_9fd599223f74_5 (e : Evidence) :
    review check_9fd599223f74_5 e = .met ↔ complete check_9fd599223f74_5 e :=
  review_iff check_9fd599223f74_5 e
example : tests check_9fd599223f74_5 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
