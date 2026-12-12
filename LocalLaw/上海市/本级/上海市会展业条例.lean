import Std

/- 《上海市会展业条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-03-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
-/

namespace LocalLaw.«上海市».«上海市会展业条例»

/- 原文
第三十三条　举办单位应当以自己的名义发布招展信息，并与会展活动备案信息相符，不得发布虚假或者引人误解的信息。
会展活动的名称、场所、时间、面积等发生变更的，举办单位应当提前变更备案信息，及时告知参展单位，并向社会公告。
-/

/- 会展活动发生变更后的举办单位义务。提前变更备案信息、及时告知参展单位及向社会公告三项均须满足。 -/
def changeDutiesMet (changed filingUpdatedInAdvance exhibitorsNotifiedPromptly publicNotice : Bool) : Bool :=
  !changed || (filingUpdatedInAdvance && exhibitorsNotifiedPromptly && publicNotice)

theorem changeWithoutPublicNoticeFails (filingUpdatedInAdvance exhibitorsNotifiedPromptly : Bool) :
    changeDutiesMet true filingUpdatedInAdvance exhibitorsNotifiedPromptly false = false := by
  simp [changeDutiesMet]

example : changeDutiesMet true true true true = true := by decide
example : changeDutiesMet true true false true = false := by decide

end LocalLaw.«上海市».«上海市会展业条例»
