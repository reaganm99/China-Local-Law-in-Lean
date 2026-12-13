import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十条（节选）　自然人、法人、非法人组织兴办养老机构应当为老年人提供个性化、多样化服务，
为字限定与同案行为核对
-/
def check_2fd93f15a258_20 : Rule :=
  ⟨"自然人、法人、非法人组织兴办养老机构", false, .forParty, "老年人", "提供", "个性化、多样化服务"⟩
theorem rule_2fd93f15a258_20 (e : Evidence) :
    review check_2fd93f15a258_20 e = .matched ↔ confirmed check_2fd93f15a258_20 e :=
  matched_iff check_2fd93f15a258_20 e
example : tests check_2fd93f15a258_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第二十六条（节选）　处置建筑垃圾的单位，应当向城市管理执法部门提出申请，
向字限定与同案行为核对
-/
def check_4a8c5ce4c918_26 : Rule :=
  ⟨"处置建筑垃圾的单位，", false, .toward, "城市管理执法部门", "提出", "申请"⟩
theorem rule_4a8c5ce4c918_26 (e : Evidence) :
    review check_4a8c5ce4c918_26 e = .matched ↔ confirmed check_4a8c5ce4c918_26 e :=
  matched_iff check_4a8c5ce4c918_26 e
example : tests check_4a8c5ce4c918_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
