import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第二十五条（节选）　自治州、县人民政府应当将不可降解塑料制品污染防治纳入年度环境保护目标考核范围；
将字限定与同案行为核对
-/
def check_91f41f89ee51_25 : Rule :=
  ⟨"自治州、县人民政府", false, .object, "不可降解塑料制品污染防治", "纳入", "年度环境保护目标考核范围"⟩
theorem rule_91f41f89ee51_25 (e : Evidence) :
    review check_91f41f89ee51_25 e = .matched ↔ confirmed check_91f41f89ee51_25 e :=
  matched_iff check_91f41f89ee51_25 e
example : tests check_91f41f89ee51_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十九条（节选）　立法规划和立法计划一般不作调整，确需调整的，有关机关或者组织应当向常务委员会提出报告，
向字限定与同案行为核对
-/
def check_ce90999cf0a1_19 : Rule :=
  ⟨"立法规划和立法计划一般不作调整，确需调整的，有关机关或者组织", false, .toward, "常务委员会", "提出", "报告"⟩
theorem rule_ce90999cf0a1_19 (e : Evidence) :
    review check_ce90999cf0a1_19 e = .matched ↔ confirmed check_ce90999cf0a1_19 e :=
  matched_iff check_ce90999cf0a1_19 e
example : tests check_ce90999cf0a1_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
