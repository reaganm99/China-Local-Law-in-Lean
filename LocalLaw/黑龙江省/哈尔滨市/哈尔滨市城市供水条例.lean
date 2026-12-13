import Std

/- 《哈尔滨市城市供水条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-10-23，施行日 2020-10-23
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市供水条例»

/- 原文
第三十三条　新建、扩建、改建的城市供水管道，在投入使用或者与既有城市公共供水管网系统连接前，建设单位应当进行试压、清洗消毒，并经具有法定资质的水质检测机构检测合格。
-/

/- 全文。新扩改供水管道在投入使用或连接既有公共供水网前，建设单位应完成试压、清洗消毒及资质检测合格。 -/
def pipeReadiness33 (newExpandedOrAltered beforeUseOrConnection pressureTest cleaningDisinfection legallyQualified inspectionPassed : Bool) : Bool := newExpandedOrAltered && beforeUseOrConnection && pressureTest && cleaningDisinfection && legallyQualified && inspectionPassed
theorem pipeReadiness33Positive : pipeReadiness33 true true true true true true = true := rfl
example : pipeReadiness33 true true true true true true = true := rfl
example : pipeReadiness33 true true true true false true = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城市供水条例»
