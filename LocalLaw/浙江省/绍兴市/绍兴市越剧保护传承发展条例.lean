import Std

/- 《绍兴市越剧保护传承发展条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市越剧保护传承发展条例»

/- 原文
第八条　每年3月27日所在周为越剧宣传周。
-/

/- 年度越剧宣传周。以日历周为输入，把含3月27日的一周指定为宣传周。 -/
def publicityWeek (march27Week candidateWeek : Nat) : Bool :=
  candidateWeek == march27Week

theorem weekAfterMarch27WeekExcluded (march27Week : Nat) :
    publicityWeek march27Week (march27Week + 1) = false := by
  simp [publicityWeek]

example : publicityWeek 13 13 = true := by decide
example : publicityWeek 13 12 = false := by decide

/- 原文
第十条　越剧保护传承对象，包括下列具有历史、文学、美学、艺术价值的越剧传统文化表现形式以及相关的实物、场所：
（一）越剧声腔音乐和曲谱，越剧剧目和剧本，越剧表演艺术，与越剧相关的方言、传统习俗和艺术样式；
（二）与越剧相关的行头、道具、乐器等制作技艺，以及场所设施；
（三）与越剧相关的其他需要保护传承的对象。
-/

/- 越剧保护传承对象。越剧传统文化表现形式、相关实物场所等依条文列项，并纳入价值条件；兜底项另要求确有保护传承需要。 -/
inductive YueOperaObject where
  | traditionalExpression | craftOrVenue | otherRelated

def preservationObject (kind : YueOperaObject) (hasListedValue needsProtection : Bool) : Bool :=
  hasListedValue &&
    match kind with
    | .traditionalExpression | .craftOrVenue => true
    | .otherRelated => needsProtection

theorem residualObjectRequiresProtectionNeed (hasListedValue : Bool) :
    preservationObject .otherRelated hasListedValue false = false := by
  simp [preservationObject]

example : preservationObject .traditionalExpression true false = true := by decide
example : preservationObject .craftOrVenue false true = false := by decide
example : preservationObject .otherRelated true true = true := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市越剧保护传承发展条例»
