import Std

/- 《哈尔滨市高水平开放促进条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市高水平开放促进条例»

/- 原文
第九条　市人民政府持续巩固和深化友城关系，利用定期会晤等交流活动，进一步加强与国际友城在文化、体育、经贸等领域的友好往来与务实合作，实现更高水平互利共赢。
-/

/- 国际友城交流职责。市人民政府通过定期会晤等交流活动深化关系，在文化、体育、经贸等领域加强合作。 -/
inductive Field where
  | culture | sports | economyAndTrade | other
  deriving DecidableEq

def governmentCooperation (internationalFriendshipCity exchangeActivity : Bool) (field : Field) : Bool :=
  internationalFriendshipCity && exchangeActivity &&
    decide (field ∈ [Field.culture, .sports, .economyAndTrade])

theorem regularMeetingsCoverListedCooperationFields (field : Field)
    (listed : field ∈ [Field.culture, .sports, .economyAndTrade]) :
    governmentCooperation true true field = true := by
  simp [governmentCooperation, listed]

example : governmentCooperation true true .sports = true := by decide
example : governmentCooperation false true .sports = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市高水平开放促进条例»
