import Std

/- 《茂名市露天矿生态公园保护管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市露天矿生态公园保护管理条例»

/- 原文
第二条　本条例适用于茂名市露天矿生态公园（以下简称生态公园）的规划、建设、保护、利用、监督和管理。
-/

/- 适用的生态公园事务。条例适用该公园规划、建设、保护、利用、监督和管理。 -/
inductive ParkActivity | planning | building | protection | use | supervision | management | unrelated
def parkRegulationApplies (maomingPark : Bool) (activity : ParkActivity) : Bool :=
  maomingPark && (match activity with
    | .planning | .building | .protection | .use | .supervision | .management => true
    | .unrelated => false)
theorem parkSupervisionCovered : parkRegulationApplies true .supervision = true := rfl
example : parkRegulationApplies true .protection = true := rfl
example : parkRegulationApplies false .planning = false := rfl

/- 原文
第三十三条　生态公园管理机构应当将生态公园内禁止性行为在显著位置予以公告，加强警示宣传和日常巡查，发现违法违规行为及时予以制止、依法处置。
-/

/- 禁止性行为公告。管理机构应在显著位置公告禁止性行为。 -/
def parkNoticeCompliant (announced prominent : Bool) : Bool :=
  announced && prominent
theorem noticeRequiresProminence : parkNoticeCompliant true false = false := rfl
example : parkNoticeCompliant true true = true := rfl
example : parkNoticeCompliant false true = false := rfl

end LocalLaw.«广东省».«茂名市».«茂名市露天矿生态公园保护管理条例»
