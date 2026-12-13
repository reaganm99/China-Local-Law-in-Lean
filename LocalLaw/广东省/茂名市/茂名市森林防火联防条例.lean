import Std

/- 《茂名市森林防火联防条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市森林防火联防条例»

/- 原文
第十三条　发生森林火灾后，森林火灾所在镇（街道）应当立即启动森林火灾应急处置办法，组织设立现场指挥部，并由林长指挥开展以下工作：
（一）及时将森林火灾发生的具体位置、规模、毗邻镇（街道）的情况报告上一级林长并报送预警通讯系统；
（二）组织疏散森林火灾发生区域群众；
（三）组织专业或者半专业森林消防队伍进行扑救；
（四）及时通知毗邻镇（街道）林长；
（五）动员相关村民、居民参与疏散与救援工作；
（六）组织划定火灾防控区域和防控时间段并向社会公布；
（七）加强森林火灾发生区域社会治安和公共安全工作，维护社会稳定。
-/

/- 森林火灾发生后的报告、通知和公告。核对向上一级林长及预警通讯系统报送法定信息、通知毗邻镇街林长及公布防控区域和时段 -/
def communicationsComplete
    (higherChiefReported warningSystemReported neighboringChiefsNotified
     controlAreaAndPeriodPublished : Bool) : Bool :=
  higherChiefReported && warningSystemReported && neighboringChiefsNotified &&
    controlAreaAndPeriodPublished

theorem warningSystemReportRequired (higherChiefReported neighboringChiefsNotified
    controlAreaAndPeriodPublished : Bool) :
    communicationsComplete higherChiefReported false neighboringChiefsNotified
      controlAreaAndPeriodPublished = false := by
  cases higherChiefReported <;> rfl

example : communicationsComplete true true true true = true := by decide
example : communicationsComplete true false true true = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市森林防火联防条例»
