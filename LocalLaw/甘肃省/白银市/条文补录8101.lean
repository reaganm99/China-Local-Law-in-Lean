import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十七条（节选）　在法规草案起草过程中，提案人应当对各方面的不同意见进行充分协商，
对字限定与同案行为核对
-/
def check_e4ca6d605263_17 : Rule :=
  ⟨"在法规草案起草过程中，提案人", false, .regarding, "各方面的不同意见", "进行", "充分协商"⟩
theorem rule_e4ca6d605263_17 (e : Evidence) :
    review check_e4ca6d605263_17 e = .matched ↔ confirmed check_e4ca6d605263_17 e :=
  matched_iff check_e4ca6d605263_17 e
example : tests check_e4ca6d605263_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十七条（节选）　市、县（区）卫生健康主管部门应当对本辖区内爱国卫生工作进行检查，
对字限定与同案行为核对
-/
def check_e01d2490cd33_27 : Rule :=
  ⟨"市、县（区）卫生健康主管部门", false, .regarding, "本辖区内爱国卫生工作", "进行", "检查"⟩
theorem rule_e01d2490cd33_27 (e : Evidence) :
    review check_e01d2490cd33_27 e = .matched ↔ confirmed check_e01d2490cd33_27 e :=
  matched_iff check_e01d2490cd33_27 e
example : tests check_e01d2490cd33_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
