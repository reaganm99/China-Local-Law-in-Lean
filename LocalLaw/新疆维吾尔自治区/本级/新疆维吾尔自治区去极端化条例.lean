import Std

/- 《新疆维吾尔自治区去极端化条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-10-09，施行日 2018-10-09
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区去极端化条例»

/- 原文
第三十五条　共青团应当对青少年进行民族宗教政策和有关法律法规的教育，鼓励各族青少年交往交流交融，引导各族青少年抵制极端化、崇尚先进文化、适应现代生活。
-/

/- 共青团面向青少年的政策和法律教育。教育内容涵盖民族宗教政策和有关法律法规。 -/
def youthEducation (policyEducation legalEducation : Bool) : Bool :=
  policyEducation && legalEducation

theorem youthEducationWhenBothTopicsCovered
    (policyEducation legalEducation : Bool)
    (hPolicy : policyEducation = true) (hLaw : legalEducation = true) :
    youthEducation policyEducation legalEducation = true := by
  simp [youthEducation, hPolicy, hLaw]

example : youthEducation true true = true := by decide
example : youthEducation true false = false := by decide

/- 原文
第三十七条　科协应当在全社会普及科学知识、弘扬科学精神、传播科学思想、倡导科学方法、讲好科学故事，引导各族群众崇尚科学、健康、文明的生产生活方式，提高科学认知能力，自觉抵制和反对极端化。
-/

/- 科协面向社会开展科学普及的工作内容。列举科学知识、科学精神、科学思想、科学方法和科学故事五项。 -/
def scienceOutreach (knowledge spirit thought method stories : Bool) : Bool :=
  knowledge && spirit && thought && method && stories

theorem missingMethodLeavesScienceOutreachIncomplete
    (knowledge spirit thought method stories : Bool) (h : method = false) :
    scienceOutreach knowledge spirit thought method stories = false := by
  simp [scienceOutreach, h]

example : scienceOutreach true true true true true = true := by decide
example : scienceOutreach true true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区去极端化条例»
