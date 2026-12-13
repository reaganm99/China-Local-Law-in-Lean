import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第十六条（节选）　农贸市场开办者应当与场内经营者签订书面合同，
与字限定与同案行为核对
-/
def check_b3ff1089132b_16 : Rule :=
  ⟨"农贸市场开办者", false, .withParty, "场内经营者", "签订", "书面合同"⟩
theorem rule_b3ff1089132b_16 (e : Evidence) :
    review check_b3ff1089132b_16 e = .matched ↔ confirmed check_b3ff1089132b_16 e :=
  matched_iff check_b3ff1089132b_16 e
example : tests check_b3ff1089132b_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第九条（节选）　宜春明月山管委会应当在宜春明月山景区内设置界碑、界桩、路标、导览图、安全警示、文明旅游等标志，
在字限定与同案行为核对
-/
def check_18a097ee3813_9 : Rule :=
  ⟨"宜春明月山管委会", false, .setting, "宜春明月山景区内", "设置", "界碑、界桩、路标、导览图、安全警示、文明旅游等标志"⟩
theorem rule_18a097ee3813_9 (e : Evidence) :
    review check_18a097ee3813_9 e = .matched ↔ confirmed check_18a097ee3813_9 e :=
  matched_iff check_18a097ee3813_9 e
example : tests check_18a097ee3813_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第三十二条（节选）　宜春明月山管委会应当与萍乡武功山管委会、安福武功山管委会通过协调机制，
与字限定与同案行为核对
-/
def check_18a097ee3813_32 : Rule :=
  ⟨"宜春明月山管委会", false, .withParty, "萍乡武功山管委会、安福武功山管委会通过", "协调", "机制"⟩
theorem rule_18a097ee3813_32 (e : Evidence) :
    review check_18a097ee3813_32 e = .matched ↔ confirmed check_18a097ee3813_32 e :=
  matched_iff check_18a097ee3813_32 e
example : tests check_18a097ee3813_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
