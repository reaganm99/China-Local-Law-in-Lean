import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第十三条（节选）　代表要求撤回建议、批评和意见，应当以书面形式提出。
书面办理要求核对
-/
def check_94d34cf9a1e6_13 : Rule :=
  ⟨"代表要求撤回建议、批评和意见，应当", false, .submit, "", false⟩
theorem rule_94d34cf9a1e6_13 (e : Evidence) :
    review check_94d34cf9a1e6_13 e = .met ↔ complete check_94d34cf9a1e6_13 e :=
  review_iff check_94d34cf9a1e6_13 e
example : tests check_94d34cf9a1e6_13 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十五条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其所属部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_f38deb8c9401_35 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对省人民政府及其所属部门、省监察委员会、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_f38deb8c9401_35 (e : Evidence) :
    review check_f38deb8c9401_35 e = .met ↔ complete check_f38deb8c9401_35 e :=
  review_iff check_f38deb8c9401_35 e
example : tests check_f38deb8c9401_35 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
