import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十五条（节选）　建立奶站的单位或者个人应当向县级以上畜牧行政管理部门提交书面申请；
向字限定与同案行为核对
-/
def check_0256bb63654b_25 : Rule :=
  ⟨"建立奶站的单位或者个人", false, .toward, "县级以上畜牧行政管理部门", "提交", "书面申请"⟩
theorem rule_0256bb63654b_25 (e : Evidence) :
    review check_0256bb63654b_25 e = .matched ↔ confirmed check_0256bb63654b_25 e :=
  matched_iff check_0256bb63654b_25 e
example : tests check_0256bb63654b_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第三十九条（节选）　道路旅客运输站（场）经营者应当对进站（场）车辆实行统一调度和管理，
对字限定与同案行为核对
-/
def check_12453068b92d_39 : Rule :=
  ⟨"道路旅客运输站（场）经营者", false, .regarding, "进站（场）车辆", "实行", "统一调度和管理"⟩
theorem rule_12453068b92d_39 (e : Evidence) :
    review check_12453068b92d_39 e = .matched ↔ confirmed check_12453068b92d_39 e :=
  matched_iff check_12453068b92d_39 e
example : tests check_12453068b92d_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
