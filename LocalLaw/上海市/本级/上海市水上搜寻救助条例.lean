import Std

/- 《上海市水上搜寻救助条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
-/

namespace LocalLaw.«上海市».«上海市水上搜寻救助条例»

/- 原文
第十八条　市、区人民政府及有关部门确因水上搜救需要，可以依法征用单位和个人的财产。被征用的财产在使用完毕或者水上搜救结束后，应当及时返还。财产被征用或者征用后毁损、灭失的，应当给予补偿。
-/

/- 被征用财产的返还时点。被征用的财产在使用完毕或者水上搜救结束后，应当及时返还。 -/
def promptReturnDue (requisitioned useComplete rescueEnded : Bool) : Bool :=
  requisitioned && (useComplete || rescueEnded)

theorem completedUseTriggersReturn (rescueEnded : Bool) :
    promptReturnDue true true rescueEnded = true := rfl

example : promptReturnDue true false true = true := rfl
example : promptReturnDue true false false = false := rfl
example : promptReturnDue false true true = false := rfl

end LocalLaw.«上海市».«上海市水上搜寻救助条例»
