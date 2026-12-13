import Std

/- 《滨州市供热条例》
滨州市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市供热条例»

/- 原文
第三十六条　任何单位和个人不得实施下列危害供热设施安全的行为：
（一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
（二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施；
（三）利用供热管道或者支架悬挂物体；
（四）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物；
（五）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩；
（六）在规定的供热设施安全间距范围内，堆放垃圾、杂物、易燃易爆等危险物品，排放污水、腐蚀性液体或者气体；
（七）其他危害供热设施安全的行为。
-/

/- 限第三项关于悬挂物体的禁止规则。。单位或个人利用供热管道或供热支架悬挂物体，落入第三项禁止范围。 -/
def prohibitedHanging (hangsFromPipe hangsFromSupport : Bool) : Bool :=
  hangsFromPipe || hangsFromSupport

theorem heatingSupportSufficesForProhibition (pipe : Bool) :
    prohibitedHanging pipe true = true := by
  cases pipe <;> rfl

example : prohibitedHanging true false = true := rfl
example : prohibitedHanging false false = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市供热条例»
