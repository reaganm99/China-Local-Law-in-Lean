import Std

/- 《东莞市零散工业废水管理条例》
东莞市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
-/

namespace LocalLaw.«广东省».«东莞市».«东莞市零散工业废水管理条例»

/- 原文
第十二条　依法应当纳入环境影响评价管理的零散工业废水产生单位应当安装工业用水水表、储存量计量设备、视频监控设备等设备，与生态环境部门监控设备联网，并对相关设备进行检查维护，保证其正常运行。
-/

/- 依法纳入环境影响评价管理的零散工业废水产生单位。核对工业用水水表和储存量计量设备的安装。 -/
def industrialMeasurementRule (inEia hasWaterMeter hasStorageMeter : Bool) : Bool :=
  !inEia || (hasWaterMeter && hasStorageMeter)

theorem industrialMeasurement : industrialMeasurementRule true true false = false := by
  decide

example : industrialMeasurementRule true true true = true := by decide
example : industrialMeasurementRule true false true = false := by decide

end LocalLaw.«广东省».«东莞市».«东莞市零散工业废水管理条例»
