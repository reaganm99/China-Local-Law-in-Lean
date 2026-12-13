import Std

/- 《安阳市文明行为促进条例》
安阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市文明行为促进条例»

/- 原文
第十七条　公民应当文明使用网络，自觉遵守下列规定：
（一）不编造、发布和传播违反法律、法规，危害国家安全，破坏社会稳定等信息；
（二）不信谣不传谣，不编造、发布和传播虚假、低俗、暴力、淫秽信息；
（三）不以发帖、跟帖、评论等方式侮辱、诽谤他人。
-/

/- 公民文明使用网络的禁止行为。禁止编造、发布或传播条文列举的信息，禁止信谣传谣，以及使用发帖、跟帖或评论等方式侮辱、诽谤他人。 -/
def prohibitedOnlineConduct
    (handlesListedInformation believesOrSpreadsRumors insultsOrDefames : Bool) : Bool :=
  handlesListedInformation || believesOrSpreadsRumors || insultsOrDefames

theorem onlineInsultOrDefamationIsProhibited
    (handlesListedInformation believesOrSpreadsRumors : Bool) :
    prohibitedOnlineConduct handlesListedInformation believesOrSpreadsRumors true = true := by
  cases handlesListedInformation <;> cases believesOrSpreadsRumors <;> rfl

example : prohibitedOnlineConduct false false true = true := rfl
example : prohibitedOnlineConduct false false false = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市文明行为促进条例»
