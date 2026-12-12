import Std

/- 《宁夏回族自治区基本农田保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2000-11-17，施行日 2001-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区基本农田保护条例»

/- 原文
第十八条　基本农田保护区划定后，县级以上人民政府应当与下一级人民政府签订基本农田保护责任书；乡（镇）人民政府应当与农村集体经济组织或者村民委员会签订基本农田保护责任书。
基本农田保护责任书应当包括下列内容：
（一）基本农田的范围、面积；
（二）基本农田的地力等级；
（三）保护措施；
（四）当事人的权利与义务；
（五）奖励与处罚。
基本农田保护责任书的式样由自治区人民政府统一规定。
-/

/- 第二款。基本农田保护责任书应包括范围和面积、地力等级、保护措施、当事人权利义务及奖励处罚。 -/
def responsibilityBookComplete (scope area grade measures rights duties rewards penalties : Bool) :
    Bool :=
  scope && (area && (grade && (measures && (rights && (duties && (rewards && penalties))))))

theorem responsibilityBookRequiresPenalty (scope area grade measures rights duties rewards : Bool) :
    responsibilityBookComplete scope area grade measures rights duties rewards false = false := by
  simp [responsibilityBookComplete]

example : responsibilityBookComplete true true true true true true true true = true := by decide
example : responsibilityBookComplete true false true true true true true true = false := by decide

/- 原文
第三十八条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。

-/

/- 第二句。当事人逾期不申请复议、不提起诉讼且不履行行政处罚决定时，由作出处罚决定的机关申请人民法院强制执行。 -/
def enforcementApplicationRequired (deadlineElapsed reviewRequested lawsuitFiled complied : Bool) :
    Bool :=
  deadlineElapsed && (!reviewRequested && (!lawsuitFiled && !complied))

theorem lawsuitPreventsEnforcementTrigger (elapsed review complied : Bool) :
    enforcementApplicationRequired elapsed review true complied = false := by
  simp [enforcementApplicationRequired]

example : enforcementApplicationRequired true false false false = true := by decide
example : enforcementApplicationRequired true true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区基本农田保护条例»
