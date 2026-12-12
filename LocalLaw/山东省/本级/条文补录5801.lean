import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十八条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其有关部门、省监察委员会和省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_0328901fc30f_28 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对省人民政府及其有关部门、省监察委员会和省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_0328901fc30f_28 (e : Evidence) :
    review check_0328901fc30f_28 e = .met ↔ complete check_0328901fc30f_28 e :=
  review_iff check_0328901fc30f_28 e
example : tests check_0328901fc30f_28 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
