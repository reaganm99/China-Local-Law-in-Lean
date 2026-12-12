import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十四条（节选）　代表要求撤回提出的建议、批评和意见，应当以书面形式提出。
书面办理要求核对
-/
def check_fd90b509d8b8_14 : Rule :=
  ⟨"代表要求撤回提出的建议、批评和意见，应当", false, .submit, "", false⟩
theorem rule_fd90b509d8b8_14 (e : Evidence) :
    review check_fd90b509d8b8_14 e = .met ↔ complete check_fd90b509d8b8_14 e :=
  review_iff check_fd90b509d8b8_14 e
example : tests check_fd90b509d8b8_14 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十二条（节选）　常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其工作部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_ccd1be703674_42 : Rule :=
  ⟨"常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对省人民政府及其工作部门、省监察委员会、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_ccd1be703674_42 (e : Evidence) :
    review check_ccd1be703674_42 e = .met ↔ complete check_ccd1be703674_42 e :=
  review_iff check_ccd1be703674_42 e
example : tests check_ccd1be703674_42 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
