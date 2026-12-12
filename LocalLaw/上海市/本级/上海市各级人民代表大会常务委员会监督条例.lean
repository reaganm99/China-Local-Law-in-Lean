import Std

/- 《上海市各级人民代表大会常务委员会监督条例》
上海市人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
-/

namespace LocalLaw.«上海市».«上海市各级人民代表大会常务委员会监督条例»

/- 原文
第二十二条　人民政府、监察委员会、人民法院或者人民检察院根据有关专门委员会或者常务委员会有关工作机构的意见，对专项工作报告进行修改后，在常务委员会举行会议的十日前送交常务委员会。
常务委员会办事机构应当在常务委员会举行会议的七日前，将专项工作报告发送常务委员会组成人员。
-/

/- 专项工作报告的送交和发送时限。送交常务委员会须至少提前十日，发送给组成人员须至少提前七日。 -/
def reportTimingMet (submissionLead memberLead : Nat) : Bool :=
  decide (10 ≤ submissionLead) && decide (7 ≤ memberLead)

theorem reportTimingAtBothDeadlines : reportTimingMet 10 7 = true := by decide

example : reportTimingMet 12 8 = true := by decide
example : reportTimingMet 9 7 = false := by decide
example : reportTimingMet 10 6 = false := by decide

/- 原文
第五十条　常务委员会对依法向其报送备案的规范性文件，经审查，认为有下列不适当的情形之一的，应当予以撤销：
（一）超越法定权限，限制或者剥夺公民、法人和其他组织的合法权利，或者增加公民、法人和其他组织的义务的；
（二）同法律、法规规定相抵触的；
（三）有其他不适当的情形，应当予以撤销的。
-/

/- 备案规范性文件的撤销。审查认定越权且侵害合法权利或增加义务、与法律法规抵触，或者有其他应撤销情形时，应当撤销。 -/
def filedDocumentRequiresRevocation (exceedsAuthority impairsRights addsDuty
    conflictsWithLaw otherGround : Bool) : Bool :=
  (exceedsAuthority && (impairsRights || addsDuty)) || conflictsWithLaw || otherGround

theorem excessOfAuthorityWithAddedDutyRequiresRevocation (impairsRights : Bool) :
    filedDocumentRequiresRevocation true impairsRights true false false = true := by
  cases impairsRights <;> decide

example : filedDocumentRequiresRevocation false false false true false = true := by decide
example : filedDocumentRequiresRevocation true false false false false = false := by decide

end LocalLaw.«上海市».«上海市各级人民代表大会常务委员会监督条例»
