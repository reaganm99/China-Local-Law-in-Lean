import Std

/- 《石家庄市制定地方性法规条例》
石家庄市人民代表大会 · 索引公布日 2024-09-30，施行日 2024-09-30
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市制定地方性法规条例»

/- 原文
第二十二条　法规案与本市其他有效法规相关规定不一致的，应当予以说明并提出处理意见，必要时应当同时提出修改或者废止其他法规相关规定的议案。
-/

/- 法规案与现行法规不一致的处理。与本市其他有效法规相关规定不一致时，须说明并提出处理意见，必要时同时提出修改或废止议案。 -/
def conflictHandlingDuties (inconsistent amendmentOrRepealNecessary : Bool) :
    Bool × Bool × Bool :=
  (inconsistent, inconsistent, inconsistent && amendmentOrRepealNecessary)

theorem necessaryConflictHandlingRequiresAllThree :
    conflictHandlingDuties true true = (true, true, true) := by rfl

example : conflictHandlingDuties true false = (true, true, false) := by decide
example : conflictHandlingDuties false true = (false, false, false) := by decide

/- 原文
第五十九条　常务委员会公告及其颁布的地方性法规，应当自颁布之日起十五日之内，在石家庄市人民代表大会常务委员会公报和石家庄市人大网站以及《石家庄日报》上全文刊载，并视需要召开新闻发布会，介绍地方性法规的出台背景、立法过程和内容特点等情况。
石家庄市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
-/

/- 地方性法规全文刊载。公告及法规全文须在颁布后十五日内分别刊载于常委会公报、市人大网站和石家庄日报，未刊载用 none 表示。 -/
def timelyFullPublication (daysAfterPromulgation : Option Nat) : Bool :=
  match daysAfterPromulgation with
  | some days => decide (days ≤ 15)
  | none => false

def allRequiredChannelsTimely (bulletin website newspaper : Option Nat) : Bool :=
  timelyFullPublication bulletin && timelyFullPublication website &&
    timelyFullPublication newspaper

theorem timelyPublicationRequiresAllChannels (bulletin website newspaper : Option Nat)
    (timely : allRequiredChannelsTimely bulletin website newspaper = true) :
    bulletin.isSome = true ∧ website.isSome = true ∧ newspaper.isSome = true := by
  cases bulletin <;> cases website <;> cases newspaper <;>
    simp_all [allRequiredChannelsTimely, timelyFullPublication]

example : allRequiredChannelsTimely (some 15) (some 12) (some 9) = true := by decide
example : allRequiredChannelsTimely (some 15) (some 16) (some 9) = false := by decide
example : allRequiredChannelsTimely (some 15) (some 15) none = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市制定地方性法规条例»
