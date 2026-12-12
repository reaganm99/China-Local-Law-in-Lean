import Std

/- 《徐州市山林资源保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2009-12-02
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市山林资源保护条例»

/- 原文
第十二条　下列山林应当划定红线保护区：
（一）森林资源较为丰富的；
（二）涵养水源的；
（三）生态环境脆弱的；
（四）城镇规划区内的；
（五）高速公路、铁路、国道、一级公路两侧规定范围内的；
（六）风景名胜区、自然保护区内的；
（七）对生态环境有重大影响的。
-/

/- 划定红线保护区。山林具备列举的任一情形即触发划定要求 -/
def redlineRequired (rich water fragile urban transportBuffer scenicOrReserve majorImpact : Bool) : Bool :=
  rich || water || fragile || urban || transportBuffer || scenicOrReserve || majorImpact

theorem redline_of_transport_buffer (rich water fragile urban scenicOrReserve majorImpact : Bool) :
    redlineRequired rich water fragile urban true scenicOrReserve majorImpact = true := by
  simp [redlineRequired, Bool.or_assoc]

example : redlineRequired false false false false true false false = true := by decide
example : redlineRequired false false false false false false false = false := by decide

/- 原文
第十八条　山林红线保护区内的坟墓，除依法受到国家特别保护的外，应当逐步迁移或者深埋。
市、县（市）、贾汪区人民政府可以规划建设公益性生态纪念林，用于迁移山林红线保护区内的坟墓。
-/

/- 第一款。红线保护区内不受国家依法特别保护的坟墓须逐步迁移或者深埋 -/
def graveDispositionRequired (inRedline nationallyProtected : Bool) : Bool :=
  inRedline && !nationallyProtected

theorem protected_grave_exempt (inRedline : Bool) :
    graveDispositionRequired inRedline true = false := by
  simp [graveDispositionRequired]

example : graveDispositionRequired true false = true := by decide
example : graveDispositionRequired false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市山林资源保护条例»
