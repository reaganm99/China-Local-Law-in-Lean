import Std

/- 《郑州市郑韩故城遗址保护条例》
郑州市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-08-05
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市郑韩故城遗址保护条例»

/- 原文
第一条　为了加强对郑韩故城遗址的保护，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合遗址现状，制定本条例。
-/

/- 立法目的。列明加强遗址保护、继承优秀历史文化和弘扬优秀历史文化三项目的。 -/
def fulfillsPurposes (protectsSite preservesCulture promotesCulture : Bool) : Bool :=
  protectsSite && preservesCulture && promotesCulture

theorem culturalPromotionRequired :
    fulfillsPurposes true true false = false := rfl

example : fulfillsPurposes true true true = true := rfl
example : fulfillsPurposes false true true = false := rfl

end LocalLaw.«河南省».«郑州市».«郑州市郑韩故城遗址保护条例»
