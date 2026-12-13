import Std

/- 《泸州市红色资源保护传承条例》
泸州市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-12-03
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市红色资源保护传承条例»

/- 原文
第三十二条　机关、学校、社区、乡村、企业、单位等根据实际情况，在每年“七一”前后集中开展红色主题活动，在清明节、国庆节、烈士纪念日等时间节点，运用红色资源组织开展主题活动或者纪念活动。
-/

/- 相关主体运用红色资源组织主题和纪念活动的时间安排。根据实际情况在七一前后集中开展红色主题活动，并在清明节等时间节点运用红色资源组织主题或纪念活动。 -/
inductive RedActivityTime where
  | aroundJulyFirst | otherCommemorativeDate | otherDate
  deriving DecidableEq

def redActivityFulfillsArrangement (time : RedActivityTime)
    (concentratedRedTheme usesRedResources themeOrCommemoration : Bool) : Bool :=
  match time with
  | .aroundJulyFirst => concentratedRedTheme
  | .otherCommemorativeDate => usesRedResources && themeOrCommemoration
  | .otherDate => false

theorem julyCommemorationDoesNotMeetThemeArrangement (usesResources : Bool) :
    redActivityFulfillsArrangement .aroundJulyFirst false usesResources true = false := rfl

example : redActivityFulfillsArrangement .otherCommemorativeDate false true true = true := rfl
example : redActivityFulfillsArrangement .otherCommemorativeDate false false true = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市红色资源保护传承条例»
