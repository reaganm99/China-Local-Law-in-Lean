import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第九条（节选）　农贸市场开办者应当与场内经营者签订书面协议，
与字限定与同案行为核对
-/
def check_52ca4ea54e95_9 : Rule :=
  ⟨"农贸市场开办者", false, .withParty, "场内经营者", "签订", "书面协议"⟩
theorem rule_52ca4ea54e95_9 (e : Evidence) :
    review check_52ca4ea54e95_9 e = .matched ↔ confirmed check_52ca4ea54e95_9 e :=
  matched_iff check_52ca4ea54e95_9 e
example : tests check_52ca4ea54e95_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十二条（节选）　供水、供热、供电、供气、邮政、通信、有线电视、公共交通等服务单位，应当在各自经营服务范围内提供公共服务，
在字限定与同案行为核对
-/
def check_3bc1c66bd82d_12 : Rule :=
  ⟨"供水、供热、供电、供气、邮政、通信、有线电视、公共交通等服务单位，", false, .setting, "各自经营服务范围内", "提供", "公共服务"⟩
theorem rule_3bc1c66bd82d_12 (e : Evidence) :
    review check_3bc1c66bd82d_12 e = .matched ↔ confirmed check_3bc1c66bd82d_12 e :=
  matched_iff check_3bc1c66bd82d_12 e
example : tests check_3bc1c66bd82d_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
