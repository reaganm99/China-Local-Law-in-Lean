import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《铜陵市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbac0e1a7f
原文节选
第三十一条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_18a350655311_31 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_18a350655311_31 (e : Evidence) :
    review check_18a350655311_31 e = .matched ↔ confirmed check_18a350655311_31 e :=
  matched_iff check_18a350655311_31 e
example : tests check_18a350655311_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第十九条（节选）　市和县、区人民政府文物行政主管部门应当对工业遗产的外观特征、遗址保存状况和工艺流程等情况进行建档。
对字限定与同案行为核对
-/
def check_6215f8bd69db_19 : Rule :=
  ⟨"市和县、区人民政府文物行政主管部门", false, .regarding, "工业遗产的外观特征、遗址保存状况和工艺流程等情况", "进行", "建档"⟩
theorem rule_6215f8bd69db_19 (e : Evidence) :
    review check_6215f8bd69db_19 e = .matched ↔ confirmed check_6215f8bd69db_19 e :=
  matched_iff check_6215f8bd69db_19 e
example : tests check_6215f8bd69db_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
