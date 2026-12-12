import Std

/- 《上海市公共卫生应急管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
-/

namespace LocalLaw.«上海市».«上海市公共卫生应急管理条例»

/- 原文
第七十六条　各级人民政府应当通过多元化解矛盾纠纷机制，引导公众通过调解、仲裁等非诉讼途径，化解因公共卫生事件引发的矛盾纠纷。
本市建立公共卫生事件法律服务应急保障机制。鼓励律师、公证、司法鉴定等行业协会组建专业团队，健全快速通道，为公众提供及时、便捷的公共法律服务。因公共卫生事件造成经营或者生活困难、提出法律援助需求的，可以免于经济状况审查，优先受理、快速办理。
-/

/- 第三款法律援助经济状况审查豁免。公共卫生事件造成经营或生活困难，且提出法律援助需求时，可以免于经济状况审查。 -/
def reviewWaiverApplies (businessHardship livingHardship requestsAid : Bool) : Bool :=
  (businessHardship || livingHardship) && requestsAid

theorem noHardshipBlocksReviewWaiver (requestsAid : Bool) :
    reviewWaiverApplies false false requestsAid = false := by
  cases requestsAid <;> rfl

example : reviewWaiverApplies false true true = true := rfl
example : reviewWaiverApplies true false false = false := rfl

end LocalLaw.«上海市».«上海市公共卫生应急管理条例»
