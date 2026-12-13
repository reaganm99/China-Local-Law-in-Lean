import Std

/- 《龙岩市实施林长制条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市实施林长制条例»

/- 原文
第二十三条　有下列表现之一的单位和个人，按照规定予以表扬奖励：
（一）在国土绿化和生态修复中作出突出贡献的；
（二）在森林防火、林业有害生物防控以及森林资源保护利用工作中成效显著的；
（三）在实施林长制工作中履职尽责、勇于担当、成效突出，经验做法在省级以上部门表彰或者推广的；
（四）在深化林业改革发展中起到引领示范作用，推动林业高质量发展中成绩突出的；
（五）其他应当奖励的情形。
-/

/- 仅第三项表扬奖励事由。履职尽责、勇于担当、成效突出，且经验做法获省级以上部门表彰或推广。 -/
def thirdGround (dutiful responsible effective provincial commended promoted : Bool) : Bool :=
  dutiful && responsible && effective && provincial && (commended || promoted)

theorem qualifies_when_practice_promoted (commended : Bool) :
    thirdGround true true true true commended true = true := by
  cases commended <;> decide

example : thirdGround true true true true false true = true := by decide
example : thirdGround true true true false true true = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市实施林长制条例»
