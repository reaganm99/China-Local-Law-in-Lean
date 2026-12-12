import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十七条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其部门和省监察委员会、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_b244498400a5_37 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对省人民政府及其部门和省监察委员会、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_b244498400a5_37 (e : Evidence) :
    review check_b244498400a5_37 e = .met ↔ complete check_b244498400a5_37 e :=
  review_iff check_b244498400a5_37 e
example : tests check_b244498400a5_37 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十五条（节选）　人民代表大会代表十人以上联名，可以就与预算有关的问题书面提出对本级人民政府及其所属部门的质询案。
书面可选程序核对
-/
def check_591612901918_15 : Rule :=
  ⟨"人民代表大会代表十人以上联名，可以就与预算有关的问题", true, .submit, "对本级人民政府及其所属部门的质询案", false⟩
theorem rule_591612901918_15 (e : Evidence) :
    review check_591612901918_15 e = .met ↔ complete check_591612901918_15 e :=
  review_iff check_591612901918_15 e
example : tests check_591612901918_15 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
