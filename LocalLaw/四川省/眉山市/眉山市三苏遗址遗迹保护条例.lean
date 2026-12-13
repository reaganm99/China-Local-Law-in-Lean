import Std

/- 《眉山市三苏遗址遗迹保护条例》
眉山市人民代表大会常务委员会 · 索引公布日 2019-07-26，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市三苏遗址遗迹保护条例»

/- 原文
第八条　已核定公布为各级文物保护单位的三苏遗址遗迹保护区域，按照依法划定并公布的保护范围、建设控制地带和风貌协调区，实行分层次保护。
-/

/- 分层保护。已核定公布的保护单位区域按照依法划定并公布的分区实行分层保护。 -/
def layeredProtection (listed zoningPublished : Bool) : Bool :=
  listed && zoningPublished
theorem a8_publishedProtectionZones : layeredProtection true true = true := by decide
example : layeredProtection false true = false := by decide
example : layeredProtection true false = false := by decide

/- 原文
第十六条　在三苏遗址遗迹保护范围内不得进行与遗址遗迹保护无关的工程建设或者爆破、钻探、挖掘等作业。
因特殊情况需要进行下列建设工程或者爆破、钻探、挖掘等作业的，应当事先征求三苏遗址遗迹保护管理机构的意见，并根据文物保护单位的级别，按照法定程序报请批准：
（一）新建、改建、扩建文物保护设施的建设工程；
（二）新设通信、供水、供电、供气、排污等管线；
（三）其他建设工程或者作业。
-/

/- 特殊建设工程报批。保护范围内特殊情况需要实施所列工程或作业的，应事先征求管理机构意见，并按保护单位级别依法报批。 -/
def specialWorksProcedure (consultedBefore approvalRequestedByLevel : Bool) : Bool :=
  consultedBefore && approvalRequestedByLevel
theorem a16_consultationAloneInsufficient : specialWorksProcedure true false = false := by decide
example : specialWorksProcedure true true = true := by decide
example : specialWorksProcedure false true = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市三苏遗址遗迹保护条例»
