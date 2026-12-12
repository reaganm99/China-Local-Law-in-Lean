import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十五条（节选）　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及省人民政府各部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
书面可选程序核对
-/
def check_7e6495edd671_45 : Rule :=
  ⟨"在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会", true, .submit, "对省人民政府及省人民政府各部门、省监察委员会、省高级人民法院、省人民检察院的质询案", false⟩
theorem rule_7e6495edd671_45 (e : Evidence) :
    review check_7e6495edd671_45 e = .met ↔ complete check_7e6495edd671_45 e :=
  review_iff check_7e6495edd671_45 e
example : tests check_7e6495edd671_45 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .unused, .pending, .outside, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第七条（节选）　从事气候资源探测活动，应当将从事探测活动的主体、探测范围、探测种类以及所使用的仪器、遵循的探测方法标准书面告知所在地气象主管机构。
书面办理要求核对
-/
def check_3fdf289c8f88_7 : Rule :=
  ⟨"从事气候资源探测活动，应当将从事探测活动的主体、探测范围、探测种类以及所使用的仪器、遵循的探测方法标准", false, .inform, "所在地气象主管机构", false⟩
theorem rule_3fdf289c8f88_7 (e : Evidence) :
    review check_3fdf289c8f88_7 e = .met ↔ complete check_3fdf289c8f88_7 e :=
  review_iff check_3fdf289c8f88_7 e
example : tests check_3fdf289c8f88_7 =
    [.met, .missing, .pending, .formMismatch, .pending, .met, .met, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
