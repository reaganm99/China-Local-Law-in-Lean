import Std

/- 《哈密市历史文化遗产保护条例》
哈密市人民代表大会常务委员会 · 索引公布日 2025-08-13，施行日 2025-08-13
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市历史文化遗产保护条例»

/- 原文
第三条　历史文化遗产保护工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展、加强管理的方针，实行政府主导、统筹规划、社会参与，正确处理经济建设、社会发展和历史文化遗产保护的关系。
-/

/- 保护工作实施原则。政府主导、统筹规划、社会参与并列。 -/
def implementsProtectionPrinciples (governmentLed planned publicParticipation : Bool) : Bool :=
  governmentLed && planned && publicParticipation

theorem missingPublicParticipation (governmentLed planned : Bool) :
    implementsProtectionPrinciples governmentLed planned false = false := by
  cases governmentLed <;> cases planned <;> decide

example : implementsProtectionPrinciples true true true = true := by decide
example : implementsProtectionPrinciples true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市历史文化遗产保护条例»
