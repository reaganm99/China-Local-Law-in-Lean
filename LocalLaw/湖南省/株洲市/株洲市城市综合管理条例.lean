import Std

/- 《株洲市城市综合管理条例》
株洲市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市城市综合管理条例»

/- 原文
第三十一条　市、县（市）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。
燃放烟花爆竹后应当及时清理燃放废弃物。
-/

/- 第二款燃放废弃物清理义务。有燃放行为时应及时清理燃放废弃物。 -/
def dischargeWasteRule (discharged timelyCleanup : Bool) : Bool :=
  !discharged || timelyCleanup

theorem dischargeWithoutTimelyCleanup :
    dischargeWasteRule true false = false := rfl

example : dischargeWasteRule true true = true := rfl
example : dischargeWasteRule false false = true := rfl

end LocalLaw.«湖南省».«株洲市».«株洲市城市综合管理条例»
