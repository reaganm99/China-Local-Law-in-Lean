import Std

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
哈尔滨市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612887bccd3f13
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市磨盘山水库饮用水水源保护条例»

/- 原文
第四十二条　违反本条例规定应当由其他有关行政管理部门处罚的，按照有关法律、法规、规章的规定执行。
-/

/- 跨部门处罚规则的适用。违反本条例规定且依法应当由其他有关行政管理部门处罚的，依有关法律、法规、规章执行。 -/
def applyOtherDepartmentPenaltyRules
    (ordinanceViolated otherDepartmentMustPenalize : Bool) : Bool :=
  ordinanceViolated && otherDepartmentMustPenalize

theorem noViolationDoesNotTriggerReferral (otherDepartmentMustPenalize : Bool) :
    applyOtherDepartmentPenaltyRules false otherDepartmentMustPenalize = false := rfl

example : applyOtherDepartmentPenaltyRules true true = true := rfl
example : applyOtherDepartmentPenaltyRules true false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市磨盘山水库饮用水水源保护条例»


/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
哈尔滨市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612887bccd3f13
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市磨盘山水库饮用水水源保护条例».Extra8

/- 原文
第八条　水源保护区分为一级保护区、二级保护区，在水源保护区外围划定准保护区。
一级保护区水域范围：水库正常蓄水318米水位线（以下简称318米水位线）以下的全部水域面积，水库上游的入库河流拉林河、大沙河、洒沙河由入库口（318米水位线）沿河道上溯1000米的水域，水库坝址下游100米的拉林河水域；一级保护区陆域范围：水库318米水位线外延200米范围的陆域,拉林河、大沙河、洒沙河入库口（318米水位线）上溯1000米相对应的陆域沿岸纵深与河岸（大沙河、洒沙河平均河宽为10米，拉林河平均河宽15米）的水平距离100米范围。
二级保护区水域范围：大沙河水域范围从一级保护区的上游边界上溯11.5公里,洒沙河水域范围从一级保护区的上游边界上溯8.6公里；二级保护区陆域范围：水库（318米水位线）一级保护区陆域边界外延5公里范围的区域，大沙河、洒沙河二级水域对应的现有河道两岸横向外延1000米范围，拉林河从一级保护区水域的上边界起上溯至10.6公里所对应的现有河道两岸横向外延1000米范围。
准保护区水域范围：大沙河二级保护区的上游边界上溯15.8公里，洒沙河二级保护区的上游边界上溯11.4公里；准保护区陆域范围：水库沿二级保护区边界向外延伸5公里的区域（遇分水岭以分水岭为界），大沙河、洒沙河相应水域沿岸与河岸水平距离2000米范围内，拉林河从距离一级保护区上游边界10.6公里处起至上游16.8公里水域范围所对应的现有河道两岸横向外延2000米范围。
-/

/- 水源保护区的法定分区。一级和二级属水源保护区，外围划定准保护区 -/
def mopanshanWaterSourceZones (withinRegulatedBasin withinPrimaryBoundary withinSecondaryBoundary outsideProtectionZones designatedQuasiProtectionArea : Bool) : Bool :=
  withinRegulatedBasin && (withinPrimaryBoundary || withinSecondaryBoundary || (outsideProtectionZones && designatedQuasiProtectionArea))

theorem mopanshanWaterSourceZonesBoundary :
    mopanshanWaterSourceZones true true true true true = true ∧ mopanshanWaterSourceZones false true true true true = false := by decide

example : mopanshanWaterSourceZones true true true true true = true := by decide
example : mopanshanWaterSourceZones false true true true true = false := by decide

/- 原文
第二十三条　水源枢纽工程保护区范围：坝轴线上游150米，坝左端（南侧）向外延长200米，坝右端（北侧）向外延长100米，大坝背水坡从堤脚线至坝下交通桥，永一路和永二路之间的范围，以及水文观测断面上下游各1000米以内护坝用地和水文观测保护范围。
-/

/- 枢纽保护区的法定组成。本条将大坝对应的法定保护范围、护坝用地和水文观测保护用地纳入划定范围 -/
def waterworksProtectionComponents (regulatedWaterworks designatedDamProtectionArea designatedDamSupportLand designatedHydrologicalProtectionLand : Bool) : Bool :=
  regulatedWaterworks && (designatedDamProtectionArea || designatedDamSupportLand || designatedHydrologicalProtectionLand)

theorem waterworksProtectionComponentsBoundary :
    waterworksProtectionComponents true true true true = true ∧ waterworksProtectionComponents false true true true = false := by decide

example : waterworksProtectionComponents true true true true = true := by decide
example : waterworksProtectionComponents false true true true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市磨盘山水库饮用水水源保护条例».Extra8
