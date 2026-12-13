import Std

/- 《东莞市文明行为促进条例》
东莞市人民代表大会常务委员会 · 索引公布日 2023-02-23，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市文明行为促进条例»

/- 原文
第二十一条　经营者应当诚信经营，自觉遵守以下文明行为规范：
（一）不得误导或者强制消费，不得销售假冒伪劣商品；
（二）不得使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
（三）不得违法收集、使用或者泄露消费者个人信息，不得侵害消费者合法权益；
（四）不得违规摆摊设点或者占道经营；
（五）严格落实"门前责任制"，保持门前整洁卫生；
（六）应当遵守的其他商业经营文明规范。
-/

/- 商业经营广告噪声限制。广告宣传不得使用高音广播喇叭或其他持续反复发出高噪声的方法 -/
def advertisementNoiseProhibited (advertising loudspeaker repeatedHighNoise : Bool) : Bool :=
  advertising && (loudspeaker || repeatedHighNoise)

theorem loudspeakerAdvertisingProhibited (otherMethod : Bool) :
    advertisementNoiseProhibited true true otherMethod = true := rfl

example : advertisementNoiseProhibited true false true = true := by decide
example : advertisementNoiseProhibited true false false = false := by decide

/- 原文
第四十一条　未成年人违反本条例相关规定有不文明行为的，除因违反相关法律、法规由执法机关依法处理外，有关单位和个人可以以适当方式给予批评教育，也可以通知其监护人和所在学校，但不得在新闻报道、影视节目、公开出版物、网络中披露该未成年人的姓名、住所、照片、图像以及可能推断出该未成年人的信息。
-/

/- 不文明行为中未成年人可识别信息的公开披露。不得利用条文所列公开媒介披露该未成年人的身份信息或可推断其身份的信息 -/
def minorDisclosureProhibited (minorMisconduct listedMedium identifyingInformation : Bool) : Bool :=
  minorMisconduct && listedMedium && identifyingInformation

theorem identifyingDisclosureProhibited :
    minorDisclosureProhibited true true true = true := rfl

example : minorDisclosureProhibited true true true = true := by decide
example : minorDisclosureProhibited true true false = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市文明行为促进条例»
