import Std

/- 《长春市人民代表大会常务委员会主任会议工作规则》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-04-14
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
-/

namespace LocalLaw.«吉林省».«长春市».«长春市人民代表大会常务委员会主任会议工作规则»

/- 原文
第二条　主任会议由常务委员会主任、副主任和秘书长组成。
-/

/- 主任会议组成人员。主任、副主任和秘书长属于组成人员 -/
inductive MeetingRole where
  | chair | deputyChair | secretaryGeneral | deputySecretaryGeneral | other

def memberByRole : MeetingRole → Bool
  | .chair | .deputyChair | .secretaryGeneral => true
  | .deputySecretaryGeneral | .other => false

theorem deputySecretaryRoleExcluded : memberByRole .deputySecretaryGeneral = false := by decide

example : memberByRole .secretaryGeneral = true := by decide
example : memberByRole .other = false := by decide

/- 原文
第八条　主任会议的议题，由秘书长或者秘书长委托的副秘书长综合主任会议组成人员、专门委员会和常务委员会办事机构、工作机构提请审议决定的事项，提出议题建议，报请主任或者主任委托主持会议的副主任确定。
-/

/- 议题提出与确定权限。议题由秘书长或其委托的副秘书长提出并报主任或受委托主持的副主任确定 -/
def meetingAgendaAuthority (proposedBySecretaryOrDelegate confirmedByChairOrPresidingDelegate : Bool) : Bool :=
  proposedBySecretaryOrDelegate && confirmedByChairOrPresidingDelegate

theorem meetingAgendaAuthorityRequiresConfirmedByChairOrPresidingDelegate (proposedBySecretaryOrDelegate : Bool) : meetingAgendaAuthority proposedBySecretaryOrDelegate false = false := by
  cases proposedBySecretaryOrDelegate <;> decide

example : meetingAgendaAuthority true true = true := by decide
example : meetingAgendaAuthority true false = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市人民代表大会常务委员会主任会议工作规则»
