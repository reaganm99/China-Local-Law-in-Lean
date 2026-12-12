import Std

/- 《凉山彝族自治州文明行为促进条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州文明行为促进条例»

/- 原文
第十八条　弘扬见义勇为精神，鼓励和支持公民参与与自身能力相适应的见义勇为。按照相关规定表彰和奖励见义勇为人员，保护其合法权益，为其提供法律援助。
因见义勇为受到人身伤害，确有困难需要救助的，应当按照有关规定给予救助。
-/

/- 第二款见义勇为救助。见义勇为导致人身伤害且确有困难需要救助时，按有关规定给予救助 -/
def braveActAid (injuredFromBraveAct needsAidDueToHardship : Bool) : Bool :=
  injuredFromBraveAct && needsAidDueToHardship

theorem aid_requires_injury_from_brave_act (hardship : Bool) :
    braveActAid false hardship = false := rfl

example : braveActAid true true = true := rfl
example : braveActAid true false = false := rfl

/- 原文
第十九条　自治州、县（市）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不履行文明行为促进工作职责或者不听劝阻的情况可以向有关部门投诉、举报。
-/

/- 第二款投诉举报。未履行文明行为促进工作职责或不听劝阻时，可以向有关部门投诉、举报 -/
def mayComplain (failedDuty ignoredDiscouragement : Bool) : Bool :=
  failedDuty || ignoredDiscouragement

theorem duty_failure_suffices_for_complaint (ignoredDiscouragement : Bool) :
    mayComplain true ignoredDiscouragement = true := rfl

example : mayComplain false true = true := rfl
example : mayComplain false false = false := rfl

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州文明行为促进条例»
